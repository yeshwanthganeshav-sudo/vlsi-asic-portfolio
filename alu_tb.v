`timescale 1ns/1ps

module alu_8bit_tb;

reg [7:0] A;
reg [7:0] B;
reg [2:0] sel;

wire [7:0] Y;
wire carry;

alu_8bit dut(
    .A(A),
    .B(B),
    .sel(sel),
    .Y(Y),
    .carry(carry)
);

initial
begin

    A = 8'd10;
    B = 8'd5;
    sel = 3'b000;

    #10;

    A = 8'd20;
    B = 8'd4;
    sel = 3'b001;

    #10;

    A = 8'b10101010;
    B = 8'b11001100;
    sel = 3'b010;

    #10;

    sel = 3'b011;

    #10;

    sel = 3'b100;

    #10;

    A = 8'b10101010;
    sel = 3'b101;

    #10;

    A = 8'b00001111;
    sel = 3'b110;

    #10;

    sel = 3'b111;

    #10;

    $finish;

end

initial
begin

    $monitor("TIME=%0t A=%b B=%b SEL=%b Y=%b CARRY=%b",
              $time,
              A,
              B,
              sel,
              Y,
              carry);

end

endmodule