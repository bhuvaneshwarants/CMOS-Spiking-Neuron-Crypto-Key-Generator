`timescale 1ns/1ps

module lif_neuron_tb;
    reg         clk;
    reg         rst;
    reg  [3:0]  input_current;
    wire        spike;

    // DUT
    lif_neuron uut (
        .clk(clk),
        .rst(rst),
        .input_current(input_current),
        .spike(spike)
    );

    // clock: 100 MHz (10 ns period)
    initial clk = 1'b0;
    always #5 clk = ~clk;

    // stimulus
    initial begin
        // optional: enable full signal access in ModelSim with: vsim -voptargs=+acc lif_neuron_tb
        rst = 1'b1;
        input_current = 4'd0;
        repeat (2) @(posedge clk);
        rst = 1'b0;

        // phase 1: low stimulus (slow charge ? occasional spikes)
        input_current = 4'd2;   repeat (40) @(posedge clk);

        // phase 2: stronger input (more frequent spikes)
        input_current = 4'd4;   repeat (40) @(posedge clk);

        // phase 3: varying input to show timing variability
        input_current = 4'd3;   repeat (20) @(posedge clk);
        input_current = 4'd1;   repeat (20) @(posedge clk);
        input_current = 4'd5;   repeat (20) @(posedge clk);

        // phase 4: no input (leak back to zero; no spikes)
        input_current = 4'd0;   repeat (20) @(posedge clk);

        $finish;
    end

    // text log for quick verification (hierarchical reference to internal reg)
    // In ModelSim, this prints a line each cycle so you can see potential & spikes.
    initial begin
        $display(" time  | icurr | potential | spike");
        $display("-------+-------+-----------+------");
        forever begin
            @(posedge clk);
            $display("%6t | %2d    | %3d        | %1b",
                     $time, input_current, uut.membrane_potential, spike);
        end
    end
endmodule

