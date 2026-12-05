%{
#include <stdio.h>
#include <ctype.h>
%}

%option noyywrap

%%
[a-z_]+ {
    for (int i = 0; i < yyleng; i++)
        putchar(toupper((unsigned char)yytext[i]));
}
[A-Z_]+ {
    for (int i = 0; i < yyleng; i++)
        putchar(tolower((unsigned char)yytext[i]));
}
[a-zA-Z_]+ { ECHO; }
%%

int main(int argc, char *argv[]) {
    if (argc > 1) {
        yyin = fopen(argv[1], "r");
        if (!yyin) {
            perror(argv[1]);
            return 1;
        }
    }
    yylex();
    return 0;
}