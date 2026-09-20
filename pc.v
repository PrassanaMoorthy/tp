module pc (
    input  wire       clk,
    input  wire       reset,
    input  wire       pc_load,
    input  wire [2:0] pc_in,
    output reg  [2:0] pc
);

always @(posedge clk) begin
    if (reset)
        pc <= 3'b000;
    else if (pc_load)
        pc <= pc_in;
    else
        pc <= pc + 3'b001;
end

endmodule
