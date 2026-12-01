module register_file (
    input logic clk,
    input logic write_enable,
    input logic [4:0] rd_address,
    input logic [4:0] rs1_address,
    input logic [4:0] rs2_address,
    input logic [31:0] rd_data,
    output logic [31:0] rs1_data,
    output logic [31:0] rs2_data
);

    // 32 registers (x0-x31) of 32-bit width
    logic [31:0] register [0:31];

    // asynchronous read ports for rs1 and rs2
    assign rs1_data = register[rs1_address];
    assign rs2_data = register[rs2_address];

    // tie down register x0 to zero
    initial register[0] = 32'b0;

    // synchronous write port for rd
    always_ff @(posedge clk) begin
        if (write_enable) begin
            if (rd_address != 5'b0) begin
                register[rd_address] <= rd_data;
            end
        end
    end

endmodule
