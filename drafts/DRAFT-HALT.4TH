( ***** AUGMENTED TRACE ***** )
( https://www.forth.org/fd/FD-V06N5.pdf )
( REQUIRES: assembler [39], RP@, R0     )
( FIXME: UNRAVEL sometimes fails, with  )
(        short words and other cases    )
: (HIGH?) ( cfa -- f )
  DUP  @    [ ' : @ @ ] LITERAL =
  SWAP @ C@ [ ' FORTH @ C@ ] LITERAL = OR ;
: (UNLINE) CR SPACE DUP 4 .R SPACE ;
: UNRAVEL ( -- )
  BEGIN RP@ R0 = 0= WHILE
    R> DUP CFA @ DUP ( n2 n n ) 
    (HIGH?)          ( n2 n f  )
    IF   (UNLINE) NFA ID. DROP
    ELSE (UNLINE) DROP U. THEN
  REPEAT ; 
: UNRQ UNRAVEL QUIT ;  
: HALT UNRAVEL CR CR
  ." ** Halted! ** " BEGIN AGAIN ;  

( *** stack trace ON / OFF *** )
( replace QUIT/UNRAVEL inside ERROR )
: ERRORS-ON  ( -- ) ' UNRQ CFA 7290 ! ;
: HALT-ON    ( -- ) ' HALT CFA 7290 ! ;
: ERRORS-OFF ( -- ) ' QUIT CFA 7290 ! ;
: HALT-OFF   ( -- )  ERRORS-ON ;


