%{
#include <stdio.h>
%}

%option noyywrap

ID [_a-zA-Z]([a-zA-Z]|[0-9]|_)*
%%

"float" { printf("double"); }
{ID} { ECHO; }
\"[^\"\n]*\"    { ECHO; }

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