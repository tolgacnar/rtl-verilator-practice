module matrix_scaler_mul #(
    parameter WIDTH = 32,
    parameter ROWS = 3,
    parameter COLS = 3

)(
    input logic rst,
    input logic clk,
    input logic [WIDTH-1:0] a[ROWS][COLS],
    input logic [WIDTH-1:0]b,
    output logic [WIDTH-1:0] sum[ROWS][COLS]
);
    always_ff @(posedge clk) begin
        if(rst)
            for(int i = 0; i < ROWS; i++)
                for(int j = 0; j < COLS; j++)
                     sum[i][j] <= 0;
        else
            for(int i = 0; i < ROWS; i++)
                for(int j = 0; j < COLS; j++)
                     sum[i][j] <= a[i][j] * b;
    end

endmodule




