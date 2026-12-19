module uarttx_main #(
  parameter integer BITRATE = 27000000/115200
  )
  (
    input wire clk,
    input wire reset,
    output wire uart_tx_pin,
    output wire tx_pin
  );

  reg start;
  reg[1:8*13] str = "hello world\r\n";
  reg[1:8*13] shift_register;
  reg[0:3] char_count = 13;
  wire[7:0] data;

  assign tx_pin = uart_tx_pin;
  wire transfer_complete;

  assign data = shift_register[1:8];

  uarttx #(.BITRATE(BITRATE)) uarttx (
    .clk(clk),
    .reset(reset),
    .uart_tx_pin(uart_tx_pin),
    .start(start),
    .data(data),
    .transfer_complete(transfer_complete)
  );

  always @(posedge clk) begin

    start <= (~reset) ? 1 :
      transfer_complete ? 1 :
      0;
  end

  always @(negedge transfer_complete) begin
    char_count <=
      char_count >= 13 ? 0 :  char_count + 1 ;

    shift_register <= (char_count >= 13) ? str :
      {shift_register, 8'b00000000};

  end

endmodule
