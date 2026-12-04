// przyp_p3b - przyk³ad3, przypisanie blokuj¹ce

`timescale 1ns/10ps

// definicja uk³adu z przypisaniem blokuj¹cym
module block (x1, x2, x3, clock, f, g);
	input x1, x2, x3, clock;
	output f, g;
	reg f, g;
	
	always @(posedge clock)
	begin
		f = x1 & x2;
		g = f | x3;
	end

endmodule

// urealnienie uk³adu
module  block_test;
	
	reg [0:2] X;
	reg clock;
	wire f, g;
	
	block przyp_b(X[0],X[1],X[2], clock, f, g);

// definicja sygna³ów wymuszaj¹cych
integer i;

always
	#10 clock=~clock;

initial
	begin
		$dumpfile("przyp_p3b.vcd");
	  	$dumpvars(0,X,clock,f,g);
		$monitor($time,": X=%b Clk=%b | f=%b g=%d",X,clock,f,g);

	clock=1'b0;
	for (i=0;i<8;i=i+1)
		#20 X=i[2:0];
	#20 $finish;
	end
endmodule


