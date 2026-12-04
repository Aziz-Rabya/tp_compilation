%{
#include <stdio.h>
%}

%option noyywrap

%%

[0-9]+          { printf("NOMBRE : %s\n", yytext); }
[a-zA-Z_]+      { printf("IDENTIFIANT : %s\n", yytext); }
[ \t\n]+        ;
.               { printf("CARACTERE INCONNU : %s\n", yytext); }

%%

int main(int argc, char *argv[])
{
    if (argc > 1)
    {
        yyin = fopen(argv[1], "r");

        if (!yyin)
        {
            fprintf(stderr, "Impossible d'ouvrir %s\n", argv[1]);
            return 1;
        }
    }

    yylex();

    if (argc > 1)
        fclose(yyin);

    return 0;
}