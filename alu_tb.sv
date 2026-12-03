`timescale 1ns/1ps
module tb;
reg [7:0]a;
reg [7:0]b;
reg [2:0]sel;
wire [7:0]carry;
wire[7:0] results;
wire zero;
ALU dut(.a(a),
.b(b),
.sel(sel),
.results(results),
.carry(carry),
.zero(zero));

initial begin
a=8'd10;
b=8'd5;
#10;
sel=3'b000;//addition
#10;
sel=3'b001;//subraction
#10;
sel=3'b010;//and
#10;
sel=3'b011;//or
#10;
sel=3'b100;//not
#10;
sel=3'b101;//xor
#10;
sel=3'b110;//increment
#10;
sel=3'b111;//decrement
#10;
$finish;
end
endmodule
