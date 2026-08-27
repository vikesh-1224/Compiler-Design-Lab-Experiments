%{
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

int temp_count = 0;

char* newtemp()
{
    char *temp = malloc(20);
    sprintf(temp, "t%d", ++temp_count);
    return temp;
}
%}

%union {
    char *str;
}

%token <str> ID

%left '+' '-'
%left '*' '/'

%type <str> expr

%%

input:
      expr '\n'
      {
          printf("%s\n", $1);
      }
    ;

expr:
      ID
      {
          $$ = $1;
      }

    | expr '+' expr
      {
          char *t = newtemp();
          printf("%s = %s + %s\n", t, $1, $3);
          $$ = t;
      }

    | expr '-' expr
      {
          char *t = newtemp();
          printf("%s = %s - %s\n", t, $1, $3);
          $$ = t;
      }

    | expr '*' expr
      {
          char *t = newtemp();
          printf("%s = %s * %s\n", t, $1, $3);
          $$ = t;
      }

    | expr '/' expr
      {
          char *t = newtemp();
          printf("%s = %s / %s\n", t, $1, $3);
          $$ = t;
      }

    | '(' expr ')'
      {
          $$ = $2;
      }
    ;

%%

int main()
{
    printf("Enter an expression:\n");
    yyparse();
    return 0;
}

int yyerror(char *s)
{
    printf("Invalid expression\n");
    return 0;
}