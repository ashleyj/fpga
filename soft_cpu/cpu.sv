`include "registers.svh"

module cpu (
    input wire clk,
    input wire reset
  );

   reg[0:11] instruction_pointer = 0;
   reg[7:0] op_code = 1'b0;
   reg[31:0] instruction;

  operation operation(
    .clk(clk),
    .op_code(op_code),
    .instruction(instruction)
  );

  reg [7:0] mem [0:47];

  initial begin
    $display("Loading....");
    $readmemh("assembly/main_hex.txt", mem);
  end


 always @(posedge clk) begin

   case(mem[instruction_pointer])
     `addi: begin
           op_code <= `addi;
           instruction <= {mem[instruction_pointer + 3], mem[instruction_pointer + 2], mem[instruction_pointer + 1], `addi};
         end
     `liu: begin
           op_code <= `liu;
           instruction <= {mem[instruction_pointer + 3], mem[instruction_pointer + 2], mem[instruction_pointer + 1], `liu};
         end

      `sb: begin
           op_code <= `sb;
           instruction <= {mem[instruction_pointer + 3], mem[instruction_pointer + 2], mem[instruction_pointer + 1], `sb};
        end
      default: op_code <= 'h0;
   endcase

   instruction_pointer <= instruction_pointer + 4; // increment to next 32bit instruction


  end

endmodule
