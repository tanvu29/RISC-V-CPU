module register #(
    parameter int WIDTH = 32,
    parameter int INITIAL = 0
) (
    input logic clk,
    input logic reset,
    input logic write_enable,
    input logic [WIDTH-1:0] next,
    output logic [WIDTH-1:0] value
);

    always_ff @(posedge clk) begin
        if (reset)              value <= INITIAL;
        else if (write_enable)  value <= next;
    end

endmodule
