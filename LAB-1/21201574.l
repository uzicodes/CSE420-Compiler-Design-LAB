%option noyywrap

%{
#include<bits/stdc++.h>
#include"symbol_info.h"
#define YYSTYPE symbol_info*
#include "y.tab.h"

using namespace std;

extern YYSTYPE yylval;
extern int line_num;
extern ofstream outlog;

void yyerror(char *);
string loglist;
%}

/* ================ Regular Definitions ================ */

delim      [ \t\v\r]
ws         {delim}+
newline    \n
letter_    [A-Za-z_]
digit      [0-9]

/* ================ Regular Expressions ================*/

id         {letter_}({letter_}|{digit})*
integer    {digit}+
float      {digit}*\.{digit}+([Ee][+-]?{digit}+)?|{digit}+[Ee][+-]?{digit}+

%%

{ws}        { /* ignore whitespace */ }

{newline}   { line_num++; }

"if"        {
                symbol_info *s = new symbol_info((string)yytext,"IF");
                yylval = (YYSTYPE)s;
                loglist="Line no "+to_string(line_num)+": Token <IF> Lexeme "+yytext+" found\n\n";
                outlog<<loglist;
                return IF;
            }

"else"      {
                symbol_info *s = new symbol_info((string)yytext,"ELSE");
                yylval = (YYSTYPE)s;
                loglist="Line no "+to_string(line_num)+": Token <ELSE> Lexeme "+yytext+" found\n\n";
                outlog<<loglist;
                return ELSE;
            }

"for"       {
                symbol_info *s = new symbol_info((string)yytext,"FOR");
                yylval = (YYSTYPE)s;
                loglist="Line no "+to_string(line_num)+": Token <FOR> Lexeme "+yytext+" found\n\n";
                outlog<<loglist;
                return FOR;
            }

"do"        {
                symbol_info *s = new symbol_info((string)yytext,"DO");
                yylval = (YYSTYPE)s;
                loglist="Line no "+to_string(line_num)+": Token <DO> Lexeme "+yytext+" found\n\n";
                outlog<<loglist;
                return DO;
            }

"while"     {
                symbol_info *s = new symbol_info((string)yytext,"WHILE");
                yylval = (YYSTYPE)s;
                loglist="Line no "+to_string(line_num)+": Token <WHILE> Lexeme "+yytext+" found\n\n";
                outlog<<loglist;
                return WHILE;
            }

"int"       {
                symbol_info *s = new symbol_info((string)yytext,"INT");
                yylval = (YYSTYPE)s;
                loglist="Line no "+to_string(line_num)+": Token <INT> Lexeme "+yytext+" found\n\n";
                outlog<<loglist;
                return INT;
            }

"float"     {
                symbol_info *s = new symbol_info((string)yytext,"FLOAT");
                yylval = (YYSTYPE)s;
                loglist="Line no "+to_string(line_num)+": Token <FLOAT> Lexeme "+yytext+" found\n\n";
                outlog<<loglist;
                return FLOAT;
            }

"double"    {
                symbol_info *s = new symbol_info((string)yytext,"DOUBLE");
                yylval = (YYSTYPE)s;
                loglist="Line no "+to_string(line_num)+": Token <DOUBLE> Lexeme "+yytext+" found\n\n";
                outlog<<loglist;
                return DOUBLE;
            }

"char"      {
                symbol_info *s = new symbol_info((string)yytext,"CHAR");
                yylval = (YYSTYPE)s;
                loglist="Line no "+to_string(line_num)+": Token <CHAR> Lexeme "+yytext+" found\n\n";
                outlog<<loglist;
                return CHAR;
            }

"return"    {
                symbol_info *s = new symbol_info((string)yytext,"RETURN");
                yylval = (YYSTYPE)s;
                loglist="Line no "+to_string(line_num)+": Token <RETURN> Lexeme "+yytext+" found\n\n";
                outlog<<loglist;
                return RETURN;
            }

"void"      {
                symbol_info *s = new symbol_info((string)yytext,"VOID");
                yylval = (YYSTYPE)s;
                loglist="Line no "+to_string(line_num)+": Token <VOID> Lexeme "+yytext+" found\n\n";
                outlog<<loglist;
                return VOID;
            }

