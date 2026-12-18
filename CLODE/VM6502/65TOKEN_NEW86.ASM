; =====================================================================
; Direct Micro-Forth VM - ПОРТ ЗА 8086  (NASM, DOS .COM)
;   nasm -f bin 65TOKEN86.ASM -o 65TOKEN.COM
; =====================================================================
; ВСЕКИ ЧЕТЕН АДРЕС МОЖЕ ДА Е ВХОДНА ТОЧКА  ЗА VM  - N_ДУМИ И P_ПРИМИТИВИ
; P_ПРИМИТИВИTE  ЗА ДА БЪДАТ ИЗПЪЛНЕНИ  СЕ КОДИРАТ  В ПОТОКА ОТ ИНСТРУКЦИИ P_(ИМЕ)+1
;
; Четен ТОКЕН  -> NEST (вложена Forth дума / списък от адреси).
; Нечетен ТОКЕН -> Примитив (машинен код на 8086 на адрес ТОКЕН-1, DEC AX / JMP AX).
;
; Последователен речник с динамична стъпка L+3 РАСТЯЩ НАДОЛУ. L <= 252
; Формат на запис (хедър и тяло)
; 1   БАЙТ  - ДЪЛЖИНА НА ИМЕТО
; L   БАЙТА - СИМВОЛИ ОТ ИМЕТО
; 1   ДУМА  - ТОКЕН  (2 БАЙТА)
; L+3 БАЙТА ОБЩО
;
; РЕГИСТРИ НА VM (6502 -> 8086)
;   SI  - PC  (указател в нишката)        (PC_HI:PCY)
;   SP  - стек за данни (хардуерен)        (S, $01xx)
;   BP  - стек за връщане, [BP] = ВРЪХ     (RSP_X, нулева страница)
;   DI  - A-регистър (AR)                  (AR_LO/AR_HI)
;   AX,BX,CX,DX - свободни. DF=0. CS=DS=ES=SS.
;
; ПАМЕТ (сегмент 64K на .COM)
;   0100h..      код и нишки
;   ..7FFFh      речник (расте надолу от DICT0)
;   8000h..80FFh TIB
;   8100h..83FFh стек за връщане (расте надолу от RS0)
;   8400h..85FFh буфер на DOS за ACCEPT
;   ..FFFFh      стек за данни (расте надолу от SP0=0)

        cpu     8086
        org     100h

DICT0   equ     8000h
TIB     equ     8000h
TIBLEN  equ     80
RS0     equ     8400h
KBUF    equ     8400h
SP0     equ     0               ; първото PUSH пише на FFFEh

        jmp     P_INIT

; =====================================================================
; ЯДРО: NEST / NEXT
; =====================================================================
        align   2
NEST:                           ; AX = ЧЕТЕН ТОКЕН
        dec     bp
        dec     bp
        mov     [bp],si         ; RPUSH PC
        mov     si,ax
NEX:                            ; "NEXT"
        lodsw
NEX2:
        test    al,1
        jz      NEST
        dec     ax              ; ЗА ВСИЧКИ ПРИМИТИВИ: АДРЕС = ТОКЕН-1
        jmp     ax

%macro  NEXT 0
        jmp     NEX
%endmacro

TO4TH:  ; извикване на VM (CALL TO4TH) - ДАННИТЕ СЛЕД CALL ТРЯБВА ДА СА НА ЧЕТЕН АДРЕС
        pop     si
        NEXT

; =====================================================================
; ОСНОВНИ НИШКИ
; =====================================================================
        align   2
N_LIT:        ; LIT
  dw  P_RFETCHP+1,P_RET+1

N_RHOOK:
; INJECT - ПОДПЪХВАНЕ НА АДРЕС ЗА ВРЪЩАНЕ -  САМО ЗА N_
  dw  P_RFETCHP+1, P_XR+1, P_PUSH+1, P_RET+1

