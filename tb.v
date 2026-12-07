module tb5;
    reg clk, rst, D, T;
    wire Qd, Qt;

    // Instantiate the D Flip-Flop
    dff dff_uut (
        .clk(clk),
        .rst(rst),
        .D(D),
        .Q(Qd)
    );

    // Instantiate the T Flip-Flop
    tff tff_uut (
        .clk(clk),
        .rst(rst),
        .T(T),
        .Q(Qt)
    );

    // ---- Clock generation: 10 time-unit period ----
    initial clk = 0;
    always #5 clk = ~clk;

    initial begin
        // ---- VCD dump setup ----
        $dumpfile("dff_tff.vcd");   // name of the VCD file to be generated
        $dumpvars(0, tb5);          // dump all signals in this testbench hierarchy

        $monitor("Time=%0t rst=%b clk=%b | D=%b Qd=%b | T=%b Qt=%b",
                  $time, rst, clk, D, Qd, T, Qt);

        // ---- Apply asynchronous reset ----
        rst = 1; D = 0; T = 0;
        #7 rst = 0;

        // ---- Apply test vectors on successive clock edges ----
        @(negedge clk); D = 1; T = 1;
        @(negedge clk); D = 0; T = 1;
        @(negedge clk); D = 1; T = 0;
        @(negedge clk); D = 0; T = 0;
        @(negedge clk); D = 1; T = 1;
        @(negedge clk); D = 1; T = 1;

        // ---- Apply reset again mid-simulation ----
        @(negedge clk); rst = 1;
        @(negedge clk); rst = 0; D = 1; T = 1;

        #20 $finish;
    end
endmodule
