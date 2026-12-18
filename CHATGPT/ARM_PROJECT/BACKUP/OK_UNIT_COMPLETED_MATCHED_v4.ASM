; OK_UNIT - ОБНОВЕН ; ARM_UNIT.ASM

; 16.3.1996 arm_unit   улеснения за връзка с Паскал-юнита
;
; добавени - share_arch,  share_archive
;
; добавени - count_bits,  arm_flags
;

unitable:
  DW    get_status      ; 247D  8B 20 ; 0  16
  DW    assignarchive   ; 247F  F2 24
  DW    assignarch      ; 2481  ED 24
  DW    make_dsc        ; 2483  B3 27
  DW    file_num?       ; 2485  C2 27
  DW    all_files_info  ; 2487  E4 27 ; 5  21
  DW    readelm         ; 2489  08 28
  DW    writelm         ; 248B  F8 27
  DW    byte_scan       ; 248D  C1 26
  DW    word_scan       ; 248F  D3 26
  DW    byte_fill       ; 2491  DE 26 ; 10  26
  DW    word_fill       ; 2493  68 27
  DW    getlen1         ; 2495  16 25
  DW    setlen1         ; 2497  15 25
  DW    movemem_dn      ; 2499  3D 27
  DW    movemem_up      ; 249B  48 27 ; 15  31
  DW    swapmem         ; 249D  01 27 ; 16 32
  DW    compare_mem     ; 249F  1E 27
  DW    defdom1         ; 24A1  26 28
  DW    mergedomf       ; 24A3  51 28
  DW    upcase_it       ; 24A5  35 27 ; 20  36
  DW    defdom2         ; 24A7  3B 28 ; with parametters
  DW    insrtelm        ; 24A9  F5 27
  DW    share_archive   ; 24AB  F1 24 ; 23
  DW    share_arch      ; 24AD  EC 24
  DW    count_bits      ; 24AF  5E 27 ; 25   41
  DW    ArM_Flags       ; 24B1  B3 24 ; 26

Arm_Flags:
  MOV   DI,SP             ; 24B3  8B FC
  PUSHF                   ; 24B5  9C
  CLI                     ; 24B6  FA
  LES   AX,SS:[DI+04h]    ; 24B7  36 C4 45 04
  XOR   WORD PTR CS:[014Ah],AX ; 24BB  2E 31 06 4A 01
  MOV   AX,ES             ; 24C0  8C C0
  XOR   WORD PTR CS:[014Ch],AX ; 24C2  2E 31 06 4C 01
  LES   AX,CS:[014Ah]     ; 24C7  2E C4 06 4A 01
  MOV   DX,ES             ; 24CC  8C C2
  POPF                    ; 24CE  9D
  RETF  4                 ; 24CF  CA 04 00



; преброяване на битовете в единица в област от паметта
;
;     ds:si  адрес на буфер
;     cx     размер на буфера в байтове
;     dx:di  брояч преди повикване
;
;     dx:ax  брояча след повикване
count_free:
  SHR   CX,1          ; 24D2  D1 E9
  JNC   cnt_lp        ; 24D4  73 05
  LODSB               ; 24D6  AC
  XOR   AH,AH         ; 24D7  32 E4
  INC   CX            ; 24D9  41
  DB    03Ch          ; 24DA  3C   /  CMP AL,0ADh ; cmp al,#

cnt_lp:
  LODSW               ; 24DB  AD
cnt_lp2:
  SHR   AX,1          ; 24DC  D1 E8
  JC    cnt_lp1       ; 24DE  72 06
  JNE   cnt_lp2       ; 24E0  75 FA
  LOOP  cnt_lp        ; 24E2  E2 F7
  XCHG  AX,DI         ; 24E4  97
  RET                 ; 24E5  C3

cnt_lp1:  ; БРОЕНЕ
  INC   DI            ; 24E6  47
  JNZ   cnt_lp2       ; 24E7  75 F3
  INC   DX            ; 24E9  42
  JMP   SHORT cnt_lp2 ; 24EA  EB F0


share_arch:
  STC                 ; 24EC  F9

assignarch:
  POP   CX            ; 24ED  59
  POP   DX            ; 24EE  5A
  JMP   SHORT arch_func ; 24EF  EB 0A


share_archive:
  STC                 ; 24F1  F9

assignarchive:
  POP   CX            ; 24F2  59
  POP   DX            ; 24F3  5A
  POP   BX            ; 24F4  5B ; descr addr
  POP   ES            ; 24F5  07
  LES   DI,ES:[BX]    ; 24F6  26 C4 3F ; file label
  PUSH  ES            ; 24F9  06
  PUSH  DI            ; 24FA  57

