module alu(
    input  wire       a,
    input  wire       b,
    input  wire [1:0] alu_op,
    output reg       y
);

always @ (*)
begin
    case (alu_op)
        2'b00: y = a & b;  // AND
        2'b01: y = a | b;  // OR
        2'b10: y = a ^ b;  // XOR
        2'b11: y = ~a;     // NOT
    endcase
end

endmodule
