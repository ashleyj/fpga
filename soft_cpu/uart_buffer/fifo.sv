`default_nettype none
`define DATA_WIDTH 8 
`define DATA_DEPTH 16 

//reference https://chipverify.com/verilog/synchronous-fifo

module fifo 
  (
    input wire clk,
    input wire reset,

    input reg[ `DATA_WIDTH -1 : 0] data_in,
    input wire write_enable,
    output wire queue_full,

    output reg[ `DATA_WIDTH -1 : 0] data_out,
    input wire read_enable,
    output wire data_available
  );

  localparam ADDRESS_WIDTH = $clog2(`DATA_DEPTH);
  reg [`DATA_WIDTH -1:0] mem [0: `DATA_DEPTH -1];
  reg [ADDRESS_WIDTH : 0] read_pointer;
  reg [ADDRESS_WIDTH : 0] write_pointer;
  reg [`DATA_WIDTH -1:0] buffer;
  wire empty;


  assign queue_full = read_pointer != write_pointer &&  (read_pointer[ADDRESS_WIDTH-1: 0] == write_pointer[ADDRESS_WIDTH-1:0]);
  assign data_available = ~read_enable && (read_pointer != write_pointer);
  assign empty = read_pointer == write_pointer;

  always @(posedge clk) begin
    if (~reset) begin
      read_pointer <= 0;
      data_out <= 8'b1111_1111;
    end
  
    if (read_enable && ~empty) begin
        data_out <= mem[read_pointer[ADDRESS_WIDTH -1: 0]];
        read_pointer <= read_pointer + 1'b1;
    end
  end

  always @(posedge clk) begin
    if (~reset) begin
      write_pointer <= 0;
    end
    if (write_enable & ~queue_full) begin
        mem[write_pointer[ADDRESS_WIDTH -1:0]] <= data_in;
        write_pointer <= write_pointer + 1'b1;
    end
  end
 
endmodule
