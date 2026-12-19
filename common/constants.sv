// Instruction opcodes
`define OPCODE_OP       7'b0110011 // R-type
`define OPCODE_OP_IMM   7'b0010011 // I-type, immediates
`define OPCODE_LOAD     7'b0000011 // I-type, loads
`define OPCODE_STORE    7'b0100011 // S-type
`define OPCODE_BRANCH   7'b1100011 // B-type

`define OPCODE_LUI      7'b0110111
`define OPCODE_AUIPC    7'b0010111
`define OPCODE_JAL      7'b1101111
`define OPCODE_JALR     7'b1100111


// R-type ALU operations
`define ALU_ADD     4'b0001
`define ALU_SUB     4'b0010
`define ALU_SLL     4'b0011
`define ALU_SLT     4'b0100
`define ALU_SLTU    4'b0101
`define ALU_XOR     4'b0110
`define ALU_SRL     4'b0111
`define ALU_SRA     4'b1000
`define ALU_OR      4'b1001
`define ALU_AND     4'b1010


// Branch instructions
`define BRANCH_EQ   3'b000
`define BRANCH_NE   3'b001
`define BRANCH_LT   3'b100
`define BRANCH_GE   3'b101
`define BRANCH_LTU  3'b110
`define BRANCH_GEU  3'b111


// ALU operation types
`define CTL_ALU_ADD     2'b00
`define CTL_ALU_BRANCH  2'b01
`define CTL_ALU_OP      2'b10
`define CTL_ALU_OP_IMM  2'b11


// ALU funct3 interpretations
`define FUNCT3_ALU_ADD_SUB  3'b000 // funct7 specifies add vs subtract
`define FUNCT3_ALU_SLL      3'b001
`define FUNCT3_ALU_SLT      3'b010
`define FUNCT3_ALU_SLTU     3'b011
`define FUNCT3_ALU_XOR      3'b100
`define FUNCT3_ALU_SR       3'b101 // funct7 specifies logical vs arithmetic
`define FUNCT3_ALU_OR       3'b110
`define FUNCT3_ALU_AND      3'b111


// Register data sources
`define CTL_WRITEBACK_ALU   3'b000
`define CTL_WRITEBACK_DATA  3'b001
`define CTL_WRITEBACK_PC4   3'b010
`define CTL_WRITEBACK_IMM   3'b011


// ALU 1st operand source
`define CTL_ALU_A_RS1   1'b0
`define CTL_ALU_A_PC    1'b1


// ALU 2nd operand source
`define CTL_ALU_B_RS2   1'b0
`define CTL_ALU_B_IMM   1'b1


// PC source
`define CTL_PC_PC4      2'b00
`define CTL_PC_PC_IMM   2'b01
`define CTL_PC_RS1_IMM  2'b10
`define CTL_PC_PC4_BR   2'b11

