%{
#include <stdio.h>
int nb_mots = 0;
int nb_lignes = 0;
int nb_caracteres = 0;
%}

%option noyywrap

%%
"\n" { nb_lignes++; nb_caracteres++;}
[^ \t\r\n]+ { nb_mots++; nb_caracteres += yyleng;}
. { nb_caracteres++ ;}
%%

int main(int argc, char *argv[]) {
    if (argc > 1) {
        yyin = fopen(argv[1], "rb");
        if(!yyin) {
            perror(argv[1]);
            return 1;
        }
    }
    yylex();

    printf("Mots %d\n", nb_mots);
    printf("Lignes %d\n", nb_lignes);
    printf("Caracteres %d\n", nb_caracteres);
    return 0;
} 