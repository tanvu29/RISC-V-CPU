module multiplexer4 #(
    parameter  WIDTH = 32
) (
    input logic [WIDTH-1:0]  in0,
    input logic [WIDTH-1:0]  in1,
    input logic [WIDTH-1:0]  in2,
    input logic [WIDTH-1:0]  in3,
    input logic [1:0]        sel,
    output logic [WIDTH-1:0] out
);

    multiplexer #(
        .WIDTH(WIDTH),
        .CHANNELS(4)
    ) multiplexer (
        .in_bus({in0, in1, in2, in3}),
        .sel(sel),
        .out(out)
    );

endmodule