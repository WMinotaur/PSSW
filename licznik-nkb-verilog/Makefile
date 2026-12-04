# make       - symulacja (build/licznik.vcd)
# make wave  - przebiegi w GTKWave
# make clean - usuwa build/

all: build/licznik.vcd

build/licznik.vcd: src/licznik.v tb/licznik_tb.v
	mkdir -p build
	iverilog -g2005 -Wall -o build/sim src/licznik.v tb/licznik_tb.v
	cd build && vvp sim

wave: build/licznik.vcd
	gtkwave build/licznik.vcd gtkwave/licznik.gtkw &

clean:
	rm -rf build

.PHONY: all wave clean
