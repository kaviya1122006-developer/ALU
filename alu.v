`timescale 1ns/1ps

module ALU(a,b,sel,results,carry,zero);

input [7:0] a;
input [7:0] b;
input [2:0] sel;

output reg [7:0] carry;
output reg [7:0] results;
output reg zero;

always @(*)
begin

    results = 8'b00000000;
    carry = 8'b00000000;
    zero = 1'b0;

    case(sel)

        3'b000: begin
            {carry, results} = a + b;
        end

        3'b001: begin
            results = a - b;
        end

        3'b010: begin
            results = a & b;
        end

        3'b011: begin
            results = a | b;
        end

        3'b100: begin
            results = ~a;
        end

        3'b101: begin
            results = a ^ b;
        end

        3'b110: begin
            results = a + 1'b1;
        end

        3'b111: begin
            results = a - 1'b1;
        end

        default: begin
            results = 8'b00000000;
            carry = 8'b00000000;
        end

    endcase

    if (results == 8'b00000000)
        zero = 1'b1;
    else
        zero = 1'b0;

end

endmodule
