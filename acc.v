module acc (
    input  wire clk,
    input  wire reset,
    input  wire load,
    input  wire data_in,
    output reg  data_out
);

always @(posedge clk) begin
    if (reset)
        data_out <= 1'b0;
    else if (load)
        data_out <= data_in;
end

endmodule
