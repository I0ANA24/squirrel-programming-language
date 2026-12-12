#include <cstdio>
#include <iostream>

extern FILE *yyin; //de aici  citeste lexerul
extern int yylineno; //linia curenta, numarata de flex
int yyparse(); //functia parserului: ea porneste analiza si cere tokenuri de la lexer

void yyerror(const char *message) //afiseaza eroarea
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
    int result = yyparse(); //returneaza 0 daca inputul respecta gramatica si 1 pentru eroare de sintaxa
    fclose(yyin);
    return result;
}