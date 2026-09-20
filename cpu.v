module cpu (
    input wire clk,
    input wire reset
);

    // -------------------------
    // Internal wires
    // -------------------------

    wire [2:0] pc;
    wire [5:0] instruction;

    wire [5:0] ir;

    wire [2:0] opcode;
    wire [2:0] addr;

    wire acc;
    wire alu_result;
    wire memory_data;

    wire acc_load;
    wire mem_write;
    wire pc_load;
    wire [1:0] alu_sel;
    wire halt;


    // -------------------------
    // Split instruction
    // -------------------------

    assign opcode = ir[5:3];
    assign addr   = ir[2:0];


    // -------------------------
    // Program Counter
    // -------------------------

    pc PC (
        .clk(clk),
        .reset(reset),
        .pc_load(pc_load),
        .pc_in(addr),
        .pc(pc)
    );


    // -------------------------
    // Instruction Memory
    // -------------------------

    inmem IM (
        .address(pc),
        .instruction(instruction)
    );


    // -------------------------
    // Instruction Register
    // -------------------------

    ireg IR (
        .clk(clk),
        .reset(reset),
        .load(1'b1),
        .instruction_in(instruction),
        .instruction_out(ir)
    );


    // -------------------------
    // Control Unit
    // -------------------------

    cu CU (
        .opcode(opcode),
        .acc_load(acc_load),
        .mem_write(mem_write),
        .pc_load(pc_load),
        .alu_sel(alu_sel),
        .halt(halt)
    );


    // -------------------------
    // Data Memory
    // -------------------------

    mem DM (
        .clk(clk),
        .write_enable(mem_write),
        .address(addr),
        .data_in(acc),
        .data_out(memory_data)
    );


    // -------------------------
    // ALU
    // -------------------------

    alu ALU (
        .A(acc),
        .B(memory_data),
        .ALU_SEL(alu_sel),
        .Y(alu_result)
    );


    // -------------------------
    // Accumulator
    // -------------------------

    acc ACC (
        .clk(clk),
        .reset(reset),
        .load(acc_load),
        .data_in(alu_result),
        .data_out(acc)
    );

endmodule