arch_func:
  MOV   BX,BP         ; 24FB  8B DD
  MOV   BP,SP         ; 24FD  8B EC
  LES   DI,[BP+04h]   ; 24FF  C4 7E 04 ; file_name pointer - Pascal
  INC   WORD PTR [BP+04h] ; 2502  FF 46 04 ; first char
  MOV   BP,BX         ; 2505  8B EB
  MOV   BX,0000h      ; 2507  BB 00 00 ; bh := 0
  RCL   BX,1          ; 250A  D1 D3 ; BL := share_flag
  PUSH  BX            ; 250C  53
  MOV   BL,ES:[DI]    ; 250D  26 8A 1D
  PUSH  BX            ; 2510  53
  MOV   AL,03h        ; 2511  B0 03
  JMP   SHORT do_arm  ; 2513  EB 5C

setlen1:
  DB    0B9h          ; 2515  B9   /  MOV CX,0C933h

getlen1:
  XOR   CX,CX         ; 2516  33 C9
  POP   DI            ; 2518  5F
  POP   DX            ; 2519  5A
  OR    CX,CX         ; 251A  0B C9
  JNZ   setlength     ; 251C  75 04
  DEC   CX            ; 251E  49
  MOV   ES,CX         ; 251F  8E C1
  DB    03Dh          ; 2521  3D   /  CMP AX,0759h

setlength:
  POP   CX            ; 2522  59
  POP   ES            ; 2523  07
  MOV   BX,SP         ; 2524  8B DC
  PUSH  DX            ; 2526  52 ; return address
  PUSH  DI            ; 2527  57
  MOV   AL,0Fh        ; 2528  B0 0F
  PUSH  SS            ; 252A  16 ; descr addr
  PUSH  BX            ; 252B  53
  SUB   SP,4          ; 252C  83 EC 04 ; place reserved for unused parametter
  PUSH  ES            ; 252F  06 ; new length
  PUSH  CX            ; 2530  51
  PUSH  CS            ; 2531  0E
  CALL  intro         ; 2532  E8 3E 00
  RETF  0Ch           ; 2535  CA 0C 00


unit_funcs:
  MOV   AH,CS:[2885h] ; 2538  2E 8A 26 85 28

unit_funcz:
  XOR   BH,BH         ; 253D  32 FF
  SUB   AL,10h        ; 253F  2C 10
  JB    uni_prevn     ; 2541  72 1E
  MOV   BL,AL         ; 2543  8A D8
  SHL   BX,1          ; 2545  D1 E3
  JMP   WORD PTR CS:[BX+247Dh] ; 2547  2E FF A7 7D 24


??????????????????????????

param_pr_nx:
  MOV   DI,SP         ; 254C  8B FC
  XCHG  AL,BL         ; 254E  86 C3
  TEST  AL,04h        ; 2550  A8 04 ; element function
  JNE   pr_nx2        ; 2552  75 02 ; yes
  PUSH  DX            ; 2554  52    ; duplicate return
  PUSH  CX            ; 2555  51    ; address if domain functions
pr_nx2:
  PUSH  DX            ; 2556  52    ; push return address
  PUSH  CX            ; 2557  51
  PUSH  SS            ; 2558  16    ; descriptor address of the domain/element
  PUSH  DI            ; 2559  57
  PUSH  CS            ; 255A  0E    ; extend to far pointer
  CALL  unit_funcz    ; 255B  E8 DF FF
  RETF  0Ch           ; 255E  CA 0C 00

uni_prevn:
  MOV   BL,07h        ; 2561  B3 07
  AND   BL,AL         ; 2563  22 D8
  TEST  AL,08h        ; 2565  A8 08
  POP   CX            ; 2567  59
  POP   DX            ; 2568  5A
  JNE   param_pr_nx   ; 2569  75 E1
  MOV   AL,0Bh        ; 256B  B0 0B
  PUSH  BX            ; 256D  53    ; NUMBER OF SUBFUNCTION - prev/next/domain/el
  SUB   SP,6          ; 256E  83 EC 06

do_arm:
  PUSH  DX            ; 2571  52
  PUSH  CX            ; 2572  51

intro:                  ; MAIN ENTRY POINT
  CLI                  ; 2573  FA
  PUSH  DS             ; 2574  1E
  PUSH  BP             ; 2575  55
  MOV   CX,CS          ; 2576  8C C9
  MOV   DS,CX          ; 2578  8E D9
  OR    AH,AH          ; 257A  0A E4 ; REENTRY FLAG CHK ?
  JE    arm_self       ; 257C  74 09

  CALL  busy           ; 257E  E8 F6 00 ; loop until busy
  MOV   error_ptr,offset errors_addr ; 2581  C7 06 32 01 60 00

