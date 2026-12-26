`include "mem_header.svh"

module mem_main #(parameter integer TICK = 27000000 *2)
 (
    input wire clk,
    input wire reset,
    output wire[5:0] led
  );

  reg[31:0] tick;
  assign write_tick = tick == (TICK / 2);
  assign read_tick = tick == TICK;

  reg [5: 0] buffer;
  reg  write = 1;
  reg [`ADDRESS_WIDTH -1 :0] address;
  wire [`DATA_WIDTH -1 : 0] data;

  mem mem (
    .clk(clk),
    .write(write),
    .address(address),
    .data(data)
  );

  assign data = ~write ? buffer : 'hz;
  assign led = ~write ? ~data : led;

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

      if (~reset) begin
        buffer <=  0;
      end

      if (write_tick) begin
        buffer <= buffer +1;
      end

  end

endmodule
