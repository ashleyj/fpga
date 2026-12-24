`include "mem_header.svh"
module mem(
  input wire clk,
  input wire write, // hold high for write
  input wire [`ADDRESS_WIDTH -1 :0] address,
  inout wire [`DATA_WIDTH -1 : 0] data
);

  reg[`DATA_WIDTH -1: 0] mem[0: `DEPTH -1];
  reg[`DATA_WIDTH -1: 0] buffer;

  initial mem[0] <= 255;
  assign data = ~write ? buffer : 'hz;

  always @(posedge clk) begin
    if (~write) begin
      buffer <= mem[address];
    end
  end

  always @(posedge clk) begin
    if (write) begin
      mem[address] <= data;
    end
  end

endmodule
