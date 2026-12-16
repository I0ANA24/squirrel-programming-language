#!/bin/bash
set -e

mkdir -p build
bison -d -Wcounterexamples -Werror=conflicts-sr -Werror=conflicts-rr -o build/squirrel.tab.c src/squirrel.y
flex -o build/lex.yy.c src/squirrel.l
g++ -Wall -Wextra -Ibuild -o build/squirrel build/squirrel.tab.c build/lex.yy.c
echo "ok: build/squirrel"
