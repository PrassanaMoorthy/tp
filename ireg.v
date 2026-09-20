module ireg (
    input  wire       clk,
    input  wire       reset,
    input  wire       load,
    input  wire [5:0] instruction_in,
    output reg  [5:0] instruction_out
);

always @(posedge clk) begin
    if (reset)
        instruction_out <= 6'b000000;
    else if (load)
        instruction_out <= instruction_in;
end

endmodule
