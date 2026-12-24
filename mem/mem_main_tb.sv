module mem_main_tb();

reg [5:0] led;
reg reset;
reg clk;

mem_main #(.TICK(8)) mem_main(
  .clk(clk),
  .reset(reset),
  .led(led)
);

initial begin
  $dumpvars(0, mem_main_tb);
end


initial begin
  clk = 0;
  forever begin
    #10 clk = ~clk;
  end
end

task check(input [5:0] expected);
  if (led !== expected) $error("FAIL at t=%0t: expected=%b actual=%b", $time, expected, led);
  else $display("PASS at t=%0t: led=%b", $time, led);
endtask


initial begin

  @(posedge clk) reset = 0;
  @(posedge clk) reset = 1;
  repeat(8) @(posedge clk);
  check('hFF);
  repeat(16) @(posedge clk);
  check('h3E);
  repeat(8) @(posedge clk);
  check('h3D);

  #18000000 $finish;

end

endmodule
