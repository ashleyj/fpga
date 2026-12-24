`include "mem_header.svh"
module mem(
  input wire clk,
  input wire write, // hold high for write
  input wire [`ADDRESS_WIDTH -1 :0] address,
  input wire [`DATA_WIDTH -1 : 0] data_in, // only for write
  output reg [`DATA_WIDTH -1 : 0] data_out // will not populate for write
);

  reg[`DATA_WIDTH -1: 0] mem[0: `DEPTH -1];

  initial mem[0] <= 255;

  always @(posedge clk) begin

    data_out <=
      ~write ? mem[address] :
      data_out;

  end

  always @(posedge clk) begin
    if (write) begin
      mem[address] <= data_in;
    end
  end

endmodule
