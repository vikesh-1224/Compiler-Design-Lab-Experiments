# Experiment 01 – Lexical Analyzer with Symbol Table

## Aim

To develop a lexical analyzer using FLEX to recognize identifiers,
constants, comments, and operators in a C program and to create a
symbol table while recognizing identifiers.

## Files

- `symtab.l` – FLEX lexical analyzer
- `input.c` – Sample C source code
- `output.txt` – Sample execution output

## Compilation

```bash
flex symtab.l
gcc lex.yy.c -o symtab -lfl