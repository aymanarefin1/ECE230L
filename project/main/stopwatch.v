//StopWatch: Modulo-60 Counter
module stopwatch(
    input clk,
    input rst,
    input en,
    output [5:0] state     //6-bits to represent the highest number 59
);

wire at_60;
wire counter_rst;

assign at_60 = state[5] & state[4] & state[3] & state[2]; // 1 when count reaches 60

assign counter_rst = rst | at_60; // reset on button OR when reaching 60

upcounter counter(
.clk(clk),
.rst(counter_rst),
.en(en),
.s(state)
);
   
endmodule




