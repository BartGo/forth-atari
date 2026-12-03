( TERNARY OPERATOR by BartGo )

: ['] [COMPILE] ' ; IMMEDIATE
: ?: ( pfa1 pfa2 f -- pfa ; ternary )
  IF DROP ELSE SWAP DROP THEN ; 
: ACT ( pfa -- ) CFA EXECUTE ;

;S

( --- TEST & EXAMPLE )
-1 VARIABLE ?CHECK
1 ?CHECK !
20 10
  ['] + ['] - ?CHECK @ ?: ACT  
. ( for check = 1, 20+10 )
0 ?CHECK !
20 10
  ['] + ['] - ?CHECK @ ?: ACT  
. ( for check = 0, 20-10 )

( ----------
( a variation on the same idea
( decorate a word with an access var )
( ----------

( pfaOK pfaKO fadr -- ) ( usage: ... SEC: name )
: SEC:
  <BUILDS , , , ( fadr pfaKO pfaOK in memory )
  DOES> ( addr -- )
  DUP 2+ DUP 2+ ROT @ @ IF SWAP THEN
  DROP @ CFA EXECUTE ;

: OK ( -- ) CR ." we're in! " CR ;
: KO ( -- ) CR ." not-auth! " CR ;

0 VARIABLE ?PERMISSION ( 0 deny, non-zero allow )

  ' OK
  ' KO
  ?PERMISSION
SEC: FOO ( -- )

1 ?PERMISSION !  FOO ( we're in! )
0 ?PERMISSION !  FOO ( not-auth! )
