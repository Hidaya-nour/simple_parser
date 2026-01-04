all: compiler

compiler: build/lex.yy.c build/parser.tab.c
	gcc build/lex.yy.c build/parser.tab.c -o build/compiler

build/parser.tab.c: src/parser.y
	bison -d src/parser.y -o build/parser.tab.c

build/lex.yy.c: src/lexer.l
	flex -o build/lex.yy.c src/lexer.l

clean:
	rm -f build/*
