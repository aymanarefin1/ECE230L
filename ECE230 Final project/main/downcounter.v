module downcounter(
input clk,
input rst,
input en,
input load,
input [5:0] load_value,
output [5:0] s
);
wire [5:0] dec;

wire [5:0] d;

wire [6:0] t;

assign t[0] = en;

genvar i;
generate
for (i = 0; i < 6; i = i + 1) begin : count

assign dec[i] = s[i] ^ t[i]; //flips this bit if all lower bits are 0

assign t[i+1] = ~s[i] & t[i]; //Ignore flip up only if this bit was 0

assign d[i] = load ? load_value[i] : dec[i]; //load has priority over counting.

dff ff (
.d(d[i]),
.clk(clk),
.rst(rst),
.q(s[i])
);

end
endgenerate
endmodule
