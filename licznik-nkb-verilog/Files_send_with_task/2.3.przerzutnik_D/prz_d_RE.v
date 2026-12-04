// prz_d_RE - przerzutnik D z asynchronicznym resetem i 
// 	synchronicznym enable

`timescale 1ns/10ps

// definicja przerzutnika D
module D_RE(d, clk, reset, enable, q);
input d, clk, reset, enable;
output reg q;
always@(posedge clk, negedge reset)
	if(~reset)
		q <= 1'b0;
	else if(enable)
		q <= d; // brak else!
endmodule

// urealnienie uk³adu i testowanie
module  prz_d_test;
	
	reg we, reset, enable, zegar;
	wire wy;
	
	D_RE przerz(we,zegar,reset,enable,wy);

// definicja sygna³ów wymuszaj¹cych

always
	#10 zegar=~zegar;

initial
	begin
		$dumpfile("prz_d_RE.vcd");
	  	$dumpvars(0, we, reset, enable, zegar, wy);
		$monitor($time,": we=%b reset=%b enable=%b Clk=%b | Q=%b",
			we,reset,enable,zegar,wy);

	    zegar=1'b0; reset=1'b1; enable=1'b1; we=1'b1;
	#15 we=1'b0;
	#10 enable=1'b0;
	#20 reset=1'b0;
	#20 we=1'b1;
	#10 reset=1'b1;
	#10 enable=1'b1;
	#25 we=1'b1;
	#10 we=1'b1;
	#20 reset=1'b0;
	#10 we=1'b0;
	#10 we=1'b1;
	#10 $finish;
	end
endmodule


