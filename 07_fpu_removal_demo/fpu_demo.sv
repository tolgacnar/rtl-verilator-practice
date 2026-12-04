module fpu_demo#(
    parameter WIDTH=32
)(
    input logic rst,
    input logic clk,
    input logic [WIDTH-1:0] a,
    input logic [WIDTH-1:0] b,
    output logic [WIDTH-1:0] out,
    output logic [WIDTH-1:0] result

);
    always_ff @(posedge clk) begin
        if(rst)
            out<='0;
        else 
            out<= a+b;
    end
    `ifdef DEMO_FPU_ENABLE
        float_mul fmul (
            .clk,
            .rst,
            .a,
            .b,
            .result
        );
    `else 
        assign result='0;
    `endif

endmodule
