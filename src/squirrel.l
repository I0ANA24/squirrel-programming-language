%{ //cod c++
#include "squirrel.tab.hpp" //acesta e un fisier generat de Bison, care contine lista de tokens
%}

%option noyywrap nounput noinput yylineno
/*
  yylineno: flex numara liniile ca sa putem scrie la ce linie avem eroare
  noyywrap, nounput, noinput: opresc functii pe care nu le folosim si avertismentele lor
*/

%%

"run"        { return RUN; }
[ \t\r\n]+   ; // ignoram unul sau mai multe spatii, taburi, carriage return (newline pe windows), newline
.            { return yytext[0]; }

%%