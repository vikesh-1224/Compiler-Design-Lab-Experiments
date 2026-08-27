# Experiment 07 – Three Address Code Generation

## Aim

To write a program to generate Three Address Code (TAC) for arithmetic
expressions using FLEX and BISON.

## Files

- `tac.l` – FLEX lexical analyzer
- `tac.y` – BISON parser
- `output.txt` – Sample execution output

## Compilation

```bash
flex tac.l
bison -d tac.y
gcc lex.yy.c tac.tab.c -o tac -lfl