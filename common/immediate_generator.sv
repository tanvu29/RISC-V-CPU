`include "constants.sv"

module immediate_generator (
    input logic [31:0] instruction,
    output logic [31:0] immediate
);

    always_comb begin
        immediate = 32'b0;
        case (instruction[6:0])
            // I-type
            `OPCODE_LOAD, `OPCODE_OP_IMM, `OPCODE_JALR:
                immediate = {{20{instruction[31]}}, instruction[31:20]};

            // S-type
            `OPCODE_STORE:
                immediate = {{20{instruction[31]}}, instruction[31:25], instruction[11:7]};

            // B-type
            `OPCODE_BRANCH:
                immediate = {{19{instruction[31]}}, instruction[31], instruction[7], instruction[30:25], instruction[11:8], 1'b0};

            // U-type
            `OPCODE_LUI, `OPCODE_AUIPC:
                immediate = {instruction[31:12], 12'b0};

            // J-type
            `OPCODE_JAL:
                immediate = {{11{instruction[31]}}, instruction[31], instruction[19:12], instruction[20], instruction[30:21], 1'b0};

            default: immediate = 32'b0;
        endcase
    end

endmodule
