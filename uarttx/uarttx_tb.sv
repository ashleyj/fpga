module uarttx_tb ();

  reg clk;
  reg reset;
  wire uart_tx;
  reg start;
  reg[7:0] data;

  uarttx #(
  .BITRATE(4) 
  ) uarttx (
    .clk(clk),
    .reset(reset),
    .uart_tx_pin(uart_tx),
    .start(start),
    .data(data)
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
    data = 8'b01000110;
    forever begin
      #10 clk = ~clk;
    end
  end

  initial begin

    @(posedge clk) reset = 0;

    @(posedge clk) reset = 1;

    @(posedge clk) start = 1;
    @(posedge clk) start = 0;


    @(posedge uart_tx) check(1);

    repeat(8) @(posedge clk);
    check(1);
    repeat(8) @(posedge clk);
    check(0);
    repeat(8) @(posedge clk);
    check(0);
    repeat(8) @(posedge clk);
    check(0);
    repeat(8) @(posedge clk);
    check(1);

    #1800 $finish;
  end

endmodule