arm_self:
  LES   DI,pd error_ptr ; 2587  C4 3E 32 01
  XOR   AH,AH          ; 258B  32 E4 ; NO ERRORS FLAG
  MOV   BX,AX          ; 258D  8B D8
  MOV   AL,AH          ; 258F  8A C4
  CLD                  ; 2591  FC
  STOSW                ; 2592  AB
  STOSW                ; 2593  AB
  XCHG  AX,CX          ; 2594  91
  MOV   error_ptr,DI   ; 2595  89 3E 32 01
  MOV   DX,0           ; 2599  BA 00 00
                         ; stack_seg = $-2
  MOV   CX,SS          ; 259C  8C D1
  CMP   SP,stack_gap   ; 259E  81 FC 00 01
  JB    stack_err      ; 25A2  72 05
  CMP   BL,tablen/2    ; 25A4  80 FB 1C
  JB    ok_fnum        ; 25A7  72 06

stack_err:
  MOV   BX,0FFFFh      ; 25A9  BB FF FF
  JNB   ok_fnum        ; 25AC  73 01
  DEC   BX             ; 25AE  4B

ok_fnum:
  ADD   BX,BX          ; 25AF  03 DB
  CMP   DX,CX          ; 25B1  3B D1
  JNE   adj_ss         ; 25B3  75 2E

  MOV   BP,SP          ; 25B5  8B EC
  STI                  ; 25B7  FB
  CALL  WORD PTR CS:[BX+1B8Ah] ; 25B8  FF 97 8A 1B
  CALL  ex_intro       ; 25BC  E8 05 00 ; prepare to EXIT ARM
  POP   BP             ; 25BF  5D
  POP   DS             ; 25C0  1F
  RETF  0Ch            ; 25C1  CA 0C 00

ex_intro:               ; EXIT ARM
  MOV   DI,error_ptr   ; 25C4  8B 3E 32 01
  LEA   DI,[DI-4]      ; 25C8  8D 7D FC
  CMP   WORD PTR [DI],1 ; 25CB  83 3D 01
  JC    no_er_intro    ; 25CE  72 0B
  PUSH  WORD PTR [DI]  ; 25D0  FF 35
  PUSH  WORD PTR [DI+2] ; 25D2  FF 75 02
  POP   WORD PTR [DI-2] ; 25D5  8F 45 FE
  POP   WORD PTR [DI-4] ; 25D8  8F 45 FC
no_er_intro:
  MOV   error_ptr,DI   ; 25DB  89 3E 32 01
  MOV   DI,[DI]        ; 25DF  8B 3D
  CMC                  ; 25E1  F5
  RET                  ; 25E2  C3



; --- ВЪЗСТАНОВЕН ТЕКСТ ОТ ARM_UNIT.ASM: adj_ss .. scan_pars ---
adj_ss:
     xor     di,di   ; 25E3  33 FF
     mov     ds,di   ; 25E5  8E DF
     mov     bp,cs   ; 25E7  8C CD
     xchg    bp,[92h+di]   ; 25E9  87 AD 92 00
     push    bp   ; 25ED  55
     mov     bp,offset int24_handl   ; 25EE  BD 83 26
     xchg    bp,[90h+di]   ; 25F1  87 AD 90 00
     push    bp   ; 25F5  55
     mov     bp,cs   ; 25F6  8C CD
     xchg    bp,[8eh+di]   ; 25F8  87 AD 8E 00
     push    bp   ; 25FC  55
     mov     bp,offset ign_break   ; 25FD  BD 96 26
     xchg    bp,[8ch+di]   ; 2600  87 AD 8C 00
     push    bp   ; 2604  55
     mov     di,sp   ; 2605  8B FC
     mov     ds,cx   ; 2607  8E D9

     mov     pw cs:old_ss,ss   ; 2609  2E 8C 16 35 26
     mov     pw cs:old_sp,di   ; 260E  2E 89 3E 3A 26
     mov     ss,dx   ; 2613  8E D2
     mov     sp,stack_size   ; 2615  BC 00 09
stack_offs   = $-2
     sti   ; 2618  FB
                ; копиране на параметрите
                ; в собствения стек
     les     cx,[di].dword1+8   ; 2619  C4 4D 18
     push    es   ; 261C  06
     push    cx   ; 261D  51
     les     cx,[di].dword2+8   ; 261E  C4 4D 14
     push    es   ; 2621  06
     push    cx   ; 2622  51
     les     cx,[di].dword3+8   ; 2623  C4 4D 10
     push    es   ; 2626  06
     push    cx   ; 2627  51
     mov     ds,ax   ; 2628  8E D8
     sub     sp,dword3   ; 262A  83 EC 08
     mov     bp,sp   ; 262D  8B EC

     call    pw table[bx]   ; 262F  FF 97 8A 1B

     cli   ; 2633  FA
     mov     di,0   ; 2634  BF 00 00
