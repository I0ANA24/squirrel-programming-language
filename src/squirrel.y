%{
int yylex(); //functie pentru lexer, care da parserului urmatorul token
void yyerror(const char* message); //pentru afisarea erorilor
%}

%token RUN //declara tokenul RUN => Bison genereaza squirrel.tab.hpp, care este inclus in lexer (.l)

%start program //de aici incepe parsarea

%%

program : RUN '{' '}' // acoladele vin din regula cu . {return yytext[0]}
        ;

%%