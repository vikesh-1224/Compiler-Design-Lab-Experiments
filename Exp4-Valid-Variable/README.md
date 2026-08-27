# Experiment 04 – Valid Variable Recognition

## Aim

To write a program to recognize a valid variable which starts with a
letter followed by any number of letters or digits using FLEX and BISON.

## Files

- `valvar.l` – FLEX lexical analyzer
- `valvar.y` – BISON parser
- `output.txt` – Sample execution output

## Compilation

```bash
flex valvar.l
bison -d valvar.y
gcc lex.yy.c valvar.tab.c -o valvar -lfl