old_ss       = $-2
     mov     ss,di   ; 2637  8E D7
     mov     sp,0   ; 2639  BC 00 00
old_sp       = $-2
     mov     bp,ds   ; 263C  8C DD
     xor     di,di   ; 263E  33 FF
     mov     ds,di   ; 2640  8E DF
     pop     [8ch+di]   ; 2642  8F 85 8C 00
     pop     [8eh+di]   ;int 23h vector   restore   ; 2646  8F 85 8E 00
     pop     [90h+di]   ; 264A  8F 85 90 00
     pop     [92h+di]   ;int 24h vector   restore   ; 264E  8F 85 92 00
     mov     ds,bp   ; 2652  8E DD
     sti   ; 2654  FB
     test    pb pid+1,0ffh   ; 2655  F6 06 37 01 FF
     jz      ex_i   ; 265A  74 0E
     push    bx   ; 265C  53
     push    ax   ; 265D  50
     xor     bx,bx   ; 265E  33 DB
     xchg    pid,bx     ; ds = cs   ; 2660  87 1E 36 01
     mov     ah,50h   ; 2664  B4 50
     int     21h   ; 2666  CD 21
     pop     ax   ; 2668  58
     pop     bx   ; 2669  5B
ex_i:
     call    ex_intro   ; prepare to EXIT ARM   ; 266A  E8 57 FF

     dec     pw cs:semafor      ; semafor is open   ; 266D  2E FF 0E 30 01

     pop     bp   ; 2672  5D
     pop     ds   ; 2673  1F
     retf    12   ; 2674  CA 0C 00

busy:
     push    cx   ; 2677  51
     xor     cx,cx   ; 2678  33 C9
busy_loop:
     xchg    cx,cs:semafor   ; 267A  2E 87 0E 30 01
     jcxz    busy_loop  ; loop until semafor is busy   ; 267F  E3 F9
     pop     cx   ; 2681  59
     ret   ; 2682  C3

int24_handl:
     add     sp,8   ; 2683  83 C4 08
     mov     ax,di   ; 2686  8B C7
     mov     bp,sp   ; 2688  8B EC
     or      pb [bp+20],1  ; set carry   ; 268A  80 4E 14 01

     pop     bx   ; 268E  5B
     pop     cx   ; 268F  59
     pop     dx   ; 2690  5A
     pop     si   ; 2691  5E
     pop     di   ; 2692  5F
     pop     bp   ; 2693  5D
     pop     ds   ; 2694  1F
     pop     es   ; 2695  07

ign_break:
     iret   ; 2696  CF

scan_pars:
     pop     bx   ; 2697  5B
     mov     di,sp   ; 2698  8B FC
     les     cx,ss:[di+4]   ; 269A  36 C4 4D 04
     mov     ax,es   ; 269E  8C C0
     mov     dx,cx   ; 26A0  8B D1
     les     di,ss:[di+8]   ; 26A2  36 C4 7D 08
     cld   ; 26A6  FC
     jmp     bx   ; 26A7  FF E3


counter:
  INC   AX            ; 26A9  40
stop_count:
  RET                 ; 26AA  C3

labeler:
  MOV   AX,[BX-04h]   ; 26AB  8B 47 FC
  STOSW               ; 26AE  AB
  MOV   AX,[BX-02h]   ; 26AF  8B 47 FE
  STOSW               ; 26B2  AB
  RET                 ; 26B3  C3

count_files:
  MOV   BX,[SI]       ; 26B4  8B 1C

count_up:
  OR    BX,BX         ; 26B6  0B DB
  JE    stop_count    ; 26B8  74 F0
  CALL  DX            ; 26BA  FF D2
  MOV   BX,[BX-08h]   ; 26BC  8B 5F F8
  JMP   SHORT count_up ; 26BF  EB F5


byte_scan:
  CALL  scan_pars     ; 26C1  E8 D3 FF
  JCXZ  sc_nok        ; 26C4  E3 04
  REPNE SCASB         ; 26C6  F2 AE
  JE    sc_ok         ; 26C8  74 02

sc_nok:
  MOV   CX,DX         ; 26CA  8B CA

sc_ok:
  INC   CX            ; 26CC  41
  SUB   DX,CX         ; 26CD  2B D1
  XCHG  AX,DX         ; 26CF  92