N_CNST:         ; (CNST  - GET METHOD
  dw P_DOES+1
N_FETCH:        ; @
  dw  P_PUSH+1,P_RFETCHP+1,P_RDROPX+1

N_TOVAL:      ; (TOVAL  - SET METHOD
  dw P_DOES1+1
N_STORE:      ; !
  dw  P_PUSH+1,P_RSTOREP+1,P_RDROPX+1

N_DOPOINT:         ; (GTPNT  - GET METHOD
  dw  P_DOES+1
N__EXECUTE:
  dw  N_FETCH, P_PUSH+1, P_RET+1

N_SETPOINT:         ; (STPNT  - SET METHOD
  dw P_DOES1+1, P_XR+1, P_RSTOREP+1, P_RDROPX+1

N__ADDRET:
  dw  P_RFETCHP+1, N_ADD, P_RDROPX+1

;----------------------------------------------------
; SPECIAL
;----------------------------------------------------
        align   2
P_RETCODE:      ; (;#  - СЛЕД  НЕГО - валиден машинен код за примитив
        mov     bx,si           ; BX = кодът след (;#
        mov     si,[bp]         ; RPOP -> PC
        inc     bp
        inc     bp
        jmp     bx              ; кодът работи като примитив, извикан от извикващия

        align   2
P_TOCODE:       ; (#  - СЛЕД  НЕГО - машинен код
        jmp     si

        align   2
N_DEFER:        ; (DEFER ; fall-thru
  dw  P_DOES+1
N__EXEC:        ; @EXEC
  dw  N_FETCH,P_RETCODE+1   ; fall-thru
P_EXEC:         ; EXEC
        pop     ax
        jmp     NEX2

        align   2
P_DROPX:        ; DROP;
        inc     sp
        inc     sp
P_RET:                          ; (2 байта по-горе -> P_RET е на ЧЕТЕН адрес)
        mov     si,[bp]
        inc     bp
        inc     bp
        NEXT

        align   2
P_RDROPX:       ; RDROP;
        mov     si,[bp+2]
        add     bp,4
        NEXT

        align   2
P_IFM:          ; (IF-   TOS-- ; < 0 -> SKIP, ИНАЧЕ JMP
        pop     ax
        dec     ax
        push    ax
        js      P_SKIP
        jmp     short P_JMP

        align   2
N_ZIF:
    dw      P_ZEQ+1, P_RETCODE+1
P_IF:             ; (IF
        pop     ax
        or      ax,ax
        jnz     P_SKIP
        align   2               ; (NOP)
P_JMP:            ; (BR
        mov     si,[si]
        NEXT

        align   2
P_SKIP:             ; SKIP  -  ПРОПУСКА ТОКЕН ОТ ПОТОКА
        lodsw
        NEXT

        align   2
P_FOR:              ; (FOR (СЛЕДВАНО ОТ ЧЕТЕН АДРЕС)
        pop     ax
        dec     bp
        dec     bp
        mov     [bp],ax
        jmp     short P_JMP

        align   2       ; IF RTOP-- >= 0 THEN (JMP ELSE RDROP (SKIP
P_NEXT:             ; (NEXT  (СЛЕДВАНО ОТ ЧЕТЕН АДРЕС)
        dec     word [bp]
        jns     P_JMP
        inc     bp
        inc     bp
        jmp     short P_SKIP

        align   2
P_DEC:
        pop     ax
        dec     ax
        push    ax
        NEXT

        align   2
P_INC:
        pop     ax
        inc     ax
        push    ax
        NEXT

        align   2
P_NOT:
        pop     ax
        not     ax
        push    ax
        NEXT

        align   2
P_XOR:
        pop     ax
        pop     bx
        xor     ax,bx
        push    ax
        NEXT

        align   2
P_PUSH:
        pop     ax
        dec     bp
        dec     bp
        mov     [bp],ax
        NEXT

        align   2
P_DOES2:
        add     word [bp],2
        align   2
P_DOES1:
        add     word [bp],2
        align   2
P_DOES:
P_POP:
        push    word [bp]
        inc     bp
        inc     bp
        NEXT

        align   2
P_OVER:
        mov     bx,sp
        push    word [bx+2]
        NEXT

        align   2
P_DUP:
        mov     bx,sp
        push    word [bx]
        NEXT

        align   2
P_NIP:
        pop     ax
        pop     bx
        push    ax
        NEXT

        align   2
P_WBB:      ; W>BB ( W -- BLO BHI)
        pop     ax
        mov     bl,ah
        xor     ah,ah
        xor     bh,bh
        push    ax
        push    bx
        NEXT

        align   2
P_CRSTM:       ; C!R-
        dec     word [bp]
        mov     bx,[bp]
        pop     ax
        mov     [bx],al
        NEXT

        align   2
P_DROP:     ; DROP
        pop     ax
        NEXT

        align   2
P_CRSTOREP:           ; C!R+
        mov     bx,[bp]
        pop     ax
        mov     [bx],al
        inc     word [bp]
        NEXT

        align   2
P_I:      ; I
        push    word [bp]
        NEXT

        align   2
P_J:      ; J
        push    word [bp+2]
        NEXT

        align   2
P_ALD:            ; A@
        push    di
        NEXT

        align   2
P_AFETCHP:        ; @A+
        push    word [di]
        inc     di
        inc     di
        NEXT

        align   2
P_RFETCHP:        ; @R+
        mov     bx,[bp]
        push    word [bx]
        add     word [bp],2
        NEXT

        align   2
P_CRFETCHP:        ; C@R+
        mov     bx,[bp]
        mov     al,[bx]
        xor     ah,ah
        push    ax
        inc     word [bp]
        NEXT

        align   2
P_ODD:          ; ODD  ( N -- N&1 )
        pop     ax
        and     ax,1
        push    ax
        NEXT

        align   2
P_ONE:          ; 1
        mov     ax,1
        push    ax
        NEXT

        align   2
P_AST:      ; A!
        pop     di
        NEXT

        align   2
P_ASTOREP:           ; !A+
        pop     ax
        mov     [di],ax
        inc     di
        inc     di
        NEXT

        align   2
P_RSTOREP:           ; !R+
        mov     bx,[bp]
        pop     word [bx]
        add     word [bp],2
        NEXT

        align   2
P_XR:                 ; XR ( A R: B  -- B R: A )
        pop     ax
        xchg    ax,[bp]
        push    ax
        NEXT

        align   2
P_XA:                 ; XA ( R: B -- R: A )  A:=B
        xchg    di,[bp]
        NEXT

        align   2
P_NAND:
        pop     ax
        pop     bx
        and     ax,bx
        not     ax
        push    ax
        NEXT

        align   2
P_P2DIV:          ; +2/    (A B -- (A+B) (CARRY:(A+B) SHR 1)  )
        pop     ax
        pop     bx
        add     ax,bx
        push    ax
        rcr     ax,1
        push    ax
        NEXT

        align   2
P_UMMUL:          ; UM*  ( U C -- LO HI )  = U*A + C
        pop     cx
        pop     ax
        mul     di
        add     ax,cx
        adc     dx,0
        push    ax
        push    dx
        NEXT

        align   2
P_DEPTH:
        mov     ax,SP0
        sub     ax,sp
        shr     ax,1
        push    ax
        NEXT

        align   2
P_UMDIVMOD:     ; UM/MOD ( LO HI -- QUOT REM ) ДЕЛИТЕЛ В A
        pop     dx
        pop     ax
        cmp     dx,di           ; препълване или деление на 0 -> -1 -1
        jae     .ovf            ; (DIV на 8086 би извикал INT 0)
        div     di
        push    ax
        push    dx
        NEXT
.ovf:   mov     ax,-1
        push    ax
        push    ax
        NEXT

        align   2
P_SWAP:
        pop     ax
        pop     bx
        push    ax
        push    bx
        NEXT

        align   2
P_MEMCPY:      ; CMOVE ( SRC DST LEN -- )   A СОЧИ КРАЯ НА DEST
        pop     cx
        pop     di
        pop     ax
        push    si
        mov     si,ax
        rep     movsb
        pop     si
        NEXT

        align   2
P_MEMCPYM:     ; CMOVE> ( SRC END LEN -- )  копира в [END-LEN,END) отгоре надолу
        pop     cx
        pop     di
        pop     ax
        sub     di,cx           ; A СОЧИ НАЧАЛОТО НА DEST
        push    si
        mov     si,ax
        jcxz    .done
        push    di
        add     si,cx
        dec     si
        add     di,cx
        dec     di
        std
        rep     movsb
        cld
        pop     di
.done:  pop     si
        NEXT

        align   2
P_RDECR:        ; R-1
        dec     word [bp]
        NEXT

        align   2
P_NEXTDEA:    ; >DEA  (AR) -- (AR)    ДЪЛЖИНА НА ИМЕ <= 252
        mov     al,[di]
        or      al,al
        jz      .end
        xor     ah,ah
        add     di,ax
        add     di,3
.end:   NEXT

        align   2
N_EQU:      ; =
    dw  N_SUB, P_RETCODE+1
P_ZEQ:      ; 0=
        pop     ax
        cmp     ax,1            ; CF=1 само при AX=0
        sbb     ax,ax
        push    ax
        NEXT

        align   2
P_ZERO:     ; 0
        xor     ax,ax
        push    ax
        NEXT

        align   2
P_MONE:     ; -1
        mov     ax,-1
        push    ax
        NEXT

        align   2
N_LESS:      ; <
    dw  N_SUB, P_RETCODE+1
P_ZLESS:          ; 0<
        pop     ax
        cwd
        push    dx
        NEXT

        align   2
P_PARS:  ; (PARS  ( CH ADR LEN -- ADR' TLEN LEFT )   A СОЧИ СЛЕД РАЗДЕЛИТЕЛЯ
        pop     cx              ; LEN <- LTIB (ОСТАТЪЧНА ДЪЛЖИНА)
        pop     di              ; AR  <- ETIB-LTIB
        pop     dx              ; DL  <- ЗНАК-РАЗДЕЛИТЕЛ
.skip:  jcxz    .start          ; ПРОСКАЧАМЕ РАЗДЕЛИТЕЛИТЕ
        cmp     [di],dl
        jne     .start
        inc     di
        dec     cx
        jmp     short .skip
.start: push    di              ; НАЧАЛО НА ТОКЕНА
        xor     bx,bx           ; НАТРУПАНА ДЪЛЖИНА
.tok:   jcxz    .fin
        mov     al,[di]
        inc     di
        dec     cx
        cmp     al,dl
        je      .fin
        inc     bx
        jmp     short .tok
.fin:   push    bx              ; ДЪЛЖИНА НА НИЗА
        push    cx              ; ОСТАВАЩИ БАЙТОВЕ
        NEXT

; ПРИМИТИВ: MAKE  ( ОТКЪДЕ КОЛКО ( ДО 254 ) КЪДЕ -- КЪДЕ )  + '`' СЛЕД НИЗА
        align   2
P_MAKE:     ; S>"
        pop     bx
        pop     cx
        pop     ax
        mov     [bx],cl
        xor     ch,ch
        push    si
        push    di
        mov     si,ax
        lea     di,[bx+1]
        rep     movsb
        mov     byte [di],'`'
        pop     di
        pop     si
        push    bx
        NEXT

        align 2
P_DECBYTE:      ; C-1 НА АДРЕСА ВЪВ ВЪРХА НА R
        mov     bx,[bp]
        dec     byte [bx]
        NEXT

        align   2
P_INCBYTE:      ; C+1 НА АДРЕСА ВЪВ ВЪРХА НА R
        mov     bx,[bp]
        inc     byte [bx]
        NEXT

; ---------------------------------------------------------------------
; ВХОД/ИЗХОД (DOS)  - НОВИ ЗА 8086
; ---------------------------------------------------------------------
        align   2
P_EMIT:         ; EMIT ( CH -- )
        pop     dx
        mov     ah,2
        int     21h
        NEXT

        align   2
P_TYPE:         ; TYPE ( ADR LEN -- )
        pop     cx
        pop     bx
        jcxz    .done
.lp:    mov     dl,[bx]
        inc     bx
        mov     ah,2
        int     21h
        loop    .lp
.done:  NEXT

        align   2
P_ACCEPT:       ; ACCEPT ( ADR MAX -- ADR LEN )
        pop     cx
        pop     bx
        push    bx
        cmp     cx,254
        jbe     .ok
        mov     cx,254
.ok:    inc     cx              ; DOS брои и CR
        mov     [KBUF],cl
        mov     dx,KBUF
        mov     ah,0Ah
        int     21h
        mov     dl,10           ; LF след ехото на CR
        mov     ah,2
        int     21h
        mov     cl,[KBUF+1]
        xor     ch,ch
        push    si
        push    di
        mov     si,KBUF+2
        mov     di,bx
        mov     ax,cx
        rep     movsb
        pop     di
        pop     si
        push    ax
        NEXT

; =====================================================================
; ПРОМЕНЛИВИ
; =====================================================================
        align   2
N_XLTIB:      ; (GET/SET METHOD)
  dw N_LTIB, N_EX
N_TOLTIB:     ; (SET METHOD)
  dw N_TOVAL
N_LTIB:       ; (GET METHOD) ДЪЛЖИНА НА TIB
  dw N_CNST, 0

N_TOETIB:     ; (SET METHOD)
  dw N_TOVAL
N_ETIB:       ; (GET METHOD) КРАЙ НА TIB
  dw N_CNST, TIB

N_XDICT:
  dw N_DICT,N_EX
N_TODICT:
  dw N_TOVAL
N_DICT:     ; НАЧАЛО НА РЕЧНИКА
  dw N_CNST,DICT0

N_XNUMPTR:
  dw N_NUMPTR,N_EX
N_TONUMPTR:
  dw N_TOVAL
N_NUMPTR:
  dw N_CNST,FINAL

N_GETCHAR:
  dw  N_XNUMPTR   ; fall-thru без ; -> направо в C@+
N_C_P:            ; C@+
  dw  P_PUSH+1, P_CRFETCHP+1, P_POP+1, P_RET+1

N_TONUMBASE:    ; (SET METHOD)
  dw  N_TOVAL
N_NUMBASE:      ; КОНСТАНТА (НАЧАЛНА СТОЙНОСТ 10)
  dw  N_CNST, 10

N_XDP:      ;  ИГРАЕ РОЛЯТА НА ОБВИВКА
  dw N_DP
  ; SOME INITIALIZAION ABOVE
  dw N_EX
  ; SOME FINALIZAION AFTER
N_TODP:
  dw N_TOVAL
N_DP:         ; КРАЙ НА КОДА
  dw N_CNST, _END_CODE

N_ERRV:
  dw  N_DEFER, N_ERRMSG     ; 8086: ПЕЧАТА "ТОКЕН?" (НА 6502 БЕШЕ N_DROP)
N_ACCEPT:
  dw  N_DEFER, P_ACCEPT+1   ; 8086: DOS (НА 6502 БЕШЕ N_NOP)
N_OK:
  dw  N_DEFER, N_NOP
N_EMIT:
  dw  N_DEFER, P_EMIT+1     ; 8086: DOS (НА 6502 БЕШЕ N_DROP)

N_ERRMSG:   ; ( LSTR -- )  ПЕЧАТА ПОСЛЕДНИЯ ТОКЕН (В DP) И СЪОБЩЕНИЕТО
  dw  N_DP, N_COUNT, P_TYPE+1, N_COUNT, P_TYPE+1, P_RET+1

N_TOFIND:
  dw  N_SETPOINT        ; (STPNT  - SET METHOD
N_FOUND:
  dw  N_DOPOINT         ; (GTPNT  - GET METHOD
  dw  0   ; PENDING INITIALIZATION

N_TOINIT:
  dw  N_SETPOINT        ; (STPNT  - SET METHOD
N_INITED:
  dw  N_DOPOINT         ; (GTPNT  - GET METHOD
  dw  N_ONSTART       ; MUST BE INITIALIZATED

; =====================================================================
; ДОБАВЕНИ ПРИМИТИВИ
; =====================================================================
N_DUPC_:      ; DUPC@
  dw  P_DUP+1
N_C_:         ; C@
  dw  P_PUSH+1,P_CRFETCHP+1,P_RDROPX+1
N_COUNT:      ; COUNT
  dw  P_PUSH+1,P_CRFETCHP+1,P_XR+1,P_POP+1,P_RET+1
N_EX:         ; EX
  dw P_POP+1,P_XR+1
N_EXECUTE:    ; EXECUTE
  dw  P_PUSH+1,P_RET+1

N_MROT:       ; -ROT
  dw  N_ROT
N_ROT:        ; ROT
  dw  P_PUSH+1,P_SWAP+1,P_POP+1,P_SWAP+1,P_RET+1
N_ASTORE:     ; A!
  dw  P_PUSH+1,P_XA+1,P_RDROPX+1
N_AFETCH:     ; A@
  dw  P_XA+1,P_I+1,P_XA+1,P_RET+1
N_NEG:          ; NEG
  dw  P_DEC+1,P_NOT+1,P_RET+1
N_NAND:           ; NAND
  dw  P_NAND+1
N_NOP:            ; NOP
  dw  P_RET+1

N_SUBLIT:
  dw  P_RFETCHP+1
N_SUB:            ; -
  dw  N_NEG,P_P2DIV+1,P_DROPX+1

N_2MUL:           ; 2*
  dw  P_DUP+1
N_ADD:            ; +
  dw  P_P2DIV+1
N_DROP:           ; DROP
  dw  P_DROPX+1

N_2DIV:           ; 2/
  dw  P_ZERO+1
N_AVG:            ; AVG
  dw  P_P2DIV+1, P_NIP+1, P_RET+1

N_WARY:           ; PRIMITIVE  WORD ARRAY (  INDEX -- ADDRESS )
  dw  N_2MUL
N_BARY:           ; PRIMITIVE  BYTE ARRAY (  INDEX -- ADDRESS )
  dw  P_POP+1,P_JMP+1,N_ADD

N_SKIP?:
  dw  P_DUP+1, P_ZEQ+1, P_IF+1, N_NOP, P_RFETCHP+1
N_DROP2:
  dw  P_NAND+1,P_DROPX+1

N_TIMES:          ; ( XT-ADR (ЧЕТЕН)  CNT -- )  -  ИЗПЪЛНЯВА XT  CNT ПЪТИ
  dw P_PUSH+1,P_XR+1
N_xTIMES:
  dw P_FOR+1,__LP2
__LP1:  dw P_J+1,N_EXECUTE
__LP2:  dw P_NEXT+1,__LP1,P_RDROPX+1

N_MUMUL:
  dw P_AST+1,P_ZERO+1,P_UMMUL+1,P_RET+1
N_UMDIVMOD:
  dw P_AST+1,P_ZERO+1,P_UMDIVMOD+1,P_RET+1

N_MULAN:     ; A* ( U B -- U*A B )
  dw  N_XEP
N_MULA:     ; A* ( U -- A*U )
  dw  P_ZERO+1,P_UMMUL+1,P_DROPX+1

N_COMPILE:      ; COMPILE
  dw  P_RFETCHP+1
N_COMMA:      ; ,
  dw  N_XDP
N_STP:        ; !+
  dw  P_PUSH+1,P_RSTOREP+1,P_POP+1,P_RET+1

N_COMMAB:      ; C,
  dw  N_XDP
N_STPB:        ; C!+
  dw  P_PUSH+1,P_CRSTOREP+1,P_POP+1,P_RET+1

N_XTDICT:
  dw N_XDICT
N_STM:        ; !-
  dw P_PUSH+1,P_WBB+1,P_CRSTM+1,P_CRSTM+1,P_POP+1,P_RET+1

N_CSTM:       ; C!-
  dw P_PUSH+1,P_CRSTM+1,P_POP+1,P_RET+1

; =====================================================================
; ПРЕВОД НА ДУМАТА EVAL
; : EVAL DUP TOLTIB + TOETIB BEGIN TOKEN DUP C@ (IF N_DROP FOUND OPER @EXEC AGAIN ;
; =====================================================================
N_EVAL:
    dw  P_DUP+1             ; DUP - дублираме началото на TIB
    dw  N_TOLTIB            ; TOLTIB - записваме в LTIB
    dw  N_ADD               ; + - събираме с дължината
    dw  N_TOETIB            ; TOETIB - установяваме ETIB
__EVAL:                     ; BEGIN
    dw  N_TOKEN             ; TOKEN - взимаме следващия токен
    dw  N_DUPC_             ; DUP C@ - четем байта (дължина/символ)
    dw  P_IF+1,N_DROP       ; 0 ИЗХОД ОТ EVAL
    dw  N_FOUND             ; FOUND - търсим думата в речника
    dw  N_OPER              ; OPER - адреса на РЕЖИМА ЗА РЕЗУЛТАТА ОТ ТЪРСЕНЕТО
    dw  N__EXEC             ; @EXEC - четем съдържанието И го изпълняваме
    dw  P_JMP+1, __EVAL     ; AGAIN - повтаряме цикъла

N_OPER:
  dw  N_WARY,N_GETNUM, N__EXEC, N_GETNUMC, N__COMMA

N_COLON:      ; : - START OF WORD DEFINITION (OR FALL-THRU)
  dw  N_DPENTRY
N_RPAR:       ; >,  - COMPILER
  dw  N_TOFIND
  dw  N_FINDC, N_SKIP?, P_RET+1,  N_FINDZ1   ; ИЗХОД ПРИ НАМЕРЕНА "ИМЕ`"
N_2P:
  dw  N__ADDRET,2

N_FINDC:    ;  ( LSTR @AFTER(DICT) )
  dw  P_DUP+1, P_PUSH+1, P_INCBYTE+1, N_FINDZ1, P_DECBYTE+1, P_RDROPX+1

N_STR:    ; STR   ( A -- A+2 W)
  dw  P_PUSH+1, P_RFETCHP+1, P_XR+1, P_POP+1, P_RET+1

N_SEMICOLON:  ; ; - END OF WORD DEFINITION
  dw  N_COMPILE,P_RET+1
N_LPAR:       ; ,< - INTERPRETTER
  dw  N_TOFIND  ; ( LSTR DICT )
N_FIND:         ; FIND
  dw N_DICT, P_AST+1, N_FINDZ2, P_RET+1

; =====================================================================
; P_FINDZ: Търсене в речник със залепени хедъри и динамична стъпка
;   ВХОД:  TOS = адрес на търсения низ, A = стартов адрес на речника
;   ИЗХОД: при успех  [ АДРЕС ТОКЕН, 1 ] , A сочи токена
;          при неуспех [ АДРЕС ЦЕЛ, 0 ]
; =====================================================================
N_FINDZ1:
  dw  N_DICT, P_AST+1, P_NEXTDEA+1
N_FINDZ2:
  dw  P_RETCODE+1
        pop     bx              ; BX = ЦЕЛ (LSTR)
.loop:  mov     al,[di]
        or      al,al
        jz      .notfound       ; ДЪЛЖИНА 0 -> КРАЙ НА РЕЧНИКА
        cmp     al,[bx]
        jne     .next           ; РАЗЛИЧНИ ДЪЛЖИНИ
        mov     cl,al
        xor     ch,ch
        push    si
        push    di
        lea     si,[bx+1]
        inc     di
        repe    cmpsb
        pop     di
        pop     si
        je      .found
.next:  mov     al,[di]         ; СТЪПКА L+3
        xor     ah,ah
        add     di,ax
        add     di,3
        jmp     short .loop
.found: mov     al,[di]         ; A -> ТОКЕН (L+1)
        xor     ah,ah
        inc     ax
        add     di,ax
        push    di
        mov     ax,1
        push    ax
        NEXT
.notfound:
        push    bx
        xor     ax,ax
        push    ax
        NEXT

        align   2
N_PARSE:    ; ( CH -- ADR LEN )
  dw  N_ETIB,N_LTIB,N_SUB           ; ETIB - LTIB (ADDRESS)
  dw  N_XLTIB,P_PARS+1,P_RET+1

N_XEP:
  dw  P_XR+1,N_EXECUTE,P_POP+1,P_RET+1

N_TOKEN?:
  dw  N_RHOOK,N_XTOK_Q ; ZERO_LEN CHECK
N_TOKEN:    ; TOKEN ( -- ADR  )
  dw N_LIT,' '
N_WORD:     ; WORD ( CH -- ADR  )
  dw N_PARSE
N_DPSTR:   ; S>DP"  ( ADR LEN -- DP )
  dw N_DP
N_MAKESTR:  ; S>"  ( ADR LEN DST -- DST )
  dw  P_MAKE+1,P_RET+1

N_DUP_INR: ; (DUP<=.<? IN RANGE  - DW A ; DW B ; AFTER ( N -- N (N A B WITHIN))
  dw  P_DUP+1
N_INRANGE: ; (<=.<?   - DW DW AFTER
  dw  P_RFETCHP+1, P_RFETCHP+1
N_WITHIN:       ; ( x lo hi -- flag )
  dw P_OVER+1, N_SUB, P_PUSH+1,N_SUB,P_POP+1
N_ULESS:        ; U< ( u1 u2 -- flag )
  dw P_SWAP+1, P_NOT+1,P_P2DIV+1,P_NIP+1,P_ZLESS+1, P_RET+1

N_ANDLIT:
  dw  P_RFETCHP+1
N_AND:
  dw  P_NAND+1, P_NOT+1, P_RET+1

N_TODIG:        ; >DIG ( char -- num -1 | ch 0 )
    dw  N_DUP_INR, 30h, 3Ah, P_IF+1, _TODIG_ALPHA
    dw  N_SUBLIT, 30h, P_JMP+1, _TODIG_CHECK
_TODIG_ALPHA:
    dw  N_LIT, 0DFh, N_AND           ; малки букви -> главни ('A'..'Z')
    dw  N_DUP_INR, 'A', 'Z'+1, P_IF+1, N_EXPROC ; НЕ ('A'..'Z') -> грешка
    dw  N_SUBLIT, 37h           ; 'A' (41h) -> 10 (0Ah)
_TODIG_CHECK:
    dw  P_DUP+1, N_NUMBASE, N_ULESS, P_RET+1

N_EXIT_GETNUM:  ; EXIT_GETNUM ( ... acc ch -- acc len_left )
  dw P_DROP+1, P_POP+1, P_INC+1, P_RET+1

N_COMPLIT:
  dw  N_RHOOK,N_COMMA   ;         ; CHK FOR SUCCSESS
  dw  N_COMPILE, N_LIT, P_RET+1
N_GETNUMC:       ; GETNUM ( adr_lstr -- )  - COMPILE NUM LITERAL
  dw  N_RHOOK,N_COMPLIT   ;         ; CHK FOR SUCCSESS
N_GETNUM:       ; GETNUM ( adr_lstr -- num)
  dw  N_RHOOK,N_ABORT_Q   ;         ; CHK FOR SUCCSESS
N_GETNUMZ:      ; GETNUMZ ( adr_lstr -- num len_left )
  dw N_TONUMPTR, P_ZERO+1, N_GETCHAR, N_NUMBASE, P_AST+1, P_FOR+1, _GETNUM2
_GETNUM1:
  dw N_GETCHAR, N_TODIG, P_IF+1, N_EXIT_GETNUM
  dw N_MULAN, N_ADD
_GETNUM2:
  dw P_NEXT+1, _GETNUM1
N_EXPROC:       ; EXPROC ( -- 0 )
N_ERR_DIG:      ; ERR_DIG ( -- 0 )
  dw P_ZERO+1, P_RET+1

N_SKIPSTR:      ; ( R: RETA2 RETA1 -- RETA2 R: ALIGNED(RETA2+STR) RETA1 )
  dw P_POP+1, P_POP+1, P_DUP+1, N_COUNT, N_ADD
  dw P_DUP+1, P_ODD+1, N_ADD, P_PUSH+1, P_PUSH+1, P_XR+1, P_RET+1

N_XTOK_Q:       ; XTOC? ( LSTR -- LSTR )
  dw N_DUPC_
N_ABORT_QZ:     ; ABORT?Z ( num -- flag ) ; <>0 - грешка
  dw P_ZEQ+1
N_ABORT_Q:      ; ABORT? ( num -- ) ; 0 - не е грешка
  dw  N_ERRDOT
  db  3,'?',13,10
  dw  P_RET+1

N_ERRDOT:
  dw N_SKIPSTR, P_SWAP+1
  dw P_IF+1, N_DROP, N_ERRV, P_INIT+1   ; ABORT

N_CODECOM:
  dw  N_RHOOK, N_COMMA
N_DPENTRY:
  dw N_DP
N_ENTRY:        ; =: ( xt -- ) ; PUSH ENTRY TO DICTIONARY
  dw N_TOKEN?, P_SWAP+1, P_PUSH+1, N_DUPC_, P_INC+1, P_POP+1
  dw N_XDICT, N_STM     ; PUSH TOKEN
N_PUSHSTR:              ; PUSHSTR ( src len dest -- dest' )
  dw P_SWAP+1, P_MEMCPYM+1, N_AFETCH, P_RET+1

N_DICTPUSH:
  dw N_STR, N_XDICT, N_PUSHSTR, P_RET+1

N_ONSTART:
  dw  N_DP, N_DICTPUSH, N_NUMPTR, N_STR, N_TOINIT
  dw  N_LIT, TIB, N_LIT, TIBLEN, N_ACCEPT, N_LIT, ' ', N_EMIT, P_RET+1

N__COMMA:
  dw  N_FETCH, N_COMMA, P_RET+1

; =====================================================================
; СТАРТ / (ABORT
; =====================================================================
        align   2
P_INIT:               ; (ABORT
        cld
        mov     ax,cs
        mov     ds,ax
        mov     es,ax
        mov     ss,ax           ; следващата инструкция е защитена от прекъсване
        mov     sp,SP0
        mov     bp,RS0
        mov     si,_BOOT
        NEXT

        align   2
_BOOT:
    dw  N_LPAR    ; TO INTERPRET
    dw  N_LIT, 10, N_TONUMBASE  ; BASE := 10
_MAIN:
    dw  N_INITED    ; N_ONSTART  / LINEIN
    dw  N_EVAL, N_OK, P_JMP+1, _MAIN

; =====================================================================
; ПРИМЕРЕН FORTH КОД
; =====================================================================
_END_CODE:
  dw  FINAL-2-_END_CODE
  db  2,"=:"
  dw  N_ENTRY
  db  0

        align   2
FINAL:
  ; TEXT FOR PARSING
  dw  FREEMEM-FINAL-2   ; РАЗМЕР НА ТЕКСТА
  db " 2 =: +   4 =: -   6 =: AND"
FREEMEM:
