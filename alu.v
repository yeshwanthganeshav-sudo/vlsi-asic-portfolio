module alu_8bit(
    input [7:0] A,
    input [7:0] B,
    input [2:0] sel,
    output reg [7:0] Y,
    output reg carry
);

always @(*)
begin

    carry = 0;

    case(sel)

        3'b000:
        begin
            {carry, Y} = A + B;
        end

        3'b001:
        begin
            {carry, Y} = A - B;
        end

        3'b010:
        begin
            Y = A & B;
        end

        3'b011:
        begin
            Y = A | B;
        end

        3'b100:
        begin
            Y = A ^ B;
        end

        3'b101:
        begin
            Y = ~A;
        end

        3'b110:
        begin
            Y = A << 1;
        end

        3'b111:
        begin
            Y = A >> 1;
        end

    endcase

end

endmodule