# Automat: trójki bitów 3, 1, 0 (Verilog)

Automat analizuje niezazębiające się trójki bitów z wejścia `x` (od MSB).
Po trójce równej 3, 1 lub 0 wyjście `y = 1` przez trzy takty zegara.

```bash
make          # symulacja (Icarus Verilog), wynik w build/automat.vcd
make wave     # przebiegi w GTKWave
make clean
```

- `src/automat.v` – automat
- `tb/automat_tb.v` – testbench
- `sprawozdanie/ZAD3_Minior.tex` – sprawozdanie
