#!/bin/bash

# Clean up old files (fresh run)
rm -f a.out lex.yy.c y.tab.c y.tab.h y.o l.o 21201574_log.txt 21201574_error.txt
echo 'Cleaned up old files'

# Generate & compile
yacc -d -y --debug --verbose 21201574.y
echo 'Generated the parser C file as well the header file'

g++ -w -c -o y.o y.tab.c
echo 'Generated the parser object file'

flex 21201574.l
echo 'Generated the scanner C file'

g++ -fpermissive -w -c -o l.o lex.yy.c
echo 'Generated the scanner object file'

g++ y.o l.o -o a.out
echo 'All ready, running'

# Run executable
./a.out input.c

# Display results
echo ''
echo '--- ERROR FILE OUTPUT ---'
cat 21201574_error.txt