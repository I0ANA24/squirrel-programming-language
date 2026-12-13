%{
int yylex(); //functie pentru lexer, care da parserului urmatorul token
void yyerror(const char* message); //pentru afisarea erorilor
%}

%define parse.error detailed

%union {
    char* str;
    int ival;
    float fval;
}

%token RECORD FUNCTION RUN TABLE IF ELSE FOREACH IN RETURN
%token INSERT INTO UPDATE SET DELETE FROM SELECT WHERE
%token PRINT SHOW VOID
%token AND OR EQ NEQ LE GE
%token<str> TYPE ID STRING_LIT
%token<ival> INT_LIT BOOL_LIT
%token<fval> FLOAT_LIT

%start program //de aici incepe parsarea

%%

program : RUN '{' '}' // acoladele vin din regula cu . {return yytext[0]}
        ;

%%