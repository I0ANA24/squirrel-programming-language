%{ //cod c++
#include <cstdio>
#include <cstring>
#include <cstdlib>
#include "squirrel.tab.hpp" //acesta e un fisier generat de Bison, care contine lista de tokens
%}

%option noyywrap nounput noinput yylineno
/*
  yylineno: flex numara liniile ca sa putem scrie la ce linie avem eroare
  noyywrap, nounput, noinput: opresc functii pe care nu le folosim si avertismentele lor
*/

%%

"record"     { return RECORD; }
"function"   { return FUNCTION; }
"run"        { return RUN; }
"table"      { return TABLE; }
"if"         { return IF; }
"else"       { return ELSE; }
"foreach"    { return FOREACH; }
"in"         { return IN; }
"return"     { return RETURN; }
"insert"     { return INSERT; }
"into"       { return INTO; }
"update"     { return UPDATE; }
"set"        { return SET; }
"delete"     { return DELETE; }
"from"       { return FROM; }
"select"     { return SELECT; }
"where"      { return WHERE; }
"Print"      { return PRINT; }
"Show"       { return SHOW; }
"void"       { return VOID; }

"int"|"float"|"string"|"bool"   { yylval.str = strdup(yytext); return TYPE; }

"&&"         { return AND; }
"||"         { return OR; }
"=="         { return EQ; }
"!="         { return NEQ; }
"<="         { return LE; }
">="         { return GE; }

"true"|"false"   { yylval.ival = (yytext[0] == 't'); return BOOL_LIT; }

[a-zA-Z_][a-zA-Z0-9_]*   { yylval.str = strdup(yytext); return ID; }

[0-9]+"."[0-9]+   { yylval.fval = atof(yytext); return FLOAT_LIT; }
[0-9]+            { yylval.ival = atoi(yytext); return INT_LIT; }

\"[^"\n]*\"   { yylval.str = strndup(yytext + 1, yyleng - 2); return STRING_LIT; }
\"[^"\n]*     { fprintf(stderr, "error: unclosed string at line %d\n", yylineno); exit(1); }

[ \t\r\n]+   ; // ignoram unul sau mai multe spatii, taburi, carriage return (newline pe windows), newline
[-+*/%<>=!(){};,.]   { return yytext[0]; }
.            { fprintf(stderr, "error: unexpected character '%s' at line %d\n", yytext, yylineno); exit(1); }

%%