# Experiment 03 – Arithmetic Expression Recognition

## Aim

To write a program to recognize a valid arithmetic expression that uses
the operators +, -, * and / using FLEX and BISON.

## Files

- `art_expr.l` – FLEX lexical analyzer
- `art_expr.y` – BISON parser
- `output.txt` – Sample execution output

## Compilation

```bash
flex art_expr.l
bison -d art_expr.y
gcc lex.yy.c art_expr.tab.c -o art_expr -lfl