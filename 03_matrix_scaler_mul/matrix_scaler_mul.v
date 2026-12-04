module matrix_scaler_mul (
	rst,
	clk,
	a,
	b,
	sum
);
	parameter WIDTH = 32;
	parameter ROWS = 3;
	parameter COLS = 3;
	input wire rst;
	input wire clk;
	input wire [((ROWS * COLS) * WIDTH) - 1:0] a;
	input wire [WIDTH - 1:0] b;
	output reg [((ROWS * COLS) * WIDTH) - 1:0] sum;
	always @(posedge clk)
		if (rst) begin : sv2v_autoblock_1
			reg signed [31:0] i;
			for (i = 0; i < ROWS; i = i + 1)
				begin : sv2v_autoblock_2
					reg signed [31:0] j;
					for (j = 0; j < COLS; j = j + 1)
						sum[((((ROWS - 1) - i) * COLS) + ((COLS - 1) - j)) * WIDTH+:WIDTH] <= 0;
				end
		end
		else begin : sv2v_autoblock_3
			reg signed [31:0] i;
			for (i = 0; i < ROWS; i = i + 1)
				begin : sv2v_autoblock_4
					reg signed [31:0] j;
					for (j = 0; j < COLS; j = j + 1)
						sum[((((ROWS - 1) - i) * COLS) + ((COLS - 1) - j)) * WIDTH+:WIDTH] <= a[((((ROWS - 1) - i) * COLS) + ((COLS - 1) - j)) * WIDTH+:WIDTH] * b;
				end
		end
endmodule
