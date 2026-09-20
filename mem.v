module data_memory (
    input  wire       clk,
    input  wire       wen,
    input  wire [2:0] address,
    input  wire       data_in,
    output wire       data_out
);

    reg memory [0:7];

    // Read
    assign data_out = memory[address];

    // Write
    always @(posedge clk) begin
        if (write_enable)
            memory[address] <= data_in;
    end

endmodule
