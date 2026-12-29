`include "registers.svh"

module operation (
  input wire clk,
  input wire reset,
  input wire uart_tx_pin,
  input wire [7:0] op_code,
  input wire [31:0] instruction,
  output reg [7:0] out_data
  );


 reg[31:0] register[0:11];
 reg[31:0] address;
 reg[7:0] value;

 memory_router memory_router(
   .clk(clk),
   .reset(reset),
   .uart_tx_pin(uart_tx_pin),
   .address(address),
   .value(value)
 );


 always @(posedge clk) begin

   address <= 0;
   case (op_code)
     `addi: register[instruction[11:7]] <= instruction[14:12] + instruction[31:20];
     `liu: begin
       // liu is a pseudo instruction -- combination of li and addi
       // if everything fits in 31:12 then assign directly
       if (instruction[19:15] == 5'b0_0000) begin
           register[instruction[11:7]] <= instruction[31:12];
       end
     end
     `sb: begin
        $display("Storing %b  at %b", register[instruction[24:20]], register[instruction[19:15]]);
        // mem[register[instruction[19:15]]][7:0] <= register[instruction[24:20]][7:0];
        address <= register[instruction[19:15]];
        value <= register[instruction[24:20]][7:0];
      end
   endcase

 end

endmodule
