// Simplified IEEE-754 single-precision floating-point multiplier.
//
// This is the "before" side of the FPU removal demo: it multiplies two
// 32-bit floats using explicit IEEE-754 logic, so synthesis must build real
// floating-point hardware for it.
//
// Deliberately simplified: truncation instead of round-to-nearest-even, no
// denormal support, no inf/NaN handling. A complete IEEE-754 unit would be
// larger still, so the cost measured here is a lower bound.

module float_mul (
    input  logic        clk,
    input  logic        rst,
    input  logic [31:0] a,
    input  logic [31:0] b,
    output logic [31:0] result
);

    // ---- unpack: sign | exponent(8, bias 127) | fraction(23) ----
    logic        sign_a, sign_b;
    logic [7:0]  exp_a,  exp_b;
    logic [23:0] mant_a, mant_b;   // implicit leading 1 restored

    assign sign_a = a[31];
    assign sign_b = b[31];
    assign exp_a  = a[30:23];
    assign exp_b  = b[30:23];
    assign mant_a = {1'b1, a[22:0]};
    assign mant_b = {1'b1, b[22:0]};

    // ---- multiply the mantissas: 24 x 24 -> 48 bits ----
    // The low bits of mant_prod are intentionally discarded: that is the
    // truncation this simplified unit does instead of proper rounding.
    /* verilator lint_off UNUSEDSIGNAL */
    logic [47:0] mant_prod;
    /* verilator lint_on UNUSEDSIGNAL */
    assign mant_prod = mant_a * mant_b;

    // ---- exponents add, but one bias must be removed ----
    logic [9:0] exp_sum;
    assign exp_sum = {2'b00, exp_a} + {2'b00, exp_b} - 10'd127;

    // ---- normalise: the product lies in [1,4), so shift once if >= 2 ----
    // exp_norm is 10 bits so the sum cannot overflow before the bias is
    // removed; only the low 8 bits end up in the packed result.
    logic [22:0] mant_norm;
    /* verilator lint_off UNUSEDSIGNAL */
    logic [9:0]  exp_norm;
    /* verilator lint_on UNUSEDSIGNAL */

    always_comb begin
        if (mant_prod[47]) begin
            mant_norm = mant_prod[46:24];
            exp_norm  = exp_sum + 10'd1;
        end else begin
            mant_norm = mant_prod[45:23];
            exp_norm  = exp_sum;
        end
    end

    // ---- zero handling (exponent 0 means zero here, no denormals) ----
    logic is_zero;
    assign is_zero = (exp_a == 8'd0) || (exp_b == 8'd0);

    // ---- pack and register ----
    always_ff @(posedge clk) begin
        if (rst)
            result <= 32'd0;
        else if (is_zero)
            result <= 32'd0;
        else
            result <= {sign_a ^ sign_b, exp_norm[7:0], mant_norm};
    end

endmodule
