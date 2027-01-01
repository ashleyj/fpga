module cpu_tb();

  reg clk;
  reg reset;

  cpu cpu (
    .clk(clk),
    .reset(reset)
  );


  integer i;
  initial begin
    $dumpvars(0, cpu_tb);
    $dumpvars(0, cpu_tb.cpu.operation);
    $dumpvars(0, cpu_tb.cpu.operation.memory_router);
    for (i= 0; i< 59; i= i+ 1) begin
      $dumpvars(0, cpu.loader[i]);
    end
    $dumpvars(0, cpu.operation.memory_router.mem[256]);
    $dumpvars(0, cpu.operation.register[0]);
    $dumpvars(0, cpu.operation.register[1]);
    $dumpvars(0, cpu.operation.register[5]);
    $dumpvars(0, cpu.operation.register[10]);
    $dumpvars(0, cpu.operation.register[11]);
    for (i= 0; i< 16; i= i+ 1) begin
      $dumpvars(0, cpu.operation.memory_router.uart_buffer.fifo.mem[i]);
    end
  end

  initial begin
    clk = 0;
    forever begin
      #10 clk = ~clk;
    end
  end
  
  initial begin

    @(posedge clk) reset = 0;

    @(posedge clk) reset = 1;

    repeat(4000) @(posedge clk);
    @(posedge clk) reset = 0;
    @(posedge clk) reset = 1;

    repeat(40) @(posedge clk);
    @(posedge clk) reset = 0;
    @(posedge clk) reset = 1;
    @(posedge clk) reset = 0;
    @(posedge clk) reset = 1;

    #1800000 $finish;
  end



endmodule
