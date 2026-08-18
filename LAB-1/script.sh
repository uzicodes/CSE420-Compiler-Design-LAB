#!/bin/bash


yacc -d 21201574.y


flex 21201574.l


g++ lex.yy.c y.tab.c -o a.out


./a.out input.txt