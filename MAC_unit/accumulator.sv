module accumulator (input clk,input product_valid,input [18:0] from_multiplier,output reg [18:0] accumulator_value = 19'd0,output logic done = 1'b0);
    reg [3:0] operations_completed = 4'd0;

    always @(posedge clk) begin
        if (product_valid && !done) begin
            accumulator_value <= from_multiplier;
            operations_completed <= operations_completed + 4'd1;
            if (operations_completed == 4'd7)
                done <= 1'b1;
        end
    end
endmodule