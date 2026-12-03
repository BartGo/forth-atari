( TERNARY OPERATOR by BartGo )
( with SEC: , a word guarded by an access variable )
( flag order as in C: f ? pfaT : pfaF )

( fig ' is state-smart already, ['] is for 83+ habits )
: ['] [COMPILE] ' ; IMMEDIATE
: ?: ( pfaT pfaF f -- pfa )
  IF DROP ELSE SWAP DROP THEN ;
: ACT ( pfa -- ) CFA EXECUTE ;

( pfaT pfaF fadr -- ) ( usage: ... SEC: name )
: SEC:
  <BUILDS , , , ( fadr pfaF pfaT in memory )
  DOES> ( addr -- )
  DUP 4 + @ OVER 2+ @ ROT @ @ ?: ACT ;

;S

( --- TEST & EXAMPLE: TERNARY )
-1 VARIABLE ?CHECK
1 ?CHECK !
20 10
  ['] + ['] - ?CHECK @ ?: ACT
. ( for check = 1, 20+10 )
0 ?CHECK !
20 10
  ['] + ['] - ?CHECK @ ?: ACT
. ( for check = 0, 20-10 )

( --- TEST & EXAMPLE: SEC: )
: OK ( -- ) CR ." we're in! " CR ;
: KO ( -- ) CR ." not-auth! " CR ;

0 VARIABLE ?PERMISSION ( 0 deny, non-zero allow )

  ' OK
  ' KO
  ?PERMISSION
SEC: FOO ( -- )

1 ?PERMISSION !  FOO ( we're in! )
0 ?PERMISSION !  FOO ( not-auth! )

( same as FOO, written inline )
: FOO2 ['] OK ['] KO ?PERMISSION @ ?: ACT ;
1 ?PERMISSION !  FOO2 ( we're in! )