"break"     {
                symbol_info *s = new symbol_info((string)yytext,"BREAK");
                yylval = (YYSTYPE)s;
                loglist="Line no "+to_string(line_num)+": Token <BREAK> Lexeme "+yytext+" found\n\n";
                outlog<<loglist;
                return BREAK;
            }

"switch"    {
                symbol_info *s = new symbol_info((string)yytext,"SWITCH");
                yylval = (YYSTYPE)s;
                loglist="Line no "+to_string(line_num)+": Token <SWITCH> Lexeme "+yytext+" found\n\n";
                outlog<<loglist;
                return SWITCH;
            }

"case"      {
                symbol_info *s = new symbol_info((string)yytext,"CASE");
                yylval = (YYSTYPE)s;
                loglist="Line no "+to_string(line_num)+": Token <CASE> Lexeme "+yytext+" found\n\n";
                outlog<<loglist;
                return CASE;
            }

"default"   {
                symbol_info *s = new symbol_info((string)yytext,"DEFAULT");
                yylval = (YYSTYPE)s;
                loglist="Line no "+to_string(line_num)+": Token <DEFAULT> Lexeme "+yytext+" found\n\n";
                outlog<<loglist;
                return DEFAULT;
            }

"continue"  {
                symbol_info *s = new symbol_info((string)yytext,"CONTINUE");
                yylval = (YYSTYPE)s;
                loglist="Line no "+to_string(line_num)+": Token <CONTINUE> Lexeme "+yytext+" found\n\n";
                outlog<<loglist;
                return CONTINUE;
            }

"goto"      {
                symbol_info *s = new symbol_info((string)yytext,"GOTO");
                yylval = (YYSTYPE)s;
                loglist="Line no "+to_string(line_num)+": Token <GOTO> Lexeme "+yytext+" found\n\n";
                outlog<<loglist;
                return GOTO;
            }

"printf"    {
                symbol_info *s = new symbol_info((string)yytext,"PRINTLN");
                yylval = (YYSTYPE)s;
                loglist="Line no "+to_string(line_num)+": Token <PRINTLN> Lexeme "+yytext+" found\n\n";
                outlog<<loglist;
                return PRINTLN;
            }

{integer}   {
                symbol_info *s = new symbol_info((string)yytext,"CONST_INT");
                yylval = (YYSTYPE)s;
                loglist="Line no "+to_string(line_num)+": Token <CONST_INT> Lexeme "+yytext+" found\n\n";
                outlog<<loglist;
                return CONST_INT;
            }

{float}     {
                symbol_info *s = new symbol_info((string)yytext,"CONST_FLOAT");
                yylval = (YYSTYPE)s;
                loglist="Line no "+to_string(line_num)+": Token <CONST_FLOAT> Lexeme "+yytext+" found\n\n";
                outlog<<loglist;
                return CONST_FLOAT;
            }

"+"|"-"     {
                symbol_info *s = new symbol_info((string)yytext,"ADDOP");
                yylval = (YYSTYPE)s;
                loglist="Line no "+to_string(line_num)+": Token <ADDOP> Lexeme "+yytext+" found\n\n";
                outlog<<loglist;
                return ADDOP;
            }

"*"|"/"|"%" {
                symbol_info *s = new symbol_info((string)yytext,"MULOP");
                yylval = (YYSTYPE)s;
                loglist="Line no "+to_string(line_num)+": Token <MULOP> Lexeme "+yytext+" found\n\n";
                outlog<<loglist;
                return MULOP;
            }

"++"        {
                symbol_info *s = new symbol_info((string)yytext,"INCOP");
                yylval = (YYSTYPE)s;
                loglist="Line no "+to_string(line_num)+": Token <INCOP> Lexeme "+yytext+" found\n\n";
                outlog<<loglist;
                return INCOP;
            }

"--"        {
                symbol_info *s = new symbol_info((string)yytext,"DECOP");
                yylval = (YYSTYPE)s;
                loglist="Line no "+to_string(line_num)+": Token <DECOP> Lexeme "+yytext+" found\n\n";
                outlog<<loglist;
                return DECOP;
            }

"<"|">"|"<="|">="|"=="|"!=" {
                symbol_info *s = new symbol_info((string)yytext,"RELOP");
                yylval = (YYSTYPE)s;
                loglist="Line no "+to_string(line_num)+": Token <RELOP> Lexeme "+yytext+" found\n\n";
                outlog<<loglist;
                return RELOP;
            }

