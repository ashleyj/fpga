module fifo_tb();

reg clk;
reg reset;

reg[7:0] data_in;
reg write_enable;
reg queue_full;

reg[7:0] data_out;
reg read_enable;
reg data_available;

fifo fifo(
  .clk(clk),
  .reset(reset),
  .data_in(data_in),
  .write_enable(write_enable),
  .queue_full(queue_full),
  .data_out(data_out),
  .read_enable(read_enable),
  .data_available(data_available)
  );


  // dump wave
  initial begin
    $dumpvars(0, fifo_tb);
    $dumpvars(0, fifo_tb.fifo.mem[0]);
    $dumpvars(0, fifo_tb.fifo.mem[1]);
  end

  initial begin
    clk = 0;
    forever begin
      #10 clk = ~clk;
    end
  end

  
  task check(input [8:0] expected);
    if (data_out !== expected) $error("FAIL at t=%0t: expected=%b actual=%b", $time, expected, data_out);
    else $display("PASS at t=%0t: data=%b", $time, data_out);
  endtask

  integer i;

  initial begin

    @(posedge clk) reset = 0;

    @(posedge clk) reset = 1;

    data_in = 8'b11111100;

    for (i =0; i< 25; i = i+ 1) begin
      repeat(1) @(posedge clk) write_enable = 1;
      repeat(1) @(posedge clk) write_enable = 0;
    end

    if (data_available == 0) $error("FAIL: data_available should be greater than 0, was %b", data_available);
    else $display("PASS at t=%0t: data_available=%b", $time, data_available);
    repeat(2) @(posedge clk) read_enable = 1;

    check(8'b11111100);

    repeat(2) @(posedge clk) read_enable = 0;

    for (i =0; i< 25; i = i+ 1) begin
      repeat(1) @(posedge clk) read_enable = 1;
      repeat(1) @(posedge clk) read_enable = 0;
    end

    if (data_available !== 0) $error("FAIL: data_available should be 0");
    else $display("PASS at t=%0t: data_available=%b", $time, data_available);

    #180000 $finish;
  end

endmodule
