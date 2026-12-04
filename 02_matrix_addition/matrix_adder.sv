module matrix_adder #(
    parameter WIDTH = 32,
    parameter ROWS  =4,
    parameter COLS  =4
)(
    input logic clk,
    input logic rst,
    input logic [WIDTH-1:0] a [ROWS][COLS],
    input logic [WIDTH-1:0] b [ROWS][COLS],
    output logic [WIDTH-1:0] sum [ROWS][COLS]
);
    always_ff @(posedge clk) begin 
        if(rst) begin 
            for(int i=0; i<ROWS; i++)
            	for(int j=0 ;j<COLS; j++)
            	 sum[i][j]<= '0;
               
            end else begin
                for(int i=0; i<ROWS; i++)
        	    for(int j=0; j<COLS;j++)
        		sum[i][j] <= a[i][j] + b[i][j];
        end		
    end
endmodule


