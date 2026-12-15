module MAC (input clk, input en, input wire [7:0] a [0:7], input wire[7:0] b [0:7],output [18:0] result, output logic done); // how do you trigger when result is "ready"
    // declare reg wires etc. 
    // need enable and reset for initialization of module 
    // when count reaches 7 you stop execution 
    reg [3:0] count = 4'd0;
    logic product_valid = 1'b0; 
    wire issue = en && (count < 4'd8); 
    always @(posedge clk) begin 
        product_valid <= issue; 
        if (issue) begin
            count <= count + 4'd1; 
        end 
    end 
    wire [15:0] mult_res;   
    wire [18:0] accum_val; 
    wire [18:0] new_accum_val;
    multiplier mult(.clk(clk), .a(a), .b(b),.cell_idx(count),.value(mult_res));
    adder add(.accum_value(result),.mult_result(mult_res), .result(new_accum_val)); 
    accumulator accum(.clk(clk),.product_valid(product_valid),.from_multiplier(new_accum_val),.accumulator_value(result),.done(done)); 
endmodule 