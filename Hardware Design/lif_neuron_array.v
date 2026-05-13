module lif_neuron_array (
    input clk,
    input rst,
    input [3:0] base_input,
    output [7:0] spike_out
);

genvar i;
generate
    for (i = 0; i < 8; i = i + 1) begin : NEURONS
        lif_neuron U (
            .clk(clk),
            .rst(rst),
            .input_current(base_input + i),
            .spike(spike_out[i])
        );
    end
endgenerate

endmodule


