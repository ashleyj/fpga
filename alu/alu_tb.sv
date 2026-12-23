`timescale 1ns / 1ps  
`include "alu_header.svh"


module alu_tb();

reg [7:0] A,B;
reg [32:0] ACTION;
wire [7:0] OUTPUT;

alu alu(
  .A(A),
  .B(B),
  .ACTION(ACTION),
  .OUTPUT(OUTPUT)
);


task check(input [8:0] expected);
  if (OUTPUT !== expected) $error("FAIL at t=%0t: expected=%b actual=%b", $time, expected, OUTPUT);
  else $display("PASS at t=%0t: OUTPUT=%b", $time, OUTPUT);
endtask

initial begin
  $dumpvars(0, alu_tb);

  A = 'h05;
  B = 'h05;
  ACTION = `OPCODE_ADD;
  #10
  #1 check ('h0A);


  A = 'h05;
  B = 'h02;
  ACTION = `OPCODE_SUB;
  #1 check ('h03);

  A = 'h05;
  B = 'h03;
  ACTION = `OPCODE_MUL;
  #1 check ('hF);

  A = 'h04;
  B = 'h02;
  ACTION = `OPCODE_DIV;
  #1 check ('h2);
end


endmodule

