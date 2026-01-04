%{
#include "parser.tab.h"
#include <stdio.h>
%}

%option yylineno

/* Regular definitions */
DIGIT      [0-9]
ID         [a-zA-Z_][a-zA-Z0-9_]*

%%
"int"           { printf("DEBUG: Token INT\n"); return INT; }
"print"         { printf("DEBUG: Token PRINT\n"); return PRINT; }

{ID}            { printf("DEBUG: Token IDENTIFIER (%s)\n", yytext); yylval.str = strdup(yytext); return IDENTIFIER; }
{DIGIT}+        { printf("DEBUG: Token NUMBER (%s)\n", yytext); yylval.num = atoi(yytext); return NUMBER; }

"+"             { printf("DEBUG: Token PLUS\n"); return PLUS; }
"-"             { printf("DEBUG: Token MINUS\n"); return MINUS; }
"*"             { printf("DEBUG: Token MUL\n"); return MUL; }
"/"             { printf("DEBUG: Token DIV\n"); return DIV; }
"="             { printf("DEBUG: Token ASSIGN\n"); return ASSIGN; }
";"             { printf("DEBUG: Token SEMICOLON\n"); return SEMICOLON; }
"("             { printf("DEBUG: Token LPAREN\n"); return LPAREN; }
")"             { printf("DEBUG: Token RPAREN\n"); return RPAREN; }

[ \t\r\n]+      ;       /* Ignore whitespace */

.               { printf("Invalid character: %s\n", yytext); }

%%
int yywrap() {
    return 1;
}
