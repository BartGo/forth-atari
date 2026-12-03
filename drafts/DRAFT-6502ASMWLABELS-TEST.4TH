( TESTS FOR DRAFT-6502ASMWLABELS.4TH )
( DROP and SWAP rebuilt with ASSEMBLE, plus a label test )

( run on APX fig-Forth in Altirra: )
( - txt2scr.sh both files, mount assembler ATR as D2: )
( - DR1 1 LOAD ; swap in test ATR, EMPTY-BUFFERS 1 LOAD )
( - or paste this file at the ok prompt )
( expected, in HEX: )
( ' XDROP 5 BYTES -> E8 E8 4C 47 F )
( ' XSWAP 15 BYTES -> B5 2 48 B5 0 95 2 B5 3 B4 1 )
(    94 3 95 1 68 95 0 4C 47 F )
( ' XPOS D BYTES -> B5 1 10 6 A9 0 95 0 95 1 4C 47 F )
(    10 6 = BPL +6, patched by SECOND.PASS )
( expected, in DECIMAL: )
( 1 2 XDROP . -> 1 )
( 1 2 XSWAP . . -> 1 2 )
( -5 XPOS . -> 0 ;  7 XPOS . -> 7 )
( SP@ . before and after must match )

FORTH DEFINITIONS HEX
( stack must be empty before each ASSEMBLE )
ASSEMBLE XDROP  INX, INX, GONEXT END

ASSEMBLE XSWAP
 2 ,X LDA, PHA,
 0 ,X LDA, 2 ,X STA,
 3 ,X LDA, 1 ,X LDY, 3 ,X STY,
 1 ,X STA, PLA, 0 ,X STA,
 GONEXT END

( label smoke test: negative -> 0 )
ASSEMBLE XPOS
 1 ,X LDA, 101 BPL,
 0 # LDA, 0 ,X STA, 1 ,X STA,
 101 GONEXT END

: BYTES ( pfa n -- ) OVER + SWAP DO I C@ . LOOP ;
DECIMAL
