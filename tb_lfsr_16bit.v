`timescale 1ns / 1ps

module tb_lfsr_16bit;

    reg         clk;
    reg         rst_n;
    reg         enable;
    reg         load_seed;
    reg  [15:0] seed_in;
    wire [15:0] prbs_out;

    lfsr_16bit dut (
        .clk(clk), .rst_n(rst_n), .enable(enable),
        .load_seed(load_seed), .seed_in(seed_in), .prbs_out(prbs_out)
    );

    always #5 clk = ~clk;

    initial begin
        clk = 0; rst_n = 0; enable = 0; load_seed = 0; seed_in = 16'h0000;
        
        #20 rst_n = 1;
        #10;

        seed_in   = 16'h1234;
        load_seed = 1;
        #10 load_seed = 0;
        enable    = 1;
        
        $display("Initial Seed Loaded : 0x%h", prbs_out);
        
        #10 $display("Clock Cycle 1 Output: 0x%h (Expected: 0x2469)", prbs_out);
        #10 $display("Clock Cycle 2 Output: 0x%h (Expected: 0x48d2)", prbs_out);
        #10 $display("Clock Cycle 3 Output: 0x%h (Expected: 0x91a4)", prbs_out);
        #10 $display("Clock Cycle 4 Output: 0x%h (Expected: 0x2348)", prbs_out);
        #10 $display("Clock Cycle 5 Output: 0x%h (Expected: 0x4691)", prbs_out);
        
        #20 $finish;
    end

endmodule
