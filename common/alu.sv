`include "constants.sv"


module alu (
    input logic [3:0] alu_function,
    input logic signed [31:0] operand_a,
    input logic signed [31:0] operand_b,
    output logic [31:0] result,
    output logic zero,
    output logic negative,
    output logic carry,     // checks unsigned overflow
    output logic overflow   // checks signed overflow
);

    logic [32:0] add_result;
    logic [32:0] sub_result;

    always_comb begin
        result = 32'b0;
        carry = 1'b0;
        overflow = 1'b0;

        // Extend results to 33 bits to handle carry bit
        add_result = {1'b0, operand_a} + {1'b0, operand_b};
        sub_result = {1'b0, operand_a} - {1'b0, operand_b};

        case (alu_function)
            `ALU_ADD:   begin
                result = operand_a + operand_b;

                // Carry bit is MSB of 33-bit sum
                carry = add_result[32];

                // When adding signed numbers, an overflow only occurs
                // when the two addends are positive and sum is negative
                // or the addends are both negative and the sum is positive.
                overflow = (operand_a[31] && operand_b[31] && ~result[31]) ||
                           (~operand_a[31] && ~operand_b[31] && result[31]);
            end


            `ALU_SUB:   begin
                result = operand_a - operand_b;

                // Carry flag used as a borrow bit. If it is still there
                // after subtraction, then no borrowing was needed. If it
                // was reset, b > a and the borrow bit was "used."
                // Unsigned overflow when Cout = 0, so invert the MSB.
                carry = ~sub_result[32];

                // When subtracting signed numbers, an overflow only occurs
                // when the minuend is positive and the subtrahend is negative
                // and difference is negative or when the minuend is negative
                // and the subtrahend is positive and the difference is positive.
                // minuend - subtrahend = difference
                overflow = (operand_a[31] && ~operand_b[31] && ~result[31]) ||
                           (~operand_a[31] && operand_b[31] && result[31]);
            end

            // Only bit shifts up to 32 positions are supported, so take only the
            // first 5 bits of b as the shift amount.
            `ALU_SLL:   result = operand_a << operand_b[4:0];
            `ALU_SRL:   result = operand_a >> operand_b[4:0];
            `ALU_SRA:   result = operand_a >>> operand_b[4:0];

            // Make it explicit for comparison flags that result should be concatenated
            // with all zeros.
            `ALU_SLT:   result = {31'b0, operand_a < operand_b};
            `ALU_SLTU:  result = {31'b0, $unsigned(operand_a) < $unsigned(operand_b)};

            // Bitwise operations
            `ALU_XOR:   result = operand_a ^ operand_b;
            `ALU_OR:    result = operand_a | operand_b;
            `ALU_AND:   result = operand_a & operand_b;

            default:    result = 32'b0;
        endcase
    end

    assign zero = (result == 32'b0);
    assign negative = result[31];

endmodule
