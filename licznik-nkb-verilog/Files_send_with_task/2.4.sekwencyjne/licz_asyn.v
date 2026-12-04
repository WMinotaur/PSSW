// przerzutnik D z bramek i licznik asynchroniczny

`timescale 1ns/10ps

// definicja przerzutnika D - opis strukturalny
module d_edge_ff_gates(q, qBar, preset, clear, clock, d);
inout q, qBar;
input clock, d, preset, clear;

nand #1 n1 (o1, preset, o4, o2),
        n2 (o2, clear, clock, o1),
	n3 (o3, clock, o2, o4),
	n4 (o4, d, o3, clear),
	n5 (q, preset, o2, qn),
	n6 (qn, q, o3, clear);

endmodule

// definicja asynchronicznego licznika 4-bitowego
module counter(q, clock, preset, clear);
	output [3:0] q;
	input clock, preset, clear;

d_edge_ff_gates dffl(q[0], qBar0, preset, clear, clock, qBar0),
		dff2(q[1], qBar1, preset, clear, qBar0, qBar1),
		dff3(q[2], qBar2, preset, clear, qBar1, qBar2),
		dff4(q[3], qBar3, preset, clear, qBar2, qBar3);

endmodule

// jednostka testowa
module test_counter;
reg preset, clear, clock, data;
wire [3:0] q;
counter ci(q, clock, preset, clear);
//counter_behav ci(q, clock, preset, clear);
initial
	begin
		clock = 0;
		forever #50 clock = ~clock;
	end
initial
	begin
		$monitor($time,": preset=%d clear=%d clock=%d q[0]=%d q[1]=%d q[2]=%d q[3]=%d", preset,clear,clock,q[0],q[1],q[2],q[3]);
		$dumpfile("licz_asyn.vcd");
		$dumpvars;

		preset = 0;
		clear = 1;
		#200
		preset = 1;
		clear = 0;
		#200
		preset = 1;
		clear = 1;
		#200 ;
		#200
		data = 0;
		#1600
		$finish;
	end

endmodule
