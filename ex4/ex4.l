%{
#include <stdio.h>

void afficher(const char *texte, int fin) {
    int debut = fin;
    for (int i = 0; texte[i] != '\0'; i++) {
        if (texte[i] == '\n')
            debut--;
    }
    printf("Ligne %d: %s\n", debut, texte);
}

%}

%option noyywrap
%option yylineno

%%

"//".*                            { afficher(yytext, yylineno); }
"/*"([^*]|\*+[^*/])*\*+"/"        { afficher(yytext, yylineno); }
"{"[^}]*"}" { afficher(yytext, yylineno); }
.     { }
\n    { }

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