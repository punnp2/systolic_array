module multiplier(input clk,input wire [7:0] a [0:7], input wire[7:0] b [0:7], input[3:0] cell_idx, output reg [15:0] value); 
    always @(posedge clk) begin
        if (cell_idx < 4'd8) begin
            value <= a[cell_idx] * b[cell_idx];  
        end
    end 
endmodule 