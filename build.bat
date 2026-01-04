@echo off
if not exist build mkdir build

echo [1/3] Running Bison...
bison -d src\parser.y -o build\parser.tab.c

echo [2/3] Running Flex...
flex -o build\lex.yy.c src\lexer.l

echo [3/3] Compiling with GCC...
gcc build\lex.yy.c build\parser.tab.c -o build\compiler.exe

echo Build Complete.
