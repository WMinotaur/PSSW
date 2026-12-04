# make       - symulacja (build/automat.vcd)
# make wave  - przebiegi w GTKWave
# make clean - usuwa build/

all: build/automat.vcd

build/automat.vcd: src/automat.v tb/automat_tb.v
	mkdir -p build
	iverilog -g2005 -Wall -o build/sim src/automat.v tb/automat_tb.v
	cd build && vvp sim

wave: build/automat.vcd
	gtkwave build/automat.vcd gtkwave/automat.gtkw &

clean:
	rm -rf build

.PHONY: all wave clean
