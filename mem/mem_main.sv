`include "mem_header.svh"

module mem_main #(parameter integer TICK = 27000000 *2)
 (
    input wire clk,
    input wire reset,
    output wire[5:0] led
  );

  reg[31:0] tick;
  assign write_tick = tick == TICK / 2;
  assign read_tick = tick == TICK;

  reg [`DATA_WIDTH -1 : 0] data_out;
  reg [`DATA_WIDTH -1 : 0] data_in;
  reg  write;
  assign led = ~data_out;
  reg [`ADDRESS_WIDTH -1 :0] address;

  mem mem (
    .clk(clk),
    .write(write),
    .address(address),
    .data_in(data_in),
    .data_out(data_out)
  );


  always @(posedge clk) begin

    tick <= ~reset ? 0 :
      ~read_tick ? tick +1 :
      0;

    write <= read_tick ? 0:
      write_tick ? 1 :
      0;

    address <= ~reset ? 4'b0000 :
      write_tick ? address + 1 :
      address;

    data_in <= 
      ~reset ? 4'b0000 :
      write_tick ? data_out + 1 :
      data_in;

  end

endmodule
