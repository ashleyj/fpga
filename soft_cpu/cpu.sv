`default_nettype none
`include "opcodes.svh"

module cpu (
    input wire clk,
    input wire reset,
    output reg uart_tx_pin,
    output wire tx_pin
  );

  wire[31:0] instruction;

  assign tx_pin = uart_tx_pin;

  operation operation(
    .clk(clk),
    .reset(reset),
    .uart_tx_pin(uart_tx_pin),
    .instruction(instruction)
  );

 localparam mem_size = 63;
 reg [7:0] loader [0:63];
 reg [31:0] firmware[0:15];

 reg[19:0] offset;

 reg[0:8] i;
 reg[0:11] firmware_index = 0;

 initial begin
   $display("Loading....");
   $readmemh("assembly/main_hex.txt", loader);
 end


 reg[0:7] instruction_pointer = 0;
 reg loaded = 0;
 assign instruction = ~reset ? 0 : firmware[instruction_pointer];

 always @(posedge clk) begin

   loaded <= reset & firmware_index >= 16;
   instruction_pointer <= ~reset ? 0 : instruction_pointer;

   if (~loaded) begin
     for(i = 0; i< mem_size; i = i+4) begin
       firmware[firmware_index] = {loader[i+3], loader[i+2], loader[i+1], loader[i]};
       firmware_index = firmware_index +1;
     end
       firmware[firmware_index + 1] = `nop;
   end

   if (loaded & instruction_pointer < 16) begin

     instruction_pointer <=  instruction_pointer + 1;

       case(instruction[6:0])
          `jal: begin
                  instruction_pointer <=  (-{instruction[31], instruction[19:12], instruction[20], instruction[30:21]}) >> 4;
                  offset <=  (-{instruction[31], instruction[19:12], instruction[20], instruction[30:21]}) >> 4;
                end
       endcase
   end
 end
endmodule
