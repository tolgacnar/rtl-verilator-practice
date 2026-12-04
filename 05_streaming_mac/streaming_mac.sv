module streaming_mac #(
    parameter WIDTH =32,
    parameter LENGTH = 3
)(
    input logic clk,
    input logic rst,
    input logic [WIDTH-1:0] a,
    input logic [WIDTH-1:0] b,
    output logic [WIDTH-1:0] acc,
    output logic done

);
    logic [WIDTH-1:0] count;
    always_ff @(posedge clk) begin
        if(rst) begin
            acc <= 0;
            count <=0;
            done <=0;
        end else if (count < LENGTH) begin
            acc <= acc +a*b;
            count <= count+1;
            if (count== LENGTH-1)
                done <= 1;
        end
    end
endmodule

