module top #(
    parameter IMEM_INIT_FILE_PREFIX = "",
    parameter DMEM_INIT_FILE_PREFIX = "",
    parameter CLK_FREQ = 12000000
)(
    input  logic clock,
    input  logic reset,

    // LED outputs
    output logic led,
    output logic red,
    output logic green,
    output logic blue
);

    // instruction memory signals
    logic [31:0] imem_address;
    logic [31:0] imem_read_data;

    // data memory signals
    logic [31:0] dmem_address;
    logic [31:0] dmem_read_data;
    logic [31:0] dmem_write_data;

    logic [2:0] dmem_funct3;
    logic dmem_read_enable;
    logic dmem_write_enable;

    // processor
    riscv_core cpu (
        .clock              (clock),
        .reset              (reset),

        // instruction memory interface
        .imem_address       (imem_address),
        .imem_read_data     (imem_read_data),

        // data memory interface
        .dmem_address       (dmem_address),
        .dmem_read_data     (dmem_read_data),
        .dmem_write_data    (dmem_write_data),
        .dmem_funct3        (dmem_funct3),
        .dmem_read_enable   (dmem_read_enable),
        .dmem_write_enable  (dmem_write_enable)
    );

    // memory
    memory #(
        .IMEM_INIT_FILE_PREFIX (IMEM_INIT_FILE_PREFIX),
        .DMEM_INIT_FILE_PREFIX (DMEM_INIT_FILE_PREFIX),
        .CLK_FREQ              (CLK_FREQ)
    ) memory (
        .clk            (clock),

        // data memory interface
        .funct3         (dmem_funct3),
        .dmem_wren      (dmem_write_enable),
        .dmem_address   (dmem_address),
        .dmem_data_in   (dmem_write_data),
        .dmem_data_out  (dmem_read_data),

        // instruction memory interface
        .imem_address   (imem_address),
        .imem_data_out  (imem_read_data),

        // memory peripherals
        .reset          (),
        .led            (led),
        .red            (red),
        .green          (green),
        .blue           (blue)
    );

endmodule
