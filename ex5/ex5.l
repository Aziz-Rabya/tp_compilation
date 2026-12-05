%{
#include <stdio.h>
%}

%option noyywrap

%%
^[ \t]+ {}
[ \t]+/\n {}
[ \t]+ { putchar(' '); }
\n([ \t\r]*\n)* { putchar('\n'); }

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