# Experiment 09 – Code Optimization

## Aim

To write a program to perform code optimization techniques such as
constant folding, constant propagation and algebraic simplification
using FLEX and BISON.

## Files

- `optimize.l` – FLEX lexical analyzer
- `optimize.y` – BISON parser
- `output.txt` – Program execution output

## Compilation

```bash
flex optimize.l
bison -d optimize.y
gcc lex.yy.c optimize.tab.c -o optimize -lfl