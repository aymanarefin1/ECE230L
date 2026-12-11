// D flip-flop with asynchronous, active-high reset
module dff(
    input d,
    input clk,
    input rst,
    output reg q
);
    initial q = 0;

    always @(posedge clk, posedge rst) begin
        if (rst)
            q <= 0;     // reset immediately, without waiting for the clock
        else
            q <= d;     // otherwise copy D to Q on the rising edge
    end
endmodule
