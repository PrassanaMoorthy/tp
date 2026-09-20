`timescale 1ns/1ps

module tbireg;

    reg clk;
    reg reset;
    reg load;
    reg [5:0] instruction_in;
    wire [5:0] instruction_out;

    integer errors;

    ireg dut (
        .clk(clk),
        .reset(reset),
        .load(load),
        .instruction_in(instruction_in),
        .instruction_out(instruction_out)
    );

    always #5 clk = ~clk;

    task check;
        input [5:0] expected;
        begin
            #1;
            if (instruction_out !== expected) begin
                $display("FAIL: expected=%b got=%b",
                         expected, instruction_out);
                errors = errors + 1;
            end
            else begin
                $display("PASS: expected=%b got=%b",
                         expected, instruction_out);
            end
        end
    endtask

    initial begin

        clk = 0;
        reset = 1;
        load = 0;
        instruction_in = 6'b000000;
        errors = 0;

        // Reset
        @(posedge clk);
        check(6'b000000);

        // Remove reset
        reset = 0;

        // Load instruction: LDA 1
        load = 1;
        instruction_in = 6'b000001;

        @(posedge clk);
        check(6'b000001);

        // Hold instruction
        load = 0;
        instruction_in = 6'b111111;

        @(posedge clk);
        check(6'b000001);

        // Load another instruction: AND 2
        load = 1;
        instruction_in = 6'b010010;

        @(posedge clk);
        check(6'b010010);

        // Hold instruction
        load = 0;

        @(posedge clk);
        check(6'b010010);

        // Final result
        if (errors == 0) begin
            $display("==============================");
            $display("     IREG TEST PASSED");
            $display("==============================");
        end
        else begin
            $display("==============================");
            $display("     IREG TEST FAILED");
            $display("     Errors = %0d", errors);
            $display("==============================");
        end

        $finish;

    end

endmodule
