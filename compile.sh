#!/bin/bash
set -e

mkdir -p build
bison -d -Wcounterexamples -Werror=conflicts-sr -Werror=conflicts-rr -o build/squirrel.tab.cpp src/squirrel.y
flex -o build/lex.yy.cpp src/squirrel.l
g++ -Wall -Wextra -Ibuild -o build/squirrel build/squirrel.tab.cpp build/lex.yy.cpp src/main.cpp
g++ -Wall -Wextra -Ibuild -o build/lexer_test build/squirrel.tab.cpp build/lex.yy.cpp src/lexer_test.cpp
echo "ok: build/squirrel"