sc_ex:
  RETF  8             ; 26D0  CA 08 00


word_scan:
  CALL  scan_pars     ; 26D3  E8 C1 FF
  JCXZ  sc_nok        ; 26D6  E3 F2
  REPNE SCASW         ; 26D8  F2 AF
  JE    sc_ok         ; 26DA  74 F0
  JMP   SHORT sc_nok  ; 26DC  EB EC

byte_fill:
  CALL  scan_pars     ; 26DE  E8 B6 FF
  MOV   AH,AL         ; 26E1  8A E0
  SHR   CX,1          ; 26E3  D1 E9
  REP   STOSW         ; 26E5  F3 AB
  JNC   sc_ex         ; 26E7  73 E7
  STOSB               ; 26E9  AA
  RETF  8             ; 26EA  CA 08 00

move_pars:
  POP   DX            ; 26ED  5A
  MOV   BX,SP         ; 26EE  8B DC
  PUSH  DS            ; 26F0  1E
  PUSH  SI            ; 26F1  56
  LDS   SI,SS:[BX+0Ah] ; 26F2  36 C5 77 0A
  LES   DI,SS:[BX+06h] ; 26F6  36 C4 7F 06
  MOV   CX,SS:[BX+04h] ; 26FA  36 8B 4F 04
  CLD                 ; 26FE  FC
  JMP   DX            ; 26FF  FF E2

swapmem:
  CALL  move_pars     ; 2701  E8 E9 FF
  SHR   CX,1          ; 2704  D1 E9
  JCXZ  swapmem1      ; 2706  E3 0A

swapmem0:
  LODSW               ; 2708  AD
  MOV   DX,ES:[DI]    ; 2709  26 8B 15
  MOV   [SI-2],DX     ; 270C  89 54 FE
  STOSW               ; 270F  AB
  LOOP  swapmem0      ; 2710  E2 F6

swapmem1:
  JNC   swapmem2      ; 2712  73 2F
  MOV   AH,ES:[DI]    ; 2714  26 8A 25
  LODSB               ; 2717  AC
  MOV   [SI-1],AH     ; 2718  88 64 FF
  STOSB               ; 271B  AA
  JMP   SHORT swapmem2 ; 271C  EB 25

compare_mem:
  CALL  move_pars     ; 271E  E8 CC FF
  MOV   DX,CX         ; 2721  8B D1
  XOR   AX,AX         ; 2723  33 C0
  REPE  CMPSB         ; 2725  F3 A6
  JE    cmp_okmem     ; 2727  74 0A
  INC   CX            ; 2729  41
  SUB   DX,CX         ; 272A  2B D1
  DEC   SI            ; 272C  4E
  LODSB               ; 272D  AC
  SUB   AL,ES:[DI-1]  ; 272E  26 2A 45 FF
  CBW                 ; 2732  98

cmp_okmem:
  JMP   SHORT swapmem2 ; 2733  EB 0E

upcase_it:
  CALL  move_pars     ; 2735  E8 B5 FF
  CALL  upcase_namez  ; 2738  E8 94 F7
  JMP   SHORT swapmem2 ; 273B  EB 06

movemem_dn:
  CALL  move_pars     ; 273D  E8 AD FF
  CALL  rcv_memz2     ; 2740  E8 E6 EF

swapmem2:
  POP   SI            ; 2743  5E
  POP   DS            ; 2744  1F
  RETF  0Ah           ; 2745  CA 0A 00

movemem_up:
  CALL  move_pars     ; 2748  E8 A2 FF
  ADD   SI,CX         ; 274B  03 F1
  ADD   DI,CX         ; 274D  03 F9
  DEC   DI            ; 274F  4F
  DEC   SI            ; 2750  4E
  STD                 ; 2751  FD
  SHR   CX,1          ; 2752  D1 E9
  JNC   movememup1    ; 2754  73 01
  MOVSB               ; 2756  A4

movememup1:
  DEC   DI            ; 2757  4F
  DEC   SI            ; 2758  4E
  REP   MOVSW         ; 2759  F3 A5
  CLD                 ; 275B  FC
  JMP   SHORT swapmem2 ; 275C  EB E5

count_bits:
  CALL  move_pars     ; 275E  E8 8C FF
  MOV   DX,ES         ; 2761  8C C2
  CALL  count_free    ; 2763  E8 6C FD
  JMP   SHORT swapmem2 ; 2766  EB DB

word_fill:
  CALL  scan_pars     ; 2768  E8 2C FF
  REP   STOSW         ; 276B  F3 AB
  RETF  8             ; 276D  CA 08 00

