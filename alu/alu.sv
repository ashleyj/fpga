`include "alu_header.svh"

module alu (
  input[7:0] A,B, // inputs
  input[32:0] ACTION, // add/minus etc.
  output[7:0] OUTPUT
);

  
  reg[7:0] result;
  assign OUTPUT = result;

  always @(*) begin

    case (ACTION)
      `OPCODE_ADD: result = A + B;
      `OPCODE_SUB: result = A - B;
      `OPCODE_MUL: result = A * B;
      `OPCODE_DIV: result = A / B;

      default:
        result = 1;

    endcase

  end
endmodule
