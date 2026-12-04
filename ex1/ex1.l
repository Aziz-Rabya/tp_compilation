%{
#include <stdio.h>
%}

%option noyywrap
%option case-insensitive

CHIFFRE [0-9] 
LETTRE [a-zA-Z]
ID {LETTRE}({LETTRE}|{CHIFFRE}|_)*

%%
program|var|begin|end|integer|real|boolean|if|then|else|while|do { printf("MOT-CLE: %s\n", yytext); }

":="|"<="|">="|"<>"|"+"|"-"|"*"|"/"|"="|"<"|">" { printf("OPERATEUR: %s\n", yytext); }

";"|":"|","|"." { printf("SEPARATEUR: %s\n", yytext); }

{ID} { printf("IDENTIFIANT: %s\n", yytext); }
{CHIFFRE}+ { printf("NOMBRE: %s\n", yytext); }
[ \t\r\n]+ ; /* ignorer les espaces */
. { printf("ERREUR: %s\n", yytext); }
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