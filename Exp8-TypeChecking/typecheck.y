%{
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

struct symbol
{
    char name[30];
    char type[10];
} symtab[100];

int count = 0;

void insert(char *name, char *type)
{
    strcpy(symtab[count].name, name);
    strcpy(symtab[count].type, type);
    count++;
}

char *gettype(char *name)
{
    int i;

    for (i = 0; i < count; i++)
    {
        if (strcmp(symtab[i].name, name) == 0)
            return symtab[i].type;
    }

    return "unknown";
}

void check_assignment(char *lhs, char *rhs)
{
    if (strcmp(gettype(lhs), rhs) != 0)
        printf("Type mismatch in assignment to %s\n", lhs);
    else
        printf("No type mismatch in assignment to %s\n", lhs);
}
%}

%union
{
    char *str;
}

%token INT FLOAT CHAR
%token <str> ID INTNUM FLOATNUM

%%

program:
      program statement
    | statement
    ;

statement:
      INT ID ';'
      {
          insert($2, "int");
      }

    | FLOAT ID ';'
      {
          insert($2, "float");
      }

    | CHAR ID ';'
      {
          insert($2, "char");
      }

    | ID '=' ID '+' ID ';'
      {
          char *t1 = gettype($3);
          char *t2 = gettype($5);

          if (strcmp(t1, t2) != 0)
              printf("Type mismatch in expression\n");
          else
              check_assignment($1, t1);
      }
    ;

%%

int main()
{
    printf("Enter declarations and expressions:\n");
    yyparse();
    return 0;
}

int yyerror(char *s)
{
    printf("Invalid input\n");
    return 0;
}