and_mem:
  CALL  move_pars     ; 2770  E8 7A FF
  SHR   CX,1          ; 2773  D1 E9
  JNC   skip_and1     ; 2775  73 05
  LODSB               ; 2777  AC
  AND   AL,ES:[DI]    ; 2778  26 22 05
  STOSB               ; 277B  AA

skip_and1:
  JCXZ  and_end       ; 277C  E3 07

skip_and2:
  LODSW               ; 277E  AD
  AND   AX,ES:[DI]    ; 277F  26 23 05
  STOSW               ; 2782  AB
  LOOP  skip_and2     ; 2783  E2 F9

and_end:
  JMP   SHORT swapmem2 ; 2785  EB BC


or_mem:
  CALL  move_pars     ; 2787  E8 63 FF
  SHR   CX,1          ; 278A  D1 E9
  JNC   skip_or1      ; 278C  73 05
  LODSB               ; 278E  AC
  OR    AL,ES:[DI]    ; 278F  26 0A 05
  STOSB               ; 2792  AA

skip_or1:
  JCXZ  or_end        ; 2793  E3 07

skip_or2:
  LODSW               ; 2795  AD
  OR    AX,ES:[DI]    ; 2796  26 0B 05
  STOSW               ; 2799  AB
  LOOP  skip_or2      ; 279A  E2 F9

or_end:
  JMP   SHORT swapmem2 ; 279C  EB A5

NOT_mem:
  CALL  move_pars     ; 279E  E8 4C FF
  SHR   CX,1          ; 27A1  D1 E9
  JNC   skip_NoT1     ; 27A3  73 04
  LODSB               ; 27A5  AC
  NOT   AL            ; 27A6  F6 D0
  STOSB               ; 27A8  AA

skip_NoT1:
  JCXZ  NoT_end       ; 27A9  E3 06

skip_NoT2:
  LODSW               ; 27AB  AD
  NOT   AX            ; 27AC  F7 D0
  STOSW               ; 27AE  AB
  LOOP  skip_NoT2     ; 27AF  E2 FA

NoT_end:
  JMP   SHORT swapmem2 ; 27B1  EB 90

Arm_Flags:
  MOV   DI,SP         ; 24B3  8B FC
  PUSHF               ; 24B5  9C
  CLI                 ; 24B6  FA
  LES   AX,SS:[DI+04h] ; 24B7  36 C4 45 04
  XOR   WORD PTR CS:[014Ah],AX ; 24BB  2E 31 06 4A 01
  MOV   AX,ES         ; 24C0  8C C0
  XOR   WORD PTR CS:[014Ch],AX ; 24C2  2E 31 06 4C 01
  LES   AX,CS:[014Ah] ; 24C7  2E C4 06 4A 01
  MOV   DX,ES         ; 24CC  8C C2
  POPF                ; 24CE  9D
  RETF  4             ; 24CF  CA 04 00

make_dsc:
  MOV   CX,8          ; 27B3  B9 08 00
  POP   BX            ; 27B6  5B
  POP   DX            ; 27B7  5A
  POP   DI            ; 27B8  5F
  POP   ES            ; 27B9  07
  CLD                 ; 27BA  FC

make_dscz:
  POP   AX            ; 27BB  58
  STOSW               ; 27BC  AB
  LOOP  make_dscz     ; 27BD  E2 FC
  PUSH  DX            ; 27BF  52
  PUSH  BX            ; 27C0  53
  RETF                ; 27C1  CB

file_num?:
  MOV   DX,26A9h      ; 27C3  BA A9 26

file_num?z1:
  CALL  busy          ; 27C6  E8 AF FE ;semafor ? close
  CALL  file_num?z2   ; 27C9  E8 06 00
  DEC   WORD PTR CS:[0130h] ; 27CC  2E FF 0E 30 01 ; semafor is open
  RETF                ; 27D1  CB

file_num?z2:
  PUSH  DS            ; 27D2  1E
  PUSH  CS            ; 27D3  0E
  POP   DS            ; 27D4  1F
  XOR   AX,AX         ; 27D5  33 C0
  MOV   SI,01A8h      ; 27D7  BE A8 01
  CALL  count_files   ; 27DA  E8 D8 FE
  MOV   SI,01BFh      ; 27DD  BE BF 01
  CALL  count_files   ; 27E0  E8 D2 FE
  POP   DS            ; 27E3  1F
  RET                 ; 27E4  C3

