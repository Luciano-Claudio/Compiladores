grammar Expr;

prog: expr EOF;

expr
  : orExpr
  ;

orExpr
  : andExpr (OR andExpr)*
  ;

andExpr
  : notExpr (AND notExpr)*
  ;

notExpr
  : NOT notExpr
  | primary
  ;

primary
  : '(' expr ')'
  | INT RELOP INT
  ;

AND: 'and';
OR : 'or';
NOT: 'not';

RELOP: '>=' | '<=' | '==' | '!=' | '>' | '<' ;

INT: [0-9]+ ;

WS: [ \t\r\n]+ -> skip;