"="         {
                symbol_info *s = new symbol_info((string)yytext,"ASSIGNOP");
                yylval = (YYSTYPE)s;
                loglist="Line no "+to_string(line_num)+": Token <ASSIGNOP> Lexeme "+yytext+" found\n\n";
                outlog<<loglist;
                return ASSIGNOP;
            }

"&&"|"||"   {
                symbol_info *s = new symbol_info((string)yytext,"LOGICOP");
                yylval = (YYSTYPE)s;
                loglist="Line no "+to_string(line_num)+": Token <LOGICOP> Lexeme "+yytext+" found\n\n";
                outlog<<loglist;
                return LOGICOP;
            }

"!"         {
                symbol_info *s = new symbol_info((string)yytext,"NOT");
                yylval = (YYSTYPE)s;
                loglist="Line no "+to_string(line_num)+": Token <NOT> Lexeme "+yytext+" found\n\n";
                outlog<<loglist;
                return NOT;
            }

"("         {
                symbol_info *s = new symbol_info((string)yytext,"LPAREN");
                yylval = (YYSTYPE)s;
                loglist="Line no "+to_string(line_num)+": Token <LPAREN> Lexeme "+yytext+" found\n\n";
                outlog<<loglist;
                return LPAREN;
            }

")"         {
                symbol_info *s = new symbol_info((string)yytext,"RPAREN");
                yylval = (YYSTYPE)s;
                loglist="Line no "+to_string(line_num)+": Token <RPAREN> Lexeme "+yytext+" found\n\n";
                outlog<<loglist;
                return RPAREN;
            }

"{"         {
                symbol_info *s = new symbol_info((string)yytext,"LCURL");
                yylval = (YYSTYPE)s;
                loglist="Line no "+to_string(line_num)+": Token <LCURL> Lexeme "+yytext+" found\n\n";
                outlog<<loglist;
                return LCURL;
            }

"}"         {
                symbol_info *s = new symbol_info((string)yytext,"RCURL");
                yylval = (YYSTYPE)s;
                loglist="Line no "+to_string(line_num)+": Token <RCURL> Lexeme "+yytext+" found\n\n";
                outlog<<loglist;
                return RCURL;
            }

"["         {
                symbol_info *s = new symbol_info((string)yytext,"LTHIRD");
                yylval = (YYSTYPE)s;
                loglist="Line no "+to_string(line_num)+": Token <LTHIRD> Lexeme "+yytext+" found\n\n";
                outlog<<loglist;
                return LTHIRD;
            }

"]"         {
                symbol_info *s = new symbol_info((string)yytext,"RTHIRD");
                yylval = (YYSTYPE)s;
                loglist="Line no "+to_string(line_num)+": Token <RTHIRD> Lexeme "+yytext+" found\n\n";
                outlog<<loglist;
                return RTHIRD;
            }

","         {
                symbol_info *s = new symbol_info((string)yytext,"COMMA");
                yylval = (YYSTYPE)s;
                loglist="Line no "+to_string(line_num)+": Token <COMMA> Lexeme "+yytext+" found\n\n";
                outlog<<loglist;
                return COMMA;
            }

":"         {
                symbol_info *s = new symbol_info((string)yytext,"COLON");
                yylval = (YYSTYPE)s;
                loglist="Line no "+to_string(line_num)+": Token <COLON> Lexeme "+yytext+" found\n\n";
                outlog<<loglist;
                return COLON;
            }

";"         {
                symbol_info *s = new symbol_info((string)yytext,"SEMICOLON");
                yylval = (YYSTYPE)s;
                loglist="Line no "+to_string(line_num)+": Token <SEMICOLON> Lexeme "+yytext+" found\n\n";
                outlog<<loglist;
                return SEMICOLON;
            }

{id}        {
                symbol_info *s = new symbol_info((string)yytext,"ID");
                yylval = (YYSTYPE)s;
                loglist="Line no "+to_string(line_num)+": Token <ID> Lexeme "+yytext+" found\n\n";
                outlog<<loglist;
                return ID;
            }

.           { /* discard unrecognized characters */ }

%%