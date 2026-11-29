module uarttx #(
  parameter integer CLK_CYCLE = (27000000 / 115200) // baudrate of 115200
) (
    input wire clk,
    input wire reset,
    output wire uart_tx_pin,
    output wire tx_pin
);

  localparam[2:0] PRE_IDLE = 0,
             IDLE = 1,
             START = 2,
             DATA = 3,
             SEND = 4,
             WAIT = 5,
             END = 6;

  reg [7:0] tick = 0;

  reg[1:0] uart_tx_reg;
  reg[7:0] uart_tx_data;

  assign uart_tx_pin = uart_tx_reg;
  assign tx_pin = uart_tx_reg;

  reg[2:0] state = WAIT;
  reg[2:0] next_state = PRE_IDLE;

  //reverse order string
  reg[1:8*15] str = "hello world\r\n";

  // least significant bit order
  reg[7:0] data_to_send;

  integer char_count = 1;
  integer base = 0;

  initial begin
    uart_tx_reg <= 1;
  end

  // set a ready state, so we can send at baudrate
  always @(posedge clk) begin

    // reset everything
    if (!reset) begin
      // set idle
      uart_tx_reg <= 1;
      state <= PRE_IDLE;
      next_state <= IDLE;
      char_count <= 1;
      tick <= 0;
      data_to_send <= str[char_count+:8];
      base <= 0;
    end

    if (tick < (CLK_CYCLE-1)) begin
        tick <= tick +1;
    end else begin
        tick <= 0;
        if (state == WAIT) begin
          state <= DATA;
        end else if (state == IDLE) begin
          state <= DATA;
        end else if (state == PRE_IDLE) begin
          uart_tx_reg <= 1;
          state <= WAIT;
          next_state <= START;
        end
    end


    if (state != WAIT) begin
      if (next_state == START) begin
        state <= WAIT;
        next_state <= SEND;
        uart_tx_reg <= 0;
        char_count <= char_count +8;
      end else if (next_state == SEND) begin
        state <= WAIT;
        next_state <= SEND;

        if (base == 8) begin
          // send end of char
          uart_tx_reg <= 1;
          base <= 0;
          data_to_send <= str[char_count+: 8];
          state <= WAIT;
          next_state <= START;
        end else begin
          uart_tx_reg <= data_to_send[base];
          base <= base +1;
        end
      end
    end
  end

endmodule