all_files_info:
  MOV   BX,SP         ; 27E5  8B DC
  LES   DI,SS:[BX+04h] ; 27E7  36 C4 7F 04
  MOV   DX,26ABh      ; 27EB  BA AB 26
  CLD                 ; 27EE  FC
  PUSH  CS            ; 27EF  0E
  CALL  file_num?z1   ; 27F0  E8 D3 FF
  RETF  4             ; 27F3  CA 04 00

insrtelm:
  MOV   AL,0Ch        ; 27F5  B0 0C
  DB    0B9h          ; 27F7  B9   / MOV CX,06B0h ; mov cx,#

writelm:
  MOV   AL,06h        ; 27F8  B0 06
  MOV   DI,SP         ; 27FA  8B FC
  LEA   CX,[DI+08h]   ; 27FC  8D 4D 08
  LES   DX,SS:[DI+18h] ; 27FF  36 C4 55 18
  MOV   BX,SS         ; 2803  8C D3
  PUSH  ES            ; 2805  06
  JMP   SHORT rw_el   ; 2806  EB 0E

readelm:
  MOV   AL,05h        ; 2808  B0 05
  MOV   DI,SP         ; 280A  8B FC
  LEA   DX,[DI+0Ch]   ; 280C  8D 55 0C
  LES   CX,SS:[DI+08h] ; 280F  36 C4 4D 08
  MOV   BX,ES         ; 2813  8C C3
  PUSH  SS            ; 2815  16

rw_el:
  PUSH  DX            ; 2816  52
  PUSH  BX            ; 2817  53
  PUSH  CX            ; 2818  51
  LES   CX,SS:[DI+04h] ; 2819  36 C4 4D 04
  PUSH  ES            ; 281D  06
  PUSH  CX            ; 281E  51
  PUSH  CS            ; 281F  0E
  CALL  intro         ; 2820  E8 50 FD
  RETF  18h           ; 2823  CA 18 00

defdom1:              ; proc far
  MOV   DI,SP         ; 2825  8B FC
  MOV   CX,SS:[DI+04h] ; 2827  36 8B 4D 04 ; how
  ADD   DI,06h        ; 282B  83 C7 06 ; src
  PUSH  SS            ; 282E  16
  POP   ES            ; 282F  07
  XOR   DX,DX         ; 2830  33 D2
  XOR   BX,BX         ; 2832  33 DB
  CALL  defdfz        ; 2834  E8 04 DE
  RETF  0Ah           ; 2837  CA 0A 00

defdom2:              ; proc far
  MOV   DI,SP         ; 283A  8B FC
  LEA   BX,[DI+0Eh]   ; 283C  8D 5D 0E ; dest !
  MOV   CX,SS:[DI+04h] ; 283F  36 8B 4D 04 ; how
  ADD   DI,06h        ; 2843  83 C7 06 ; src
  MOV   DX,SS         ; 2846  8C D2
  MOV   ES,DX         ; 2848  8E C2
  CALL  defdfz        ; 284A  E8 EE DD
  RETF  12h           ; 284D  CA 12 00

mergedomf:
  PUSH  BP            ; 2850  55
  MOV   BP,SP         ; 2851  8B EC
  XOR   BX,BX         ; 2853  33 DB
  PUSH  BX            ; 2855  53
  PUSH  BX            ; 2856  53
  DEC   BX            ; 2857  4B
  PUSH  BX            ; 2858  53
  PUSH  BX            ; 2859  53
  MOV   CX,4          ; 285A  B9 04 00
  MOV   DI,16         ; 285D  BF 16 00

pushelofs:
  DEC   DI            ; 2860  4F
  DEC   DI            ; 2861  4F
  PUSH  WORD PTR [BP+DI] ; 2862  FF 33
  MOV   [BP+DI],BX    ; 2864  89 1B
  LOOP  pushelofs     ; 2866  E2 F8
  MOV   CX,SP         ; 2868  8B CC
  LEA   DI,[BP+06h]   ; 286A  8D 7E 06
  PUSH  SS            ; 286D  16 ;src
  PUSH  CX            ; 286E  51
  PUSH  SS            ; 286F  16 ;dst
  PUSH  DI            ; 2870  57
  MOV   DI,0714h      ; 2871  BF 14 07
  PUSH  CS            ; 2874  0E
  PUSH  DI            ; 2875  57
  MOV   AL,10h        ; 2876  B0 10
  PUSH  CS            ; 2878  0E
  CALL  intro         ; 2879  E8 F6 FC
  MOV   SP,BP         ; 287C  8B E5
  POP   BP            ; 287E  5D
  RETF  10h            ; 287F  CA 10 00


