module ripple_counter (
    input clk,
    input reset,
    output reg [3:0] Q
);

    // First flip-flop
    always @(posedge clk or posedge reset)
    begin
        if (reset)
            Q[0] <= 1'b0;
        else
            Q[0] <= ~Q[0];
    end

    // Second flip-flop
    always @(posedge Q[0] or posedge reset)
    begin
        if (reset)
            Q[1] <= 1'b0;
        else
            Q[1] <= ~Q[1];
    end

    // Third flip-flop
    always @(posedge Q[1] or posedge reset)
    begin
        if (reset)
            Q[2] <= 1'b0;
        else
            Q[2] <= ~Q[2];
    end

    // Fourth flip-flop
    always @(posedge Q[2] or posedge reset)
    begin
        if (reset)
            Q[3] <= 1'b0;
        else
            Q[3] <= ~Q[3];
    end

endmodule