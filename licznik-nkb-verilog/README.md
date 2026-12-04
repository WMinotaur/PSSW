# Licznik NKB 0–30 / 31 (Verilog)

Układ synchroniczny: przy `x = 0` na wyjściu kolejno 0…30 (NKB), przy `x = 1`
wartość 31; powrót `x = 0` zaczyna sekwencję od 0.

```bash
make          # symulacja (Icarus Verilog), wynik w build/licznik.vcd
make wave     # przebiegi w GTKWave
make clean
```

- `src/licznik.v` – licznik
- `tb/licznik_tb.v` – testbench
- `sprawozdanie/ZAD2_Minior.tex` – sprawozdanie
