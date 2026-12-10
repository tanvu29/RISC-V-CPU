`include "constants.sv"


module alu_control (
    input logic [1:0] alu_op_type,
    input logic [2:0] funct3,
    input logic [6:0] funct7,
    output logic [4:0] alu_function
);
    always_comb begin
        case (alu_op_type)
            `CTL_ALU_ADD:       alu_function = `ALU_ADD;
            `CTL_ALU_BRANCH:    alu_function = `ALU_SUB;

            // R-type instructions
            `CTL_ALU_OP: begin
                case (funct3)
                    `FUNCT3_ALU_ADD_SUB:    alu_function = funct7[5] ? `ALU_SUB : `ALU_ADD;
                    `FUNCT3_ALU_SLL:        alu_function = `ALU_SLL;
                    `FUNCT3_ALU_SLT:        alu_function = `ALU_SLT;
                    `FUNCT3_ALU_SLTU:       alu_function = `ALU_SLTU;
                    `FUNCT3_ALU_XOR:        alu_function = `ALU_XOR;
                    `FUNCT3_ALU_SRL:        alu_function = funct7[5] ? `ALU_SRA : `ALU_SRL;
                    `FUNCT3_ALU_OR:         alu_function = `ALU_OR;
                    `FUNCT3_ALU_AND:        alu_function = `ALU_AND;
                    default:                alu_function = `ALU_ADD;
                endcase
            end

            // I-type instructions
            `CTL_ALU_OP_IMM: begin
                case (funct3)
                    `FUNCT3_ALU_ADD_SUB:    alu_function = funct7[5] ? `ALU_SUB : `ALU_ADD;
                    `FUNCT3_ALU_SLL:        alu_function = `ALU_SLL;
                    `FUNCT3_ALU_SLT:        alu_function = `ALU_SLT;
                    `FUNCT3_ALU_SLTU:       alu_function = `ALU_SLTU;
                    `FUNCT3_ALU_XOR:        alu_function = `ALU_XOR;
                    `FUNCT3_ALU_SRL:        alu_function = funct7[5] ? `ALU_SRA : `ALU_SRL;
                    `FUNCT3_ALU_OR:         alu_function = `ALU_OR;
                    `FUNCT3_ALU_AND:        alu_function = `ALU_AND;
                    default:                alu_function = `ALU_ADD;
                endcase
            end

            default: alu_function = `ALU_ADD;
        endcase
    end

endmodule
