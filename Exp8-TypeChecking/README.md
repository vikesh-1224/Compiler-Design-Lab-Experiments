# Experiment 08 – Type Checking

## Aim

To write a program to perform type checking of declarations and
expressions using FLEX and BISON.

## Files

- `typecheck.l` – FLEX lexical analyzer
- `typecheck.y` – BISON parser
- `output.txt` – Program execution output

## Compilation

```bash
flex typecheck.l
bison -d typecheck.y
gcc lex.yy.c typecheck.tab.c -o typecheck -lfl