`timescale 1ps/1ps

module multiplier_tb;
    logic clk;
    logic [7:0] a [0:7];
    logic [7:0] b [0:7];
    logic [3:0] cell_idx;
    wire [15:0] value;

    always #10 clk = ~clk;

    multiplier dut(
        .clk(clk),
        .a(a),
        .b(b),
        .cell_idx(cell_idx),
        .value(value)
    );

    task check(input [3:0] idx, input [15:0] expected);
        cell_idx = idx;
        @(posedge clk);
        #5;
        if (value !== expected)
            $fatal(1, "FAIL: idx=%d expected=%d got=%d",
                   idx, expected, value);
        else
            $display("PASS: idx=%d value=%d", idx, value);
    endtask

    initial begin
        $dumpfile("multiplier.vcd");
        $dumpvars(0, multiplier_tb);

        clk = 0;
        cell_idx = 0;

        a[0] = 2;   
        b[0] = 2;
        a[1] = 5;   
        b[1] = 7;
        a[2] = 0;   
        b[2] = 100;
        a[3] = 1;   
        b[3] = 255;
        a[4] = 255; 
        b[4] = 255;
        a[5] = 128; 
        b[5] = 2;
        a[6] = 15;  
        b[6] = 20;
        a[7] = 100; 
        b[7] = 100;

        check(0, 4);
        check(1, 35);
        check(2, 0);
        check(3, 255);
        check(4, 65025);
        check(5, 256);
        check(6, 300);
        check(7, 10000);
        check(0, 4);

        $display("ALL TESTS PASSED");
        $finish;
    end
endmodule