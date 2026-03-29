`timescale 1ns / 1ps

module tb_comparator1bit;

reg A;
reg B;

wire A_greater_B;
wire A_equal_B;
wire A_less_B;

integer i;

comparator1bit uut(
    .A(A),
    .B(B),
    .A_greater_B(A_greater_B),
    .A_equal_B(A_equal_B),
    .A_less_B(A_less_B)
);

initial begin

$display("A B | A>B A=B A<B");

$monitor("%b %b | %b %b %b",
A,B,A_greater_B,A_equal_B,A_less_B);

for(i=0;i<4;i=i+1)
begin
    {A,B} = i;
    #10;
end

end

endmodule