//Timer: Mod-60 downcounter with synchronous load
module timer(
    input clk,
    input rst,
    input en,               //Enables or Disables clock
    input load,             //If load=1, load the counter with "load_value"
    input [5:0] load_value, //Value to load into counter register. Counter will then start counting from this value
    output [5:0] state     //6-bits to represent the highest number 59
);
wire zero;
wire cen;

assign zero = ~state[5] & ~state[4] & ~state[3] & ~state[2] & ~state[1] & ~state[0]; // 1 when count is 0

assign cen = en & ~zero; // stops count at 0 so it doesnt warp to 63

downcounter counter(
.clk(clk),
.rst(rst),
.en(cen),
.load(load),
.load_value(load_value),
.s(state)
);


endmodule