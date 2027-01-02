`default_nettype none
`include "opcodes.svh"

module cpu (
    input wire clk,
    input wire reset,
    output reg uart_tx_pin,
    output wire tx_pin,
    output wire reset_pin
  );

  reg[31:0] instruction;

  assign tx_pin = uart_tx_pin;
  reg reset_signal;
  assign reset_pin = reset_signal;
  reg[0:11] debounce_tick = 0;

  operation operation(
    .clk(clk),
    .reset(reset_signal),
    .uart_tx_pin(uart_tx_pin),
    .instruction(instruction)
  );

 localparam mem_size = 63;
 reg [7:0] loader [0:mem_size];

 reg[0:11] firmware_index = 0;

 initial begin
   $display("Loading....");
   $readmemh("assembly/main_hex.txt", loader);
 end

 reg[0:8] instruction_pointer = 0;

 always @(posedge clk) begin


   instruction_pointer <= ~reset_signal ? 0 : 
    instruction_pointer >= mem_size ? instruction_pointer :
    instruction_pointer + 4;

   instruction <= ~reset_signal ? 0  :
     instruction_pointer >= mem_size ? `nop : 
      {
       loader[instruction_pointer +3],
       loader[instruction_pointer +2],
       loader[instruction_pointer +1],
       loader[instruction_pointer]
     };


   if (~reset) begin
     debounce_tick <=  debounce_tick == 0 ? 1000 : debounce_tick;
   end else begin
     debounce_tick <=  debounce_tick > 0 ? debounce_tick - 1 : debounce_tick;
   end

   reset_signal <= 
     ~reset & debounce_tick == 0 ? reset  :
     1;

   case(instruction[6:0])
      `jal: begin
              instruction_pointer <=  (-{instruction[31], instruction[19:12], instruction[20], instruction[30:21]});
            end
   endcase
 end
endmodule
