module uart_tb ();

  reg clk;
  reg reset;
  reg uart_tx;
  reg uart_rx;
  wire tx_pin;

  localparam BITRATE = (27000000 / 115200);

  uart #(
    .BITRATE(BITRATE)
  ) uart (
    .clk(clk),
    .reset(reset),
    .uart_tx_pin(uart_tx),
    .uart_rx_pin(uart_rx),
    .tx_pin(tx_pin)
  );


  // dump wave
  initial begin
    $dumpvars(0, uart_tb);
  end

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

    repeat(12) @(posedge clk)

    // idle bit
    uart_rx = 1;

    // hold idle
    repeat(BITRATE) @(posedge clk)

    // start bit
    uart_rx = 0;
    repeat(BITRATE) @(posedge clk)

    // start data: 1110_1101
    uart_rx = 1;
    repeat(BITRATE) @(posedge clk)
    uart_rx = 1;
    repeat(BITRATE) @(posedge clk)
    uart_rx = 1;
    repeat(BITRATE) @(posedge clk)
    uart_rx = 0;
    repeat(BITRATE) @(posedge clk)
    uart_rx = 1;
    repeat(BITRATE) @(posedge clk)
    uart_rx = 1;
    repeat(BITRATE) @(posedge clk)
    uart_rx = 0;
    repeat(BITRATE) @(posedge clk)
    uart_rx = 1;

    // end bit
    repeat(BITRATE) @(posedge clk)
    uart_rx = 1;

    repeat(BITRATE * 2) @(posedge clk)

    // start data: 01001001
    uart_rx = 0;
    repeat(BITRATE) @(posedge clk)
    uart_rx = 1;
    repeat(BITRATE) @(posedge clk)
    uart_rx = 0;
    repeat(BITRATE) @(posedge clk)
    uart_rx = 0;
    repeat(BITRATE) @(posedge clk)
    uart_rx = 1;
    repeat(BITRATE) @(posedge clk)
    uart_rx = 0;
    repeat(BITRATE) @(posedge clk)
    uart_rx = 0;
    repeat(BITRATE) @(posedge clk)
    uart_rx = 1;

    // end bit
    repeat(BITRATE) @(posedge clk)
    uart_rx = 1;


    repeat(BITRATE) @(posedge clk)

    #1800000 $finish;
  end

endmodule
