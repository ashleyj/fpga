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
reg enable_uart;
localparam UART_MEM_ADDRESS=16'h100;
reg[7:0] data;


uart_buffer uart_buffer (
  .clk(clk),
  .reset(reset),
  .data(data),
  .uart_tx_pin(uart_tx_pin),
  .enable_uart(enable_uart)
);

always @(posedge clk) begin
  enable_uart <= 0;

  if (address == UART_MEM_ADDRESS) begin
    data <= {value};
    enable_uart <= 1;
  end else begin
    mem[address] <= value;
  end
end

endmodule
