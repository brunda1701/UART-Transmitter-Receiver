`timescale 1ns/1ps

module uart_tb;

    reg clk;
    reg rst;
    reg tx_start;

    reg [7:0] data_in;

    wire tx;
    wire busy;

    wire [7:0] data_out;
    wire data_valid;


    // -------------------------
    // UART TRANSMITTER
    // -------------------------

    uart_tx TX (
        .clk(clk),
        .rst(rst),
        .tx_start(tx_start),
        .data_in(data_in),
        .tx(tx),
        .busy(busy)
    );


    // -------------------------
    // UART RECEIVER
    // -------------------------

    uart_rx RX (
        .clk(clk),
        .rst(rst),
        .rx(tx),
        .data_out(data_out),
        .data_valid(data_valid)
    );


    // -------------------------
    // CLOCK
    // -------------------------

    always #5 clk = ~clk;


    // -------------------------
    // TEST
    // -------------------------

    initial begin

        // Create waveform
        $dumpfile("uart.vcd");
        $dumpvars(0, uart_tb);

        // Initial values
        clk      = 0;
        rst      = 1;
        tx_start = 0;
        data_in  = 8'b0;

        // Reset
        #20;

        rst = 0;

        // Send 10101010
        data_in  = 8'b10101010;
        tx_start = 1;

        #10;

        tx_start = 0;

        // Wait for transmission
        #200;

        $display("Transmitted Data = %b", data_in);
        $display("Received Data    = %b", data_out);

        if (data_in == data_out)
            $display("TEST PASSED");

        else
            $display("TEST FAILED");

        $finish;

    end

endmodule