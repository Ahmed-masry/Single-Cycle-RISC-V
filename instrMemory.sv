module instrMemory (
    input [31:0] Pc,      // Pc input to read instr
    output reg [31:0] instr // Output instr
);

    // Define the instruction memory array
    reg [31:0] memory [0:255];

    // Initialize the instruction memory with example instructions
    initial begin
        memory[0]  = 32'b000000000101_00000_000_00011_0010011; // addi x3, x0, 12
        memory[1]  = 32'b000000011100_00011_000_00011_0010011; // addi x7, x3, -9
        memory[2]  = 32'b111111110111_00011_110_00100_0110011; // or x4, x7, x2
        memory[3]  = 32'b000000000010_00011_111_00100_0110011; // and x5, x3, x4
        memory[4]  = 32'b000000000100_00100_000_00101_0110011; // add x5, x5, x4
        memory[5]  = 32'b000000010111_00101_000_00101_1100011; // beq x5, x7, end
        memory[6]  = 32'b000000000100_00100_010_00100_0110011; // slt x4, x3, x4
        memory[7]  = 32'b000000000000_00100_000_00100_1100011; // beq x4, x0, around
        memory[8]  = 32'b000000000000_00000_000_00101_0010011; // addi x5, x0, 0
        memory[9]  = 32'b000000000010_00100_010_00100_0110011; // around: slt x4, x7, x2
        memory[10] = 32'b000000000101_00100_000_00101_0110011; // add x7, x4, x5
        memory[11] = 32'b010000000010_00111_000_00111_0110011; // sub x7, x7, x2
        memory[12] = 32'b000000010111_00111_010_00010_0100011; // sw x7, 84(x3)
        memory[13] = 32'b000000011000_00000_010_00010_0000011; // lw x2, 96(x0)
        memory[14] = 32'b000000000101_00010_000_01001_0110011; // add x9, x2, x5
        memory[15] = 32'b000000001000_00000_000_00011_1101111; // jal x3, end
        memory[16] = 32'b000000000001_00000_000_00010_0010011; // addi x2, x0, 1
        memory[17] = 32'b000000100011_00010_000_00010_0110011; // end: add x2, x2, x9
        memory[18] = 32'b000000001000_00100_010_00010_0100011; // sw x2, 0x20(x3)
        memory[19] = 32'b000000000010_00010_000_00010_1100011; // done: beq x2, x2, done
    end

    // Read the instr on every change of Pc
    always @(*) begin
        instr = memory[Pc[11:2]]; // Memory is word-Pcable, so use Pc[11:2] to make read mem {0,1,2,.....}
    end
endmodule
