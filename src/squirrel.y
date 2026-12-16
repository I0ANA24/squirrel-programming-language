%{
int yylex();
void yyerror(const char* message);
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

%left OR
%left AND
%nonassoc EQ NEQ
%nonassoc '<' '>' LE GE
%left '+' '-'
%left '*' '/' '%'
%right '!' UMINUS
%left '.'

%start program

%%

program : globals run_block
        ;

globals : %empty
        | globals global
        ;

global : var_decl
        | record_def
        | func_def
        ;

func_def : FUNCTION ID '(' ')' ret_opt block
| FUNCTION ID '(' params ')' ret_opt block
;

ret_opt : %empty
| ':' ret_type
;

ret_type : type
| VOID
;

params : param
| params ',' param
;

param : type ID
;

record_def : RECORD ID '{' field_list '}'
        ;

field_list : field
        | field_list field
        ;

field : type ID ';'
;

type : TYPE
| ID
| TABLE '<' ID '>'
;

var_decl : type ID ';'
        ;

run_block : RUN block
        ;

block : '{' '}'
| '{' decls '}'
| '{' stmts '}'
| '{' decls stmts '}'
;

decls : var_decl
| decls var_decl
;

stmts : stmt
| stmts stmt
;

stmt : PRINT '(' expr ')' ';'
| SHOW '(' expr ')' ';'
| lvalue '=' expr ';'
| ID '(' ')' ';'
| ID '(' args ')' ';'
| IF '(' expr ')' body
| IF '(' expr ')' body ELSE body
| FOREACH '(' ID IN ID ')' body
| RETURN expr ';'
| RETURN ';'
| INSERT expr INTO ID ';'
| UPDATE ID SET set_list where_opt ';'
| DELETE FROM ID where_opt ';'
| select_q ';'
| lvalue '=' select_q ';'
;

select_q : SELECT field_names FROM ID where_opt
;

field_names : ID
| field_names ',' ID
;

set_list : set_item
| set_list ',' set_item
;

set_item : ID '=' expr
;

where_opt : %empty
| WHERE expr
;

lvalue : ID
| lvalue '.' ID
;

body : '{' '}'
| '{' stmts '}'
;

expr : expr '+' expr
| expr '-' expr
| expr '*' expr
| expr '/' expr
| expr '%' expr
| expr '<' expr
| expr '>' expr
| expr LE expr
| expr GE expr
| expr EQ expr
| expr NEQ expr
| expr AND expr
| expr OR expr
| '-' expr %prec UMINUS
| '!' expr
| '(' expr ')'
| expr '.' ID
| ID '(' ')'
| ID '(' args ')'
| ID '{' args '}'
| INT_LIT
| FLOAT_LIT
| STRING_LIT
| BOOL_LIT
| ID
;

args : expr
| args ',' expr
;
%%