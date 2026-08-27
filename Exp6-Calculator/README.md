# Experiment 06 – Calculator using FLEX and BISON

## Aim

To implement a calculator using FLEX and BISON.

## Files

- `cal.l` – FLEX lexical analyzer
- `cal.y` – BISON parser
- `output.txt` – Sample execution output

## Compilation

```bash
flex cal.l
bison -d cal.y
gcc lex.yy.c cal.tab.c -o cal -lfl