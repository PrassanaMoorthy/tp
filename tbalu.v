`timescale 1ns/1ps

module tbalu;

    reg a;
    reg b;
    reg [1:0] alu_op;
    wire y;

    alu dut (
        .a(a),
        .b(b),
        .alu_op(alu_op),
        .y(y)
    );

    initial begin

        // AND
        alu_op = 2'b00;
        a = 0; b = 0; #10;
        a = 0; b = 1; #10;
        a = 1; b = 0; #10;
        a = 1; b = 1; #10;

        // OR
        alu_op = 2'b01;
        a = 0; b = 0; #10;
        a = 0; b = 1; #10;
        a = 1; b = 0; #10;
        a = 1; b = 1; #10;

        // XOR
        alu_op = 2'b10;
        a = 0; b = 0; #10;
        a = 0; b = 1; #10;
        a = 1; b = 0; #10;
        a = 1; b = 1; #10;

        // NOT
        alu_op = 2'b11;
        a = 0; b = 0; #10;
        a = 1; b = 0; #10;

        $finish;
    end

    initial begin
        $monitor("Time=%0t a=%b b=%b alu_op=%b y=%b",
                 $time, a, b, alu_op, y);
    end

endmodule
