module lif_neuron_array_top(
    input clk,
    input rst,
    input [3:0] base_input,
    output [7:0] spike_out,
    output [127:0] key_out
);

lif_neuron_array U1 (
    .clk(clk),
    .rst(rst),
    .base_input(base_input),
    .spike_out(spike_out)
);

key_generator U2 (
    .clk(clk),
    .rst(rst),
    .spike_in(spike_out),
    .key_out(key_out)
);

endmodule

