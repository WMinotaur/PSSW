// przyp_p2nb - przyk³ad 2, przypisanie nieblokuj¹ce

`timescale 1ns/10ps

// definicja uk³adu z przypisaniem blokuj¹cym
module nblock(input data, clk,
	    output reg rega, regb);

always@(posedge clk)
	begin
	    rega<=data;
	    regb<=rega;
	end
endmodule

// urealnienie uk³adu
module  block_test;
	reg wej;
	reg clock;
	wire a, b;
	
	nblock przyp_b(wej, clock, a, b);

// definicja sygna³ów wymuszaj¹cych
always
	#10 clock=~clock;

initial
	begin
		$dumpfile("przyp_p2nb.vcd");
	  	$dumpvars(0,wej,clock,a,b);
		$monitor($time,": wej=%b Clk=%b | rega=%b regb=%d",wej,clock,a,b);

	clock=1'b0;wej=1'b0;
	#15 wej=1'b1;
	#30 wej=1'b0;
	#20 wej=1'b1;
	#20 $finish;
	end
endmodule


