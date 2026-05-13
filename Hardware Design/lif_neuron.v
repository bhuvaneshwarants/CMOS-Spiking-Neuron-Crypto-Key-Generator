module lif_neuron (
    input clk,
    input rst,
    input [31:0] input_current,
    output reg spike
);

reg [4:0] membrane_potential;
parameter THRESHOLD = 10;
parameter LEAK = 1;

always @(posedge clk or posedge rst) begin
    if (rst) begin
        membrane_potential <= 0;
        spike <= 0;
    end else begin
        // Leak
        if (membrane_potential > LEAK)
            membrane_potential <= membrane_potential - LEAK;
        else
            membrane_potential <= 0;

        // Integrate
        membrane_potential <= membrane_potential + input_current;

        // Check threshold
        if (membrane_potential >= THRESHOLD) begin
            spike <= 1;
            membrane_potential <= 0;
        end else begin
            spike <= 0;
        end
    end
end

endmodule
