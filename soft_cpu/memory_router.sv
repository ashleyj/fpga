
module memory_router(
  input wire clk,
  input wire reset,
  input wire uart_tx_pin,
  input wire[31:0] address,
  input wire[7:0] value
);

reg [7:0] mem [0:20_000];
reg enable = 0;
localparam UART_MEM_ADDRESS='h100;
reg[7:0] data;

uart_buffer uart_buffer (
  .clk(clk),
  .reset(reset),
  .data(data),
  .enable(enable),
  .uart_tx_pin(uart_tx_pin)
);

always @(posedge clk) begin
  enable <= 0;
  data <= 1;

  if (address == UART_MEM_ADDRESS) begin
    data <= {value};
    enable <= 1;
  end else begin
    mem[address] <= value;
  end
end

endmodule
