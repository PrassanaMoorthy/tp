module tbpc;

    reg clk;
    reg reset;
    reg pc_load;
    reg [2:0] pc_in;
    wire [2:0] pc;

    integer errors;

    pc dut (
        .clk(clk),
        .reset(reset),
        .pc_load(pc_load),
        .pc_in(pc_in),
        .pc(pc)
    );

    // Clock
    always #5 clk = ~clk;

    task check;
        input [2:0] expected;
        begin
            #1;
            if (pc !== expected) begin
                $display("FAIL: expected=%b got=%b",
                         expected, pc);
                errors = errors + 1;
            end
            else begin
                $display("PASS: expected=%b got=%b",
                         expected, pc);
            end
        end
    endtask

    initial begin

        clk = 0;
        reset = 1;
        pc_load = 0;
        pc_in = 3'b000;
        errors = 0;

        // Reset
        @(posedge clk);
        check(3'b000);

        // Normal increment
        reset = 0;
        pc_load = 0;

        @(posedge clk);
        check(3'b001);

        @(posedge clk);
        check(3'b010);

        @(posedge clk);
        check(3'b011);

        // Load address 101
        pc_load = 1;
        pc_in = 3'b101;

        @(posedge clk);
        check(3'b101);

        // Increment after load
        pc_load = 0;

        @(posedge clk);
        check(3'b110);

        @(posedge clk);
        check(3'b111);

        // Check wrap-around
        @(posedge clk);
        check(3'b000);

        // Final result
        if (errors == 0) begin
            $display("==============================");
            $display("     PC TEST PASSED");
            $display("==============================");
        end
        else begin
            $display("==============================");
            $display("     PC TEST FAILED");
            $display("     Errors = %0d", errors);
            $display("==============================");
        end

        $finish;

    end

endmodule
