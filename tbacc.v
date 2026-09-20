`timescale 1ns/1ps

module tbacc;

    reg clk;
    reg reset;
    reg load;
    reg data_in;
    wire data_out;

    acc dut (
        .clk(clk),
        .reset(reset),
        .load(load),
        .data_in(data_in),
        .data_out(data_out)
    );

    // Clock: 10 ns period
    always #5 clk = ~clk;

    initial begin

        clk = 0;
        reset = 1;
        load = 0;
        data_in = 0;

        // Reset
        #10;
        reset = 0;

        // Load 1
        load = 1;
        data_in = 1;
        #10;

        // Hold 1
        load = 0;
        data_in = 0;
        #10;

        // Load 0
        load = 1;
        data_in = 0;
        #10;

        // Hold 0
        load = 0;
        #10;

        $finish;
    end

    initial begin
        $monitor("Time=%0t clk=%b reset=%b load=%b data_in=%b data_out=%b",
                 $time, clk, reset, load, data_in, data_out);
    end

endmodule
