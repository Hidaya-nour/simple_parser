%{
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

extern int yylineno;
void yyerror(const char *s);
int yylex(void);
extern FILE *yyin;
%}

%define parse.error verbose

/* Semantic value type */
%union {
    int num;
    char* str;
};

/* Tokens */
%token INT PRINT
%token <str> IDENTIFIER
%token <num> NUMBER

%token PLUS MINUS MUL DIV ASSIGN
%token SEMICOLON LPAREN RPAREN

/* Operator precedence */
%left PLUS MINUS
%left MUL DIV

%%

program:
        statements
        ;

statements:
        statement
        | statements statement
        ;

statement:
        declaration
        | assignment
        | print_stmt
        ;

declaration:
        INT IDENTIFIER SEMICOLON
        {
            printf("✔ Declaration statement found\n");
            /* free($2); removed for safety during debug */
        }
        ;

assignment:
        IDENTIFIER ASSIGN expression SEMICOLON
        {
            printf("✔ Assignment statement found\n");
            /* free($1); removed for safety during debug */
        }
        ;

print_stmt:
        PRINT LPAREN IDENTIFIER RPAREN SEMICOLON
        {
            printf("✔ Print statement found\n");
            /* free($3); removed for safety during debug */
        }
        ;

expression:
        expression PLUS term
        | expression MINUS term
        | term
        ;

term:
        term MUL factor
        | term DIV factor
        | factor
        ;

factor:
        NUMBER
        | IDENTIFIER { /* free($1); removed for safety */ }
        ;

%%

void yyerror(const char *s) {
    fprintf(stderr, "❌ Syntax Error at line %d: %s\n", yylineno, s);
}

int main(int argc, char **argv) {
    printf("🔍 Parsing started...\n");

    if (argc > 1) {
        FILE *file = fopen(argv[1], "r");
        if (!file) {
            fprintf(stderr, "Error: Could not open file %s\n", argv[1]);
            return 1;
        }
        yyin = file;
    }

    /* yyparse returns 0 on success */
    if (yyparse() == 0) {
        printf("✅ Parsing completed with no errors.\n");
    } else {
        printf("❌ Parsing failed.\n");
    }

    return 0;
}
