`timescale 1ns/1ps
// Self-checking testbench: verifies the state sequence and the reset behaviour.
module tb_traffic_light;
    reg        clk = 0, reset = 1;
    wire [1:0] NS_light, EW_light;
    reg  [1:0] exp_ns [0:3];
    reg  [1:0] exp_ew [0:3];
    integer    i, errors = 0;

    traffic_light_controller uut (.clk(clk), .reset(reset), .NS_light(NS_light), .EW_light(EW_light));

    always #5 clk = ~clk;                       // 10 ns period

    initial begin
        // state 0..3 : NS green / NS yellow / EW green / EW yellow
        exp_ns[0] = 2'b10; exp_ew[0] = 2'b00;
        exp_ns[1] = 2'b01; exp_ew[1] = 2'b00;
        exp_ns[2] = 2'b00; exp_ew[2] = 2'b10;
        exp_ns[3] = 2'b00; exp_ew[3] = 2'b01;
    end

    initial $monitor("t=%0t  NS=%b  EW=%b", $time, NS_light, EW_light);

    task check(input integer idx);
        begin
            if (NS_light !== exp_ns[idx] || EW_light !== exp_ew[idx]) begin
                errors = errors + 1;
                $display("FAIL t=%0t: NS=%b EW=%b (expected %b %b)", $time, NS_light, EW_light, exp_ns[idx], exp_ew[idx]);
            end
        end
    endtask

    initial begin
        $dumpfile("traffic_light.vcd");
        $dumpvars(0, tb_traffic_light);

        #12 reset = 0;                          // release reset between clock edges
        check(0);                               // reset state: NS green, EW red

        for (i = 1; i <= 8; i = i + 1) begin    // two full cycles
            @(posedge clk); #1;
            check(i % 4);
        end

        #2 reset = 1; #1;                       // mid-run reset returns to state 0
        check(0);
        #10 reset = 0;

        if (errors == 0) $display("ALL TESTS PASSED");
        else             $display("%0d TEST(S) FAILED", errors);
        $finish;
    end
endmodule
