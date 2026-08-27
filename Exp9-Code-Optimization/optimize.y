%{
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

int isNumber(char *s)
{
    int i;

    for (i = 0; s[i] != '\0'; i++)
    {
        if (s[i] < '0' || s[i] > '9')
            return 0;
    }

    return 1;
}

%}

%union
{
    char *str;
}

%token <str> ID NUM

%%

input:
      input line
    | line
    ;

line:
      ID '=' expr '\n'
      {
          printf("%s = %s\n", $1, $3);
      }
    ;

expr:
      NUM
      {
          $$ = $1;
      }

    | ID
      {
          $$ = $1;
      }

    | NUM '+' NUM
      {
          int result = atoi($1) + atoi($3);
          char *temp = malloc(20);
          sprintf(temp, "%d", result);
          $$ = temp;
      }

    | NUM '*' NUM
      {
          int result = atoi($1) * atoi($3);
          char *temp = malloc(20);
          sprintf(temp, "%d", result);
          $$ = temp;
      }

    | ID '+' NUM
      {
          if (strcmp($3, "0") == 0)
              $$ = $1;
          else
              $$ = $1;
      }

    | ID '*' NUM
      {
          if (strcmp($3, "1") == 0)
              $$ = $1;
          else
              $$ = $1;
      }
    ;

%%

int main()
{
    printf("Enter the expression:\n");
    yyparse();
    return 0;
}

int yyerror(char *s)
{
    printf("Invalid expression\n");
    return 0;
}