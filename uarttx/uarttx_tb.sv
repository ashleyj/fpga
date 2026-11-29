module uarttx_tb ();

  reg clk;
  reg reset;
  wire uart_tx;

  uarttx #(
  .CLK_CYCLE(4) 
  ) uarttx (
    .clk(clk),
    .reset(reset),
    .uart_tx_pin(uart_tx)
  );

  // dump wave
  initial begin
    $dumpvars(0, uarttx_tb);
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

  // h         e         l        l        o
  // 01101000 01100101 01101100 01101100 01101111
  initial begin

    @(posedge clk) reset = 0;

    @(posedge clk) reset = 1;

    repeat(2) @(posedge uart_tx);

    // idle high
    repeat(3) @(posedge clk);
    check(1);

    @(negedge uart_tx);

    // start low
    check(0);

    // first bit of first letter
    repeat(4) @(posedge clk);
    check(0);

    //second bit first char
    repeat(4) @(posedge clk);
    check(0);

    //third bit first char
    repeat(4) @(posedge clk);
    check(0);

    //fourth bit first char
    repeat(5) @(posedge clk);
    check(1);

    //fifth bit first char
    repeat(4) @(posedge clk);
    check(0);

    //sixth bit first char
    repeat(4) @(posedge clk);
    check(1);

    //seventh bit first char
    repeat(4) @(posedge clk);
    check(1);

    //eigth bit first char
    repeat(4) @(posedge clk);
    check(0);

    // end bit
    repeat(4) @(posedge clk);
    check(1);

    #1800 $finish;
  end

endmodule
