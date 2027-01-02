`default_nettype none
`include "opcodes.svh"

module operation (
  input wire clk,
  input wire reset,
  output reg uart_tx_pin,
  input wire [31:0] instruction,
  output reg [7:0] outdata
  );


 reg[31:0] register[0:11];
 reg[31:0] address;
 reg[7:0] value;
 wire[7:0] op_code;

 memory_router memory_router(
   .clk(clk),
   .reset(reset),
   .uart_tx_pin(uart_tx_pin),
   .address(address),
   .value(value),
   .outdata(outdata)
 );

 assign op_code = instruction[6:0];

 always @(posedge clk) begin
   address <= 0;
   value <= 0;

   case (instruction[6:0])
     `addi: begin
             register[instruction[11:7]] <= instruction[31:20];
           end
     `sb: begin
        address <= register[instruction[19:15]];
        value <= register[instruction[24:20]][7:0];
        $display("Storing %b  at %b", register[instruction[24:20]], register[instruction[19:15]]);
      end
   endcase

 end

endmodule
