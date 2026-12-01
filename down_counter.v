module sync_down_counter (
    input clk,
    input reset,
    output reg [3:0] Q
);

    always @(posedge clk or posedge reset)
    begin
        if (reset)
            Q <= 4'b1111;   // Start from 15
        else
            Q <= Q - 1'b1;
    end

endmodule