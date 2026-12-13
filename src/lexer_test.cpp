#include <cstdio>
#include <iostream>
#include "squirrel.tab.hpp"

extern FILE *yyin;
extern char *yytext;
extern int yylineno;
extern YYSTYPE yylval;
int yylex();

void yyerror(const char *message)
{
    std::cerr << "error: " << message << std::endl;
}

#define NAME(t) \
    case t:     \
        return #t;

const char *tokenName(int token)
{
    switch (token)
    {
        NAME(RECORD)
        NAME(FUNCTION)
        NAME(RUN)
        NAME(TABLE)
        NAME(IF)
        NAME(ELSE)
        NAME(FOREACH)
        NAME(IN)
        NAME(RETURN)
        NAME(INSERT)
        NAME(INTO)
        NAME(UPDATE)
        NAME(SET)
        NAME(DELETE)
        NAME(FROM)
        NAME(SELECT)
        NAME(WHERE)
        NAME(PRINT)
        NAME(SHOW)
        NAME(VOID)
        NAME(AND)
        NAME(OR)
        NAME(EQ)
        NAME(NEQ)
        NAME(LE)
        NAME(GE)
        NAME(TYPE)
        NAME(ID)
        NAME(STRING_LIT)
        NAME(INT_LIT)
        NAME(BOOL_LIT)
        NAME(FLOAT_LIT)
    default:
        return "CHAR";
    }
}

int main(int argc, char **argv)
{
    if (argc < 2)
    {
        std::cerr << "usage: " << argv[0] << " file.sq" << std::endl;
        return 2;
    }
    yyin = fopen(argv[1], "r");
    if (yyin == nullptr)
    {
        std::cerr << "cannot open " << argv[1] << std::endl;
        return 2;
    }
    int token;
    while ((token = yylex()) != 0)
    {
        std::cout << "line " << yylineno << ": " << tokenName(token) << "  '" << yytext << "'";
        if (token == ID || token == TYPE || token == STRING_LIT)
            std::cout << "  value=" << yylval.str;
        if (token == INT_LIT || token == BOOL_LIT)
            std::cout << "  value=" << yylval.ival;
        if (token == FLOAT_LIT)
            std::cout << "  value=" << yylval.fval;
        std::cout << std::endl;
    }
    fclose(yyin);
    return 0;
}