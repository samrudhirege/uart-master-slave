`timescale 1ns/1ps

module tb_uart;
    // Clock and reset
    reg clk = 0;
    reg reset = 1;

    // Master data
    reg [7:0] data = 8'h5A; // example data
    wire tx, done;

    // Slave signals
    wire [7:0] received;
    wire ready;

    // Instantiate Master
    uart_master M(
        .clk(clk),
        .reset(reset),
        .data(data),
        .tx(tx),
        .done(done)
    );

    // Instantiate Slave
    uart_slave S(
        .clk(clk),
        .reset(reset),
        .tx(tx),
        .received(received),
        .ready(ready)
    );

    // Clock generation
    always #5 clk = ~clk; // 100 MHz clock

    // VCD dump for GTKWave
    initial begin
        $dumpfile("uart_tb.vcd");
        $dumpvars(0, tb_uart);

        // Apply reset
        reset = 1;
        #20;
        reset = 0;

        // Wait for data transmission to complete
        wait(done == 1);
        #50;

        // Display result in console
        $display("Master sent: %h", data);
        $display("Slave received: %h", received);

        $finish;
    end
endmodule

