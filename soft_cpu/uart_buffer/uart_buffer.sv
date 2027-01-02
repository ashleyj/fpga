`default_nettype none
module uart_buffer #(
    parameter integer BITRATE = 27_000_000/115_200
  ) (
    input wire clk,
    input wire reset,
    input wire[7:0] data,
    input wire enable_uart,
    output reg uart_tx_pin
  );

  wire ready;
  reg [7:0] uart_data;
  reg [7:0] fifo_out;
  reg start = 0;
  reg[7:0] fifo_in;
  reg write_enable;
  reg read_enable = 0;
  wire fifo_data_available;
  wire queue_full;

  uarttx #(
    .BITRATE(BITRATE)
    ) uartx (
    .clk(clk),
    .reset(reset),
    .uart_tx_pin(uart_tx_pin),
    .data(uart_data),
    .start(start),
    .ready(ready)
  );

  fifo fifo (
    .clk(clk),
    .reset(reset),
    .data_in(fifo_in),
    .write_enable(write_enable),
    .read_enable(read_enable),
    .queue_full(queue_full),
    .data_out(fifo_out),
    .data_available(fifo_data_available)
  );


  always @(posedge clk) begin

    start <= 0;
    read_enable <= 0;

    if (fifo_data_available & ready & ~start) begin
      read_enable <= 1;
    end

    if (read_enable & ready) begin
      uart_data <= {fifo_out};
      start <= 1;
    end
  end

  always @(posedge clk) begin
    write_enable <= 0;
    if (enable_uart) begin
      fifo_in <= {data};
      write_enable <= 1;
    end
  end
  
endmodule
