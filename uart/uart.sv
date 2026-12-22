module uart #(
  parameter integer BITRATE = (27000000 / 115200) // bitrate of 115200
  ) (
    input wire clk,
    input wire reset,
    // TX Console Pin
    output wire uart_tx_pin,
    // TX pin for testing
    output wire tx_pin,

    // RX Console Pin
    input wire uart_rx_pin,
    // RX pin out for testing
    output wire rx_pin
);

// setup constant assignment for testing
assign rx_pin = uart_rx_pin;
assign tx_pin = uart_tx_pin;

reg rx_start = 1;
reg tx_start = 1;

wire [7:0] rx_buff;
wire [7:0] tx_buff;
wire rx_data_ready;
wire tx_data_ready;

genvar i;

// reverse bit order of rx buffer, so tx can treat it properly
generate
  for (i=0; i<8; i++) begin
    assign tx_buff[i] = rx_buff[7-i];
  end
endgenerate

always @(posedge clk) begin
  tx_start <= rx_data_ready;
end

uarttx #(
  .BITRATE(BITRATE)
) uarttx_mod (
  .clk(clk),
  .reset(reset),
  .uart_tx_pin(uart_tx_pin),
  .data(tx_buff),
  .start(tx_start),
  .transfer_complete(tx_data_ready)
);

uartrx #(
    .BITRATE(BITRATE)
) uartrx_mod (
  .clk(clk),
  .reset(reset),
  .uart_rx_pin(uart_rx_pin),
  .data(rx_buff),
  .data_ready(rx_data_ready),
  .start(rx_start)
);

endmodule
