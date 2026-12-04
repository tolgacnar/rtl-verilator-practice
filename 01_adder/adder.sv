module adder #(
    parameter WIDTH =32
)(
    input  logic             clk,
    input  logic             rst,
    input  logic [WIDTH-1:0] a,
    input  logic [WIDTH-1:0] b,
    output logic [WIDTH-1:0] sum


);
    always_ff @(posedge clk) begin 
        if (rst) sum <= '0;
        else     sum <= a + b;
    end
/*systemverilog*/
    initial begin
        if($test$plusargs("trace")!=0) begin
            $dumpfile("wave.vcd");
            $dumpvars();
            end
        end
endmodule
