# Experiment 05 – C Control Structure Syntax Recognition

## Aim

To write a program to recognize a valid control structure syntax of
C language such as for loop, while loop, if-else, if-else-if,
switch-case, etc. using FLEX and BISON.

## Files

- `control.l` – FLEX lexical analyzer
- `control.y` – BISON parser
- `output.txt` – Sample execution output

## Compilation

```bash
flex control.l
bison -d control.y
gcc lex.yy.c control.tab.c -o control -lfl