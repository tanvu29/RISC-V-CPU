`include "constants.sv"


module control_transfer (
    input logic zero,
    input logic negative,
    input logic carry,
    input logic overflow,
    input logic [2:0] funct3,
    output logic take_branch
);

always_comb begin
    // utilize ALU arithmetic flags
    case (funct3)
        `BRANCH_EQ:     take_branch = zero;
        `BRANCH_NE:     take_branch = !zero;
        `BRANCH_LT:     take_branch = negative ^ overflow;
        `BRANCH_GE:     take_branch = !(negative ^ overflow);
        `BRANCH_LTU:    take_branch = !carry;
        `BRANCH_GEU:    take_branch = carry;
        default:        take_branch = 1'b0;
    endcase
end

endmodule
