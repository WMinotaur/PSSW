// przyp_bnb_3 - przypisania: blokuj¹ce i nieblokuj¹ce z opóŸnieniami zwyk³ymi (przed wykonaniem przypisania)

`timescale 1ns/10ps

module test;
reg [3:0] wp,Ab,Bb,An,Bn;

initial
	begin
	    $display(" przypisanie:     blokujace                 nieblokjace");
	    $monitor($time," wp=%d   Ab=%d  Bb=%d | An=%d  Bn=%d",wp,Ab,Bb,An,Bn);
		#10 wp=3;Ab=3;An=3;
		begin
			 #1 Ab = 2;
			 #1 Bb = Ab+1;
		end
		begin
			 #1 An <= 2;
			 #1 Bn <= An+1;
		end
		#10 $finish;
	end
endmodule


