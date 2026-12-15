`timescale 1ns/1ps

module MAC_tb;
    logic clk = 0, en = 0;
    logic [7:0] a [0:7], b [0:7];
    wire [18:0] result;
    wire done;

    MAC dut (.clk(clk), .en(en), .a(a), .b(b), .result(result), .done(done));
    always #5 clk = ~clk;

    initial begin
        for (int i = 0; i < 8; i++) begin
            a[i] = i + 1;
            b[i] = 8'd2;
        end
        @(negedge clk);
        en = 1;
        wait (done === 1'b1);
        #1;
        if (result !== 19'd72)
            $fatal(1, "Expected 72, got %0d", result);
        $display("PASS, result = %0d", result);
        $finish;
    end

    initial #200 $fatal(1, "Timed out waiting for done (done=%b, result=%0d)", done, result);
endmodule
