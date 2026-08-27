%{
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

%}

%union
{
    char *str;
}

%token <str> ID NUM

%%

program:
      program statement
    | statement
    ;

statement:
      ID '=' ID '+' ID ';'
      {
          printf("MOV AX, %s\n", $3);
          printf("ADD AX, %s\n", $5);
          printf("MOV %s, AX\n", $1);
      }

    | ID '=' ID '-' ID ';'
      {
          printf("MOV AX, %s\n", $3);
          printf("SUB AX, %s\n", $5);
          printf("MOV %s, AX\n", $1);
      }

    | ID '=' ID '*' ID ';'
      {
          printf("MOV AX, %s\n", $3);
          printf("MUL %s\n", $5);
          printf("MOV %s, AX\n", $1);
      }

    | ID '=' ID '/' ID ';'
      {
          printf("MOV AX, %s\n", $3);
          printf("MOV DX, 0\n");
          printf("MOV BX, %s\n", $5);
          printf("DIV BX\n");
          printf("MOV %s, AX\n", $1);
      }

    | ID '=' ID ';'
      {
          printf("MOV AX, %s\n", $3);
          printf("MOV %s, AX\n", $1);
      }
    ;

%%

int main()
{
    printf("Enter TAC statements (end with Ctrl+D):\n");
    yyparse();
    return 0;
}

int yyerror(char *s)
{
    printf("Invalid TAC statement\n");
    return 0;
}