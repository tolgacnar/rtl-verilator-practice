module matrix_matrix_mul #(
    parameter WIDTH = 32,
    parameter COLS = 3,
    parameter ROWS = 3
)(
    input logic clk,
    input logic rst,
    input logic [ROWS-1:0][COLS-1:0][WIDTH-1:0] a,
    input logic [ROWS-1:0][COLS-1:0][WIDTH-1:0] b,
    output logic [ROWS-1:0][COLS-1:0][WIDTH-1:0] mul
);
    integer temp;
    always_ff @(posedge clk) begin
        if(rst)
            for(int i=0; i < ROWS; i++)
                for(int j = 0 ; j<COLS; j++)
                    mul[i][j] <= 0;
        else begin
            for(int i=0; i < ROWS; i++) begin
                for(int j = 0 ; j<COLS; j++) begin
                    temp = 0;
                    for(int k = 0; k < COLS; k++) begin
                        temp = temp + a[i][k] * b[k][j];
                    end
                    mul[i][j] <= temp;
                end
            end
        end
    end
endmodule
