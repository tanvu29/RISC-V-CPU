module multiplexer8 #(
    parameter  WIDTH = 32
) (
    input logic [WIDTH-1:0]  in0,
    input logic [WIDTH-1:0]  in1,
    input logic [WIDTH-1:0]  in2,
    input logic [WIDTH-1:0]  in3,
    input logic [WIDTH-1:0]  in4,
    input logic [WIDTH-1:0]  in5,
    input logic [WIDTH-1:0]  in6,
    input logic [WIDTH-1:0]  in7,
    input logic [2:0]        sel,
    output logic [WIDTH-1:0] out
);

    multiplexer #(
        .WIDTH(WIDTH),
        .CHANNELS(8)
    ) multiplexer (
        .in_bus({in0, in1, in2, in3, in4, in5, in6, in7}),
        .sel(sel),
        .out(out)
    );

endmodule