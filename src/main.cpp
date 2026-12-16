#include <cstdio>
#include <iostream>

extern FILE *yyin;
extern int yylineno;
int yyparse();

void yyerror(const char *message)
{
    std::cerr << "error: " << message << " at line " << yylineno << std::endl;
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
    int result = yyparse();
    fclose(yyin);
    return result;
}