module uartrx #(
  parameter integer BITRATE =  (27000000/ 115200),
  parameter integer SAMPLE_MULT = 16 
) (
    input wire clk,
    input wire reset,
    input wire start, // indicate "ready to start reading"
    input wire uart_rx_pin,
    output reg[7:0] data,
    output reg data_ready
);

  reg[11:0] sampletick = 0;
  reg[11:0] tick = 0;

  assign sample_end_tick = sampletick == (BITRATE / SAMPLE_MULT);
  assign endtick = tick == BITRATE;

  reg[4:0] bitcount = 0;
  assign endbit = bitcount == 8;
  reg run;
  reg[11:0] start_bit;
  reg clock_sync;
  reg[15:0] shift_register = 16'b0000_0000_0000_0000;
  reg[7:0] buffer = 8'b0000_0000;

  // output data is the first 8 bits of the shift register
  assign data = shift_register[7:0];

  always @(posedge clk) begin

    run <= (~reset | endtick & endbit) ? 0 :
      start ? 1 :
      run;

    data_ready <= ~run;

    // shift buffer into shift register, so clients get one bit cycle to process
    shift_register <= data_ready ? {shift_register[7:0], buffer} :
      shift_register;

    sampletick <= (start & ~sample_end_tick) ? sampletick +1 : 0; 

    // start bitrate tick when start bit is found
    tick <= 
      ~reset ? 0 :
      ~start ? 0 :
      ~clock_sync ? 0 :
      (start & clock_sync & ~endtick) ? tick + 1 : 0;

    // clock sync when we've found the start bit for at least half the bitrate
    clock_sync <=
      (~reset | endtick & endbit) ? 0 :
      clock_sync == 1 ? clock_sync : 
      sample_end_tick & (start_bit >= (BITRATE/2)) ? 1 :
      clock_sync;

    start_bit <=  (~reset) ? 0 :
      data_ready ? 0 : // reset if we've set data ready
      (run & ~uart_rx_pin) ? start_bit + 1 :
      (run & uart_rx_pin) ? 0 : // start counting again if line goes high
      start_bit;

    bitcount <= ~run ? 0 :
      (clock_sync & endtick & ~endbit) ? bitcount + 1 :
      (clock_sync & endtick & endbit) ? 0 :
      bitcount;

      buffer <= 
        endbit ? buffer :
        endtick ? {buffer, uart_rx_pin}: buffer;

  end

endmodule
