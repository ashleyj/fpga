
module uarttx_main_tb ();

  reg clk;
  reg reset;
  wire uart_tx;
  wire tx_pin;

  uarttx_main #(
    .BITRATE(4)
  ) uarttx_main (
    .clk(clk),
    .reset(reset),
    .uart_tx_pin(uart_tx),
    .tx_pin(tx_pin)
  );

  // dump wave
  initial begin
    $dumpvars(0, uarttx_main_tb);
  end

  task check(input [3:0] expected);
    if (uart_tx !== expected) $error("FAIL at t=%0t: expected=%b actual=%b", $time, expected, uart_tx);
    else $display("PASS at t=%0t: uart_tx=%b", $time, uart_tx);
  endtask


  initial begin
    clk = 0;
    forever begin
      #10 clk = ~clk;
    end
  end

  initial begin

    @(posedge clk) reset = 0;

    @(posedge clk) reset = 1;

    repeat(80) @(posedge clk);

    #18000 $finish;
  end

endmodule
