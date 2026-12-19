

module pipeline_controlpath (
    input logic [6:0] inst_opcode,
    input logic [2:0] inst_funct3,
    input logic [6:0] inst_funct7,

    input logic zero,
    input logic negative,
    input logic carry,
    input logic overflow,

    input logic [1:0] branch_status,
    input logic want_stall,
    output logic pc_write_enable,
    output logic no_stall,
    output logic jump_start,
    output logic inject_bubble,

    output logic regfile_write_enable,
    output logic alu_operand_a_select,
    output logic alu_operand_b_select,
    output logic data_mem_read_enable,
    output logic data_mem_write_enable,
    output logic [2:0] reg_writeback_select,
    output logic [1:0] next_pc_select,

    output logic [4:0] alu_function
);

    logic take_branch;
    logic [1:0] alu_op_type;

    pipeline_control pipeline_control(
        .instruction_opcode     (inst_opcode),
        .take_branch            (take_branch),
        .branch_status          (branch_status),
        .want_stall             (want_stall),
        .pc_write_enable        (pc_write_enable),
        .no_stall               (no_stall),
        .jump_start             (jump_start),
        .inject_bubble          (inject_bubble),
        .regfile_write_enable   (regfile_write_enable),
        .alu_operand_a_select   (alu_operand_a_select),
        .alu_operand_b_select   (alu_operand_b_select),
        .alu_op_type            (alu_op_type),
        .data_mem_read_enable   (data_mem_read_enable),
        .data_mem_write_enable  (data_mem_write_enable),
        .reg_writeback_select   (reg_writeback_select),
        .next_pc_select         (next_pc_select)
    );

    control_transfer control_transfer(
        .zero           (zero),
        .negative       (negative),
        .carry          (carry),
        .overflow       (overflow),
        .funct3         (inst_funct3),
        .take_branch    (take_branch)
    );

    alu_control alu_control(
        .alu_op_type    (alu_op_type),
        .funct3         (inst_funct3),
        .funct7         (inst_funct7),
        .alu_function   (alu_function)
    );

endmodule
