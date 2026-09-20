module cu (
    input  wire [2:0] opcode,

    output reg       acc_load,
    output reg       mem_write,
    output reg       pc_load,
    output reg [1:0] alu_sel,
    output reg       halt
);

always @(*) begin

    // Default values
    acc_load = 1'b0;
    mem_write = 1'b0;
    pc_load = 1'b0;
    alu_sel = 2'b00;
    halt = 1'b0;

    case (opcode)

        3'b000: begin
            // LDA
            acc_load = 1'b1;
        end

        3'b001: begin
            // STA
            mem_write = 1'b1;
        end

        3'b010: begin
            // AND
            acc_load = 1'b1;
            alu_sel = 2'b00;
        end

        3'b011: begin
            // OR
            acc_load = 1'b1;
            alu_sel = 2'b01;
        end

        3'b100: begin
            // XOR
            acc_load = 1'b1;
            alu_sel = 2'b10;
        end

        3'b101: begin
            // NOT
            acc_load = 1'b1;
            alu_sel = 2'b11;
        end

        3'b110: begin
            // JMP
            pc_load = 1'b1;
        end

        3'b111: begin
            // HLT
            halt = 1'b1;
        end

    endcase

end

endmodule
