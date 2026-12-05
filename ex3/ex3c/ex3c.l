%{
#include <stdio.h>
#include <ctype.h>
%}

%option noyywrap

ID      [a-zA-Z_][a-zA-Z0-9_]*

%%

auto|break|case|char|const|continue|default|do|double|else|enum|extern   { ECHO; }
float|for|goto|if|int|long|register|return|short|signed|sizeof|static    { ECHO; }
struct|switch|typedef|union|unsigned|void|volatile|while|printf|main                { ECHO; }

^[ \t]*"#".*                      { ECHO; }
\"([^\"\\\n]|\\.)*\"              { ECHO; }
'([^'\\\n]|\\.)+'                 { ECHO; }
"//".*                            { ECHO; }
"/*"([^*]|\*+[^*/])*\*+"/"        { ECHO; }

{ID}    {
            for (int i = 0; i < yyleng; i++)
                putchar(toupper((unsigned char)yytext[i]));
        }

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