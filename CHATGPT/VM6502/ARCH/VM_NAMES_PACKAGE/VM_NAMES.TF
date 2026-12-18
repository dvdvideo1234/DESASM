; VM_NAMES.TF
; Извлечено от 65TOKEN.ASM
; Общо: 122 N_ имена и 60 P_ имена.
; Формат: СИМВОЛ ; коментарът след ; в декларацията
; Липсващ коментар е отбелязан с --

; ==================== N_ ДУМИ ====================
N_LIT ; (#
N_RHOOK ; RHOOK
N_CNST ; (CNST  - GET METHOD
N_FETCH ; @
N_TOVAL ; (SETV  - SET METHOD
N_STORE ; !
N_DOPOINT ; (.X  - GET METHOD
N_@EXECUTE ; --
N_SETPOINT ; (.!;  - SET METHOD
N_@ADDRET ; --
N_DEFER ; (DFR ; fall-thru
N_@EXEC ; @EXEC
N_EQU ; =
N_LESS ; <
N_XLTIB ; LTIB| (GET/SET METHOD)
N_TOLTIB ; -- (SET METHOD)
N_LTIB ; LTIB (GET METHOD) ДЪЛЖИНА НА TIB
N_TOETIB ; -- (SET METHOD)
N_ETIB ; ETIB (GET METHOD) КРАЙ НА TIB
N_XDICT ; T|
N_TODICT ; --
N_DICT ; T  НАЧАЛО НА РЕЧНИКА
N_XNUMPTR ; NUMP|
N_TONUMPTR ; --
N_NUMPTR ; NUMP
N_GETCHAR ; CHAR+
N_C@P ; C@+
N_TONUMBASE ; -- (SET METHOD)
N_NUMBASE ; BASE  КОНСТАНТА (НАЧАЛНА СТОЙНОСТ 10)
N_XDP ; H| ИГРАЕ РОЛЯТА НА ОБВИВКА
N_TODP ; --
N_DP ; H  КРАЙ НА КОДА
N_ERRV ; ERRV
N_ACCEPT ; ACCEPT
N_OK ; N_OK
N_EMIT ; N_EMIT
N_TOFIND ; --
N_FOUND ; FOUND
N_TOINIT ; --
N_INITED ; INITED
N_DUPC@ ; DUPC@
N_C@ ; C@
N_COUNT ; COUNT
N_EX ; EX
N_EXECUTE ; EXECUTE
N_MROT ; -ROT
N_ROT ; ROT
N_ASTORE ; А!
N_AFETCH ; А@
N_NEG ; NEG
N_NAND ; NAND
N_NOP ; NOP
N_SUBLIT ; (#-
N_SUB ; -
N_2MUL ; 2*
N_ADD ; +
N_DROP ; DROP
N_2DIV ; 2/
N_AVG ; AVG
N_WARY ; (WA PRIMITIVE  WORD ARRAY (  INDEX -- ADDRESS )
N_BARY ; (BA PRIMITIVE  BYTE ARRAY (  INDEX -- ADDRESS )
N_SKIP? ; ZSKIP?
N_DROP2 ; 2DROP
N_TIMES ; TIMES ( XT-ADR (ЧЕТЕН)  CNT -- )  -  ИЗПЪЛНЯВА XT  CNT ПЪТИ
N_xTIMES ; TIMES|
N_MUMUL ; UMMUL
N_UMDIVMOD ; UM/MOD
N_MULAN ; A* ( U B -- U*A B )
N_MULA ; A* ( U -- A*U )
N_COMPILE ; COMPILE
N_COMMA ; ,
N_STP ; !+
N_COMMAB ; ,
N_STPB ; !+
N_XTDICT ; --
N_STM ; !-
N_CSTM ; C!-
N_EVAL ; --
N_OPER ; --
N_COLON ; : - START OF WORD DEFINITION (OR FALL-THRU)
N_RPAR ; >,  - COMPILER
N_2P ; 2+
N_FINDC ; -- ( LSTR @AFTER(DICT) )
N_STR ; STR   ( A -- A+2 W)
N_SEMICOLON ; ; - END OF WORD DEFINITION
N_LPAR ; ,< - INTERPRETTER
N_FIND ; FIND
N_FINDZ1 ; --
N_FINDZ2 ; --
N_PARSE ; --
N_XEP ; XEP
N_TOKEN? ; TOKEN?
N_TOKEN ; TOKEN ( -- ADR  )
N_WORD ; WORD ( CH -- ADR  )
N_DPSTR ; S>DP"  ( ADR LEN -- DP )
N_MAKESTR ; S>"  ( ADR LEN DST -- DST )
N_DUP_INR ; -- (DUP<=.<? IN RANGE  - DW A ; DW B ; AFTER ( N -- N (N A B WITHIN)) ВРЪЩА ФЛАГ
N_INRANGE ; -- (<=.<?   - DW DW AFTER
N_WITHIN ; WITHIN ( x lo hi -- flag )
N_ULESS ; U< ( u1 u2 -- flag )
N_ANDLIT ; --
N_ANDLITX ; (#&;
N_AND ; AND
N_TODIG ; >DIG ( char -- num -1 | ch 0 )
N_EXIT_GETNUM ; -- EXIT_GETNUM ( ... ch acc -- acc len_left )
N_COMPLIT ; LIT,
N_GETNUMC ; >NUMC ( adr_lstr -- )  - COMPILE NUM LITERAL
N_GETNUM ; >NUM ( adr_lstr -- num)
N_GETNUMZ ; (NUM ( adr_lstr -- num len_left )
N_EXPROC ; -- EXPROC ( -- 0 )
N_ERR_DIG ; -- ERR_DIG ( -- 0 )
N_SKIPSTR ; (L"+ ( R: RETA2 RETA1 -- RETA2 R: ALIGNED(RETA2+STR) RETA1 )
N_XTOK_Q ; XTOC? ( LSTR -- LSTR L )
N_ABORT_QZ ; 0ABORT? ( num -- flag ) ; <>0 - грешка
N_ABORT_Q ; ABORT? ( num -- ) ; 0 - не е грешка
N_ERRDOT ; ERR.
N_CODECOM ; CODE,
N_DPENTRY ; :
N_ENTRY ; =: ( xt -- ) ; PUSH ENTRY TO DICTIONARY
N_PUSHSTR ; PUSHSTR ( src len dest -- dest' )
N_DICTPUSH ; S>T
N_ONSTART ; --
N_@COMMA ; @,

; ==================== P_ ПРИМИТИВИ ====================
P_RETCODE ; (;>  - СЛЕД  НЕГО - fall-thru  валиден машинен код за примитив
P_TOCODE ; (>  - СЛЕД  НЕГО - fall-thru  валиден машинен код за примитив
P_EXEC ; EXEC
P_DROPX ; DROP;
P_RET ; (;
P_RDROPX ; RDROP;
P_IFM ; (IF-
P_IF ; (IF
P_JMP ; (BR
P_FOR ; (FOR (СЛЕДВАНО ОТ ЧЕТЕН АДРЕС)
P_NEXT ; (NEXT  (СЛЕДВАНО ОТ ЧЕТЕН АДРЕС) -- fall-thru R_DROP P_SKIP ON NEGATIVE ON RS
P_SKIP ; SKIP  -  ПРОПУСКА ТОКЕН ОТ ПОТОКА
P_DEC ; 1+
P_INC ; 1+
P_NOT ; NOT
P_XOR ; XOR
P_PUSH ; >R
P_DOES2 ; (DZ2
P_DOES1 ; (DZ1
P_DOES ; (DZ
P_POP ; POP
P_OVER ; OVER
P_DUP ; DUP
P_NIP ; NIP
P_WBB ; W>BB ( W -- BLO BHI)
P_CRSTM ; C!R-
P_DROP ; DROP
P_CRSTOREP ; C!R+
P_I ; I
P_J ; J
P_ALD ; A@
P_AFETCHP ; @A+
P_RFETCHP ; @R+
P_CRFETCHP ; C@R+
P_ODD ; ODD
P_ONE ; 1   CARRY SET ON PRIMITIVES
P_AST ; A!
P_ASTOREP ; !A+
P_RSTOREP ; !R+
P_XR ; XR ( A R: B  -- B R: A )
P_XA ; XA
P_NAND ; NAND
P_P2DIV ; +2/    (A B -- (A+B) (CARRY:(A+B) SHR 1)  )
P_UMMUL ; UM*
P_DEPTH ; DEPTH
P_UMDIVMOD ; UM/MOD
P_SWAP ; SWAP
P_MEMCPY ; CMOVE
P_MEMCPYM ; CMOVE>
P_RDECR ; ^R1-
P_NEXTDEA ; >DEA  (AR) -- (AR)
P_ZEQ ; 0=
P_ZERO ; 0
P_MONE ; -1
P_ZLESS ; 0<
P_PARS ; (PARS
P_MAKE ; S>"!
P_DECBYTE ; ^R1-
P_INCBYTE ; ^R1+
P_INIT ; (ABRT
