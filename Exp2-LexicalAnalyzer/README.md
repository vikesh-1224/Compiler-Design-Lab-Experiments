# Experiment 02 – Lexical Analyzer using LEX

## Aim

To create a lexical analyzer that reads a C source code file and
identifies individual tokens such as identifiers, keywords, constants,
operators, preprocessor directives, header files and delimiters using
FLEX.

## Files

- `lexer.l` – FLEX lexical analyzer
- `iplex.c` – Sample C source program
- `output.txt` – Sample execution output

## Compilation

```bash
flex lexer.l
gcc lex.yy.c -o lexer -lfl