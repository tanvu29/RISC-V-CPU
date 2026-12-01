module multiplexer #(
    parameter int WIDTH = 32,
    parameter int CHANNELS = 2
)(
    input logic [(CHANNELS * WIDTH)-1:0] in_bus,
    input logic [$clog2(CHANNELS)-1:0] select,
    output logic [WIDTH-1:0] out
);

    genvar i;

    // N channels of some bit width
    logic [WIDTH-1:0] input_array [0:CHANNELS-1];

    assign out = input_array[select];

    // Take the packed input bus, organize by channels, and reverse the order so
    // select index 0 corresponds to the MSB
    //
    // Then input bus can look like this: {channel_1, channel_2, ..., channel_N}
    // where input_array[0] = channel_1

    for (i = 0; i < CHANNELS; i = i + 1) begin: array_assignments
        assign input_array[(CHANNELS-1)-i] = in_bus[(i*WIDTH) +: WIDTH];
    end

endmodule
