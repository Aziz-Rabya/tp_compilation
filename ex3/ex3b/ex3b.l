%{
#include <stdio.h>
int nb_lignes = 0;
%}

%option noyywrap

%%

^[ \t]*\n { ECHO; }
^.*\n? { nb_lignes++; printf("%d : %s", nb_lignes, yytext); }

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