`default_nettype none
module uarttx #(
  parameter integer BITRATE = 27_000_000/115_200
) (
    input wire clk,
    input wire reset,
    input wire start, // indicates "ready to send"
    input wire[7:0] data,
    output wire uart_tx_pin,
    output wire ready
);

  reg [11:0] tick = 0;
  reg [8:0] shift_register = 9'b1111_1111_1;
  reg run = 0;
  wire endtick;
  wire endbit;

  assign uart_tx_pin = shift_register[0];

  reg[4:0] bitcount = 0;

  assign endbit = bitcount == 9;
  assign endtick = tick == BITRATE;
  assign ready = ~run;

  always @(posedge clk) begin

    run <= (~reset | endtick & endbit) ? 0 :
      start ? 1 :
      run;

    tick <= start ? 0 :
      ~reset ? 0 :
    (run & ~endtick) ? tick +1 : 0; 

    bitcount <= (~reset | start) ? 0 : 
      (endtick & ~endbit) ? bitcount + 1 :
      (endtick & endbit) ? 0 :
      bitcount;

    shift_register <= ~reset ? 9'b1111_1111_1: 
      start ? { data, 1'b0} :
      endtick ? {1'b1, shift_register[8:1]} :
      shift_register;

  end

endmodule
