module uartrx_tb ();

  reg clk;
  reg reset;
  reg uart_rx;

  uartrx #(
    .BITRATE_CYCLE(2),
    .CLK_CYCLE(8) 
  ) uartrx (
    .clk(clk),
    .reset(reset),
    .uart_rx_pin(uart_rx)
  );

  // dump wave
  initial begin
    $dumpvars(0, uartrx_tb);
  end

  task check(input [3:0] expected);
    if (uart_rx !== expected) $error("FAIL at t=%0t: expected=%b actual=%b", $time, expected, uart_rx);
    else $display("PASS at t=%0t: uart_tx=%b", $time, uart_rx);
  endtask


  initial begin
    clk = 0;
    forever begin
      #10 clk = ~clk;
    end
  end

  initial begin

    uart_rx = 1;
    @(posedge clk) reset = 0;

    @(posedge clk) reset = 1;
    repeat(8) @(posedge clk)
    // start bit
    uart_rx = 0;
    repeat(30) @(posedge clk)
    uart_rx = 0;

    // 10110110
    repeat(2) @(posedge clk)
    uart_rx = 0;
    repeat(2) @(posedge clk)
    uart_rx = 1;
    repeat(2) @(posedge clk)
    uart_rx = 1;
    repeat(2) @(posedge clk)
    uart_rx = 0;
    repeat(2) @(posedge clk)
    uart_rx = 1;
    repeat(2) @(posedge clk)
    uart_rx = 1;
    repeat(2) @(posedge clk)
    uart_rx = 0;
    repeat(2) @(posedge clk)
    uart_rx = 1;

    // end bit
    repeat(2) @(posedge clk)
    uart_rx = 0;

    #80000 $finish;
  end

endmodule
