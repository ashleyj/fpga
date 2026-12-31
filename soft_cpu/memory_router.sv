`default_nettype none

module memory_router(
  input wire clk,
  input wire reset,
  output reg uart_tx_pin,
  input wire[31:0] address,
  input wire[7:0] value,
  output reg[7:0] outdata
);

reg[7:0] mem[0:20_000];
wire enable_uart;
localparam UART_MEM_ADDRESS=16'h100;
wire[7:0] data;


assign enable_uart = address ==  UART_MEM_ADDRESS;
assign data = address ==  UART_MEM_ADDRESS ? {value} : 0;

uart_buffer uart_buffer (
  .clk(clk),
  .reset(reset),
  .data(data),
  .uart_tx_pin(uart_tx_pin),
  .enable_uart(enable_uart)
);

always @(posedge clk) begin

  if (address == UART_MEM_ADDRESS) begin
  end else begin
    mem[address] <= value;
  end
end

endmodule