adj_ss       = 25E3h ; ОТ (ARM_UNIT.ASM) /
busy         = 2677h ; ОТ (ARM_UNIT.ASM) /
busy_loop    = 267Ah ; ОТ (ARM_UNIT.ASM) /
int24_handl  = 2683h ; ОТ (ARM_UNIT.ASM) /
ign_break    = 2696h ; ОТ (ARM_UNIT.ASM) /
scan_pars    = 2697h ; ОТ (ARM_UNIT.ASM) /

stack_offs   = 2616h ; ОТ (ARM_UNIT.ASM) /
old_ss       = 2635h ; ОТ (ARM_UNIT.ASM) /
old_sp       = 263Ah ; ОТ (ARM_UNIT.ASM) /
ex_i         = 266Ah ; ОТ (ARM_UNIT.ASM) /

; Допълнителни адресни съответствия — извлечени от кода и сверени с ARM_R.COM:
; or_mem       = 2787h ; ОТ (ARM_UNIT.ASM) /
; skip_or1     = 2793h ; ОТ (ARM_UNIT.ASM) /
; skip_or2     = 2795h ; ОТ (ARM_UNIT.ASM) /
; or_end       = 279Ch ; ОТ (ARM_UNIT.ASM) /
; NOT_mem      = 279Eh ; ОТ (ARM_UNIT.ASM) /
; skip_NoT1    = 27A9h ; ОТ (ARM_UNIT.ASM) /
; skip_NoT2    = 27ABh ; ОТ (ARM_UNIT.ASM) /
; NoT_end      = 27B1h ; ОТ (ARM_UNIT.ASM) /

; UNITABLE — адресни съответствия от 27 WORD записа (проверени по ARM_R.COM):
; get_status    = 208Bh ; ОТ (ARM_UNIT.ASM) / UNITABLE[00h] ; външна цел извън ARM_UNIT
; assignarchive = 24F2h ; ОТ (ARM_UNIT.ASM) / UNITABLE[01h]
; assignarch    = 24EDh ; ОТ (ARM_UNIT.ASM) / UNITABLE[02h]
; make_dsc      = 27B3h ; ОТ (ARM_UNIT.ASM) / UNITABLE[03h]
; file_num?     = 27C2h ; ОТ (ARM_UNIT.ASM) / UNITABLE[04h]
; all_files_info= 27E4h ; ОТ (ARM_UNIT.ASM) / UNITABLE[05h]
; readelm       = 2808h ; ОТ (ARM_UNIT.ASM) / UNITABLE[06h]
; writelm       = 27F8h ; ОТ (ARM_UNIT.ASM) / UNITABLE[07h]
; byte_scan     = 26C1h ; ОТ (ARM_UNIT.ASM) / UNITABLE[08h]
; word_scan     = 26D3h ; ОТ (ARM_UNIT.ASM) / UNITABLE[09h]
; byte_fill     = 26DEh ; ОТ (ARM_UNIT.ASM) / UNITABLE[0Ah]
; word_fill     = 2768h ; ОТ (ARM_UNIT.ASM) / UNITABLE[0Bh]
; getlen1       = 2516h ; ОТ (ARM_UNIT.ASM) / UNITABLE[0Ch]
; setlen1       = 2515h ; ОТ (ARM_UNIT.ASM) / UNITABLE[0Dh]
; movemem_dn    = 273Dh ; ОТ (ARM_UNIT.ASM) / UNITABLE[0Eh]
; movemem_up    = 2748h ; ОТ (ARM_UNIT.ASM) / UNITABLE[0Fh]
; swapmem       = 2701h ; ОТ (ARM_UNIT.ASM) / UNITABLE[10h]
; compare_mem   = 271Eh ; ОТ (ARM_UNIT.ASM) / UNITABLE[11h]
; defdom1       = 2826h ; ОТ (ARM_UNIT.ASM) / UNITABLE[12h]
; mergedomf     = 2851h ; ОТ (ARM_UNIT.ASM) / UNITABLE[13h]
; upcase_it     = 2735h ; ОТ (ARM_UNIT.ASM) / UNITABLE[14h]
; defdom2       = 283Bh ; ОТ (ARM_UNIT.ASM) / UNITABLE[15h]
; insrtelm      = 27F5h ; ОТ (ARM_UNIT.ASM) / UNITABLE[16h]
; share_archive = 24F1h ; ОТ (ARM_UNIT.ASM) / UNITABLE[17h]
; share_arch    = 24ECh ; ОТ (ARM_UNIT.ASM) / UNITABLE[18h]
; count_bits    = 275Eh ; ОТ (ARM_UNIT.ASM) / UNITABLE[19h]
; ArM_Flags     = 24B3h ; ОТ (ARM_UNIT.ASM) / UNITABLE[1Ah]
