module inmem (
    input  wire [2:0] address,
    output wire [5:0] instruction
);

    reg [5:0] memory [0:7];

    // Program
    initial begin
        memory[0] = 6'b000001; // LDA 1
        memory[1] = 6'b010010; // AND 2
        memory[2] = 6'b011011; // OR 3
        memory[3] = 6'b100000; // XOR 0
        memory[4] = 6'b101000; // NOT
        memory[5] = 6'b001100; // STA 4
        memory[6] = 6'b110000; // JMP 0
        memory[7] = 6'b111000; // HLT
    end

    assign instruction = memory[address];

endmodule
