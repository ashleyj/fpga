module uart_buffer_tb();

reg clk;
reg reset;
reg tx_pin;


uart_buffer#(
  .BITRATE(27_000_000/115_200)) 
  uart_buffer (
  .clk(clk),
  .reset(reset),
  .uart_tx_pin(tx_pin)
  );

  // dump wave
  initial begin
    $dumpvars(0, uart_buffer_tb);
    $dumpvars(0, uart_buffer_tb.uart_buffer.fifo.mem[0]);
    $dumpvars(0, uart_buffer_tb.uart_buffer.fifo.mem[1]);
  end

  initial begin
    clk = 0;
    forever begin
      #10 clk = ~clk;
    end
  end

  
  task check(input [8:0] expected);
    if (tx_pin !== expected) $error("FAIL at t=%0t: expected=%b actual=%b", $time, expected, tx_pin);
    else $display("PASS at t=%0t: data=%b", $time, tx_pin);
  endtask


  initial begin

    @(posedge clk) reset = 0;

    @(posedge clk) reset = 1;

    repeat(400) @(posedge clk);


    #1800000 $finish;
  end

endmodule
