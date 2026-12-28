module uart_buffer #(
    parameter integer BITRATE = 27_000_000/115_200
  ) (
    input wire clk,
    input wire reset,
    output wire uart_tx_pin,
    output tx_pin
  );


  wire ready;
  reg [7:0] uart_data = 8'b1111_1111;
  wire [7:0] fifo_out;
  reg start = 0;
  reg[1:8*13] str = "hello world\r\n";
  reg[1:8*13] shift_register;
  wire[7:0] fifo_in = shift_register[1:8];
  reg[0:3] char_count = 13;
  reg write_enable = 0;
  reg read_enable = 0;
  reg fifo_data_available;
  wire queue_full;

  assign tx_pin = uart_tx_pin;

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

 
  reg data_to_send = 0;


  always @(posedge clk) begin

    start <= (~reset) ? 1 :
      0;

    data_to_send <= 0;
    read_enable <=  0;

    if (fifo_data_available && ready) begin
      data_to_send <= 1;
    end


    if (data_to_send & ~read_enable & ready) begin
      read_enable <=  1;
      uart_data <= {fifo_out};
      start <= 1;
    end

    write_enable <= ~reset ? 0 : 
      char_count <= 13 ? 1 
      : 0;

    char_count <=
      ~reset ? 0 :
      char_count <= 13 ?  char_count + 1 :
      14;

    shift_register <= (char_count >= 13) ? str :
      write_enable ? {shift_register, 8'b00000000} :
      shift_register;
  end
  
endmodule
