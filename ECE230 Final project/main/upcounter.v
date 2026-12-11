module upcounter(
input clk,
input rst,
input en,
output [5:0] s
);

wire [5:0] d;
wire [6:0] c;

wire [5:0] b = {5'b00000, en}; // adds 1 when running and 0 when paused.

assign c[0] = 1'b0;

genvar i;
generate
for ( i = 0; i < 6; i = i + 1) begin : count
fulladder fa(
.a(s[i]),
.b(b[i]),
.cin(c[i]),
.sum(d[i]),
.cout(c[i+1])
);

dff ff(
.d(d[i]),
.clk(clk),
.rst(rst),
.q(s[i])
);
end
endgenerate
endmodule
