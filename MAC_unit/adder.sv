module adder(input [18:0] accum_value, input [15:0] mult_result, output [18:0] result); 
    assign result = accum_value + mult_result;  
endmodule
 // incoming 