;=====================================================================
;  AFD.COM  --  DISASSEMBLER ENGINE  (extracted from AFD V1.00)
;  (C) H.-P. Puttkammer 1985 - original program;  this text is a
;  reverse-engineered listing of the decode engine only.
;
;  ENTRY POINTS
;    L658C : disassemble 1 instruction at ES:BX ->  text in OUTBUF
;            (also resolves a "SEG:" prefix chain, builds "mnemonic  operands")
;    L664A : core decoder.  In : ES:BX = code pointer
;                           Out: OUTBUF = mnemonic (+ operands from the
;                                class handlers), CL = instruction length
;    L6775 : 286 / 0F-prefix and ESC (x87) extension lookup
;
;  HOW IT WORKS  (table driven, 3 levels)
;  ----------------------------------------------------------------
;  Level 1  OPTAB1[(opcode AND 0FCh)/2]        64 words, one per 4 opcodes
;           each word = <class byte , mnemonic byte>
;             class 00h..4Fh  -> operand-format handler (see JUMP TABLES)
;             class 80h       -> go to GRP_A  (needs opcode bit1  + AH)
;             class 81h       -> go to GRP_B  (needs opcode bits0-1)
;             class 82h       -> go to GRP_C  (needs ModRM.reg field: the
;                                "group" opcodes 80-83,D0-D3,F6/F7,FE/FF)
;           mnemonic byte  00h..81h -> 4 char name in MNEM4 (index*4)
;                          90h..9Ah -> 6 char name in MNEM6 ((x-90h)*6)
;  Level 2  GRP_A / GRP_B / GRP_C   same <class,mnemonic> word format
;  Output   mnemonic text copied to OUTBUF (9EB8h), then
;           CALL [JUMPTAB + (class AND 0Fh)*2]   -- one table per class
;           group 0x,1x,2x,3x,4x (class>>4).  The handler decodes ModRM /
;           immediates / displacement with the register-name tables and
;           returns the instruction length in CL.
;  Class 09 (opcode 0Fh) is only taken when the "286 ON" switch is set
;  (bit 0 of byte 8BFAh), then L6775 uses TAB286A/TAB286B (0F 00/01 ..)
;  Opcode C0..FF after ESC (D8..DF) uses ESCTAB1/ESCTAB2.
;
;  MEMORY VARIABLES used by the engine (all in the DS=CS data area)
;    8BFAh  b  flags: bit0 = 286 instructions enabled
;    8BFFh  b  result flag (1 = REP prefix handled)  8C00h b = "no SEG:" flag
;    9EB8h  OUTBUF  text buffer, 14 words + 1 byte, blank-filled by L67DE
;    9EF2h  b  operand-size flag  9EF3h w = computed effective address
;    9EF5h  w  segment for the EA  (9F70h CS, 9F76h DS, 9F7Ch ES, 9F82h SS images)
;    9F6Eh..9F7Ah  debuggee register images (BX BP SI DI ...)
;=====================================================================
        .8086
cseg    segment byte public 'CODE'
        assume  cs:cseg, ds:cseg, es:cseg

; ---- symbols that live elsewhere in AFD.COM (absolute addresses) ----
L11BB    equ     011BBh

        org     0658Ch

L658C:
        push si                         ; 658C  56
        push di                         ; 658D  57
        push es                         ; 658E  06
        push bx                         ; 658F  53
        xor ax,ax                       ; 6590  33C0
        push ax                         ; 6592  50
        mov ds:[9EF2h],al               ; 6593  A2F29E
        mov cx,word ptr ds:[9F76h]      ; 6596  8B0E769F
        mov word ptr ds:[9EF5h],cx      ; 659A  890EF59E
        call L67DE                      ; 659E  E83D02
        call L664A                      ; 65A1  E8A600
        xor ch,ch                       ; 65A4  32ED
        call L68AC                      ; 65A6  E80303
        jb L65BD                        ; 65A9  7212
        cmp byte ptr ds:[9EBAh],3Ah     ; 65AB  803EBA9E3A
        jne L65BD                       ; 65B0  750B
        pop ax                          ; 65B2  58
        mov al,ds:[9EB8h]               ; 65B3  A0B89E
        push ax                         ; 65B6  50
        inc bx                          ; 65B7  43
        call L664A                      ; 65B8  E88F00
        xor ch,ch                       ; 65BB  32ED
L65BD:
        pop ax                          ; 65BD  58
        or ax,ax                        ; 65BE  0BC0
        je L65C9                        ; 65C0  7407
        call L67F3                      ; 65C2  E82E02
        call L65CE                      ; 65C5  E80600
        inc cx                          ; 65C8  41
L65C9:
        pop bx                          ; 65C9  5B
        pop es                          ; 65CA  07
        pop di                          ; 65CB  5F
        pop si                          ; 65CC  5E
        ret                             ; 65CD  C3
L65CE:
        push bx                         ; 65CE  53
        push cx                         ; 65CF  51
        push ds                         ; 65D0  1E
        pop es                          ; 65D1  07
        push ax                         ; 65D2  50
        lea di,ds:[9EB8h]               ; 65D3  8D3EB89E
        add di,7h                       ; 65D7  83C707
        mov cx,10h                      ; 65DA  B91000
        mov al,5Bh                      ; 65DD  B05B
        cld                             ; 65DF  FC
        repne scasb                     ; 65E0  F2AE
        jcxz L6636                      ; 65E2  E352
        test byte ptr ds:[8C00h],1h     ; 65E4  F606008C01
        jne L6636                       ; 65E9  754B
        mov si,di                       ; 65EB  8BF7
        dec si                          ; 65ED  4E
        mov al,20h                      ; 65EE  B020
        add cx,4h                       ; 65F0  83C104
        repne scasb                     ; 65F3  F2AE
        mov cx,di                       ; 65F5  8BCF
        dec cx                          ; 65F7  49
        sub cx,si                       ; 65F8  2BCE
        inc di                          ; 65FA  47
        push si                         ; 65FB  56
        mov si,di                       ; 65FC  8BF7
        sub si,3h                       ; 65FE  83EE03
        std                             ; 6601  FD
        rep movsb                       ; 6602  F3A4
        pop di                          ; 6604  5F
        pop ax                          ; 6605  58
        cld                             ; 6606  FC
        stosb                           ; 6607  AA
        mov ax,3A53h                    ; 6608  B8533A
        stosw                           ; 660B  AB
        cmp byte ptr ds:[9ED0h],20h     ; 660C  803ED09E20
        je L6647                        ; 6611  7434
        lea di,ds:[9EB8h]               ; 6613  8D3EB89E
        add di,6h                       ; 6617  83C706
        mov si,di                       ; 661A  8BF7
        inc si                          ; 661C  46
        mov cx,12h                      ; 661D  B91200
        cmp byte ptr ds:[9ED1h],20h     ; 6620  803ED19E20
        je L6632                        ; 6625  740B
        dec di                          ; 6627  4F
        inc cx                          ; 6628  41
        cmp byte ptr ds:[9ED2h],20h     ; 6629  803ED29E20
        je L6632                        ; 662E  7402
        dec di                          ; 6630  4F
        inc cx                          ; 6631  41
L6632:
        rep movsb                       ; 6632  F3A4
        jmp short L6647                 ; 6634  EB11
L6636:
        call L67DE                      ; 6636  E8A501
        lea di,ds:[9EB8h]               ; 6639  8D3EB89E
        pop ax                          ; 663D  58
        stosb                           ; 663E  AA
        mov ax,3A53h                    ; 663F  B8533A
        stosw                           ; 6642  AB
        pop cx                          ; 6643  59
        xor cx,cx                       ; 6644  33C9
        push cx                         ; 6646  51
L6647:
        pop cx                          ; 6647  59
        pop bx                          ; 6648  5B
        ret                             ; 6649  C3
L664A:
        mov byte ptr ds:[8BFFh],0h      ; 664A  C606FF8B00
        mov byte ptr ds:[8C00h],0h      ; 664F  C606008C00
        mov al,byte ptr es:[bx]         ; 6654  268A07
        mov ah,byte ptr es:[bx+1h]      ; 6657  268A6701
        mov dx,ax                       ; 665B  8BD0
        and al,0FCh                     ; 665D  24FC
        shr al,1                        ; 665F  D0E8
        xor ah,ah                       ; 6661  32E4
        mov si,ax                       ; 6663  8BF0
        mov ax,word ptr [si-226Ch]      ; 6665  8B8494DD
        cmp al,80h                      ; 6669  3C80
        jb L66C7                        ; 666B  725A
        cmp al,80h                      ; 666D  3C80
        jne L6688                       ; 666F  7517
        shl ah,1                        ; 6671  D0E4
        mov al,dl                       ; 6673  8AC2
        shr al,1                        ; 6675  D0E8
        and al,1h                       ; 6677  2401
        or al,ah                        ; 6679  0AC4
        shl al,1                        ; 667B  D0E0
        xor ah,ah                       ; 667D  32E4
        mov si,ax                       ; 667F  8BF0
        mov ax,word ptr [si-21ECh]      ; 6681  8B8414DE
        jmp short L66C7                 ; 6685  EB40
        db      90h                ; 6687
L6688:
        cmp al,81h                      ; 6688  3C81
        jne L66A3                       ; 668A  7517
        shl ah,1                        ; 668C  D0E4
        shl ah,1                        ; 668E  D0E4
        mov al,dl                       ; 6690  8AC2
        and al,3h                       ; 6692  2403
        or al,ah                        ; 6694  0AC4
        shl al,1                        ; 6696  D0E0
        xor ah,ah                       ; 6698  32E4
        mov si,ax                       ; 669A  8BF0
        mov ax,word ptr [si-21D4h]      ; 669C  8B842CDE
        jmp short L66C7                 ; 66A0  EB25
        db      90h                ; 66A2
L66A3:
        mov cl,5h                       ; 66A3  B105
        shl ah,cl                       ; 66A5  D2E4
        mov al,dl                       ; 66A7  8AC2
        and al,3h                       ; 66A9  2403
        mov cl,3h                       ; 66AB  B103
        shl al,cl                       ; 66AD  D2E0
        or ah,al                        ; 66AF  0AE0
        mov al,byte ptr es:[bx+1h]      ; 66B1  268A4701
        mov dh,al                       ; 66B5  8AF0
        and al,38h                      ; 66B7  2438
        shr al,cl                       ; 66B9  D2E8
        or al,ah                        ; 66BB  0AC4
        xor ah,ah                       ; 66BD  32E4
        shl ax,1                        ; 66BF  D1E0
        mov si,ax                       ; 66C1  8BF0
        mov ax,word ptr [si-211Ch]      ; 66C3  8B84E4DE
L66C7:
        cmp al,9h                       ; 66C7  3C09
        jne L66D7                       ; 66C9  750C
        dec al                          ; 66CB  FEC8
        test byte ptr ds:[8BFAh],1h     ; 66CD  F606FA8B01
        je L66D7                        ; 66D2  7403
        call L6775                      ; 66D4  E89E00
L66D7:
        push ax                         ; 66D7  50
        mov di,0h                       ; 66D8  BF0000
        cmp ah,90h                      ; 66DB  80FC90
        jb L66FD                        ; 66DE  721D
        mov cx,6h                       ; 66E0  B90600
        sub ah,90h                      ; 66E3  80EC90
        mov al,ah                       ; 66E6  8AC4
        xor ah,ah                       ; 66E8  32E4
        mul cx                          ; 66EA  F7E1
        mov si,ax                       ; 66EC  8BF0
L66EE:
        mov al,byte ptr [si-22AEh]      ; 66EE  8A8452DD
        mov byte ptr [di-6148h],al      ; 66F2  8885B89E
        inc si                          ; 66F6  46
        inc di                          ; 66F7  47
        loop L66EE                      ; 66F8  E2F4
        jmp short L6718                 ; 66FA  EB1C
        db      90h                ; 66FC
L66FD:
        mov cx,4h                       ; 66FD  B90400
        mov al,ah                       ; 6700  8AC4
        xor ah,ah                       ; 6702  32E4
        shl ax,1                        ; 6704  D1E0
        shl ax,1                        ; 6706  D1E0
        mov si,ax                       ; 6708  8BF0
L670A:
        mov al,byte ptr [si-24B6h]      ; 670A  8A844ADB
        mov byte ptr [di-6148h],al      ; 670E  8885B89E
        inc si                          ; 6712  46
        inc di                          ; 6713  47
        loop L670A                      ; 6714  E2F4
        inc di                          ; 6716  47
        inc di                          ; 6717  47
L6718:
        inc di                          ; 6718  47
        pop ax                          ; 6719  58
        xor ah,ah                       ; 671A  32E4
        cmp al,0Fh                      ; 671C  3C0F
        ja L672F                        ; 671E  770F
        and al,0Fh                      ; 6720  240F
        shl al,1                        ; 6722  D0E0
        mov si,ax                       ; 6724  8BF0
        call word ptr [si+6EEDh]        ; 6726  FF94ED6E
        mov cl,1h                       ; 672A  B101
        jmp short L6774                 ; 672C  EB46
        db      90h                ; 672E
L672F:
        mov dh,byte ptr es:[bx+1h]      ; 672F  268A7701
        cmp al,1Fh                      ; 6733  3C1F
        ja L6744                        ; 6735  770D
        and al,0Fh                      ; 6737  240F
        shl al,1                        ; 6739  D0E0
        mov si,ax                       ; 673B  8BF0
        call word ptr [si+6EFFh]        ; 673D  FF94FF6E
        jmp short L6774                 ; 6741  EB31
        db      90h                ; 6743
L6744:
        cmp al,2Fh                      ; 6744  3C2F
        ja L6755                        ; 6746  770D
        and al,0Fh                      ; 6748  240F
        shl al,1                        ; 674A  D0E0
        mov si,ax                       ; 674C  8BF0
        call word ptr [si+6F0Bh]        ; 674E  FF940B6F
        jmp short L6774                 ; 6752  EB20
        db      90h                ; 6754
L6755:
        cmp al,3Fh                      ; 6755  3C3F
        ja L6766                        ; 6757  770D
        and al,0Fh                      ; 6759  240F
        shl al,1                        ; 675B  D0E0
        mov si,ax                       ; 675D  8BF0
        call word ptr [si+6F1Dh]        ; 675F  FF941D6F
        jmp short L6774                 ; 6763  EB0F
        db      90h                ; 6765
L6766:
        cmp al,4Fh                      ; 6766  3C4F
        ja L6774                        ; 6768  770A
        and al,0Fh                      ; 676A  240F
        shl al,1                        ; 676C  D0E0
        mov si,ax                       ; 676E  8BF0
        call word ptr [si+6F33h]        ; 6770  FF94336F
L6774:
        ret                             ; 6774  C3
L6775:
        xor ax,ax                       ; 6775  33C0
        mov al,dl                       ; 6777  8AC2
        cmp al,0Fh                      ; 6779  3C0F
        jne L67B5                       ; 677B  7538
        mov al,byte ptr es:[bx+1h]      ; 677D  268A4701
        mov ah,byte ptr es:[bx+2h]      ; 6781  268A6702
        cmp al,2h                       ; 6785  3C02
        jae L67A2                       ; 6787  7319
        lea si,ds:[0E064h]              ; 6789  8D3664E0
        and ah,38h                      ; 678D  80E438
        shr ah,1                        ; 6790  D0EC
        shr ah,1                        ; 6792  D0EC
        shr ah,1                        ; 6794  D0EC
        shl al,1                        ; 6796  D0E0
        shl al,1                        ; 6798  D0E0
        shl al,1                        ; 679A  D0E0
        or al,ah                        ; 679C  0AC4
        xor ah,ah                       ; 679E  32E4
        jmp short L67D7                 ; 67A0  EB35
L67A2:
        cmp al,7h                       ; 67A2  3C07
        jae L67B0                       ; 67A4  730A
        lea si,ds:[0E084h]              ; 67A6  8D3684E0
        sub al,2h                       ; 67AA  2C02
        xor ah,ah                       ; 67AC  32E4
        jmp short L67D7                 ; 67AE  EB27
L67B0:
        mov ax,5B08h                    ; 67B0  B8085B
        jmp short L67DD                 ; 67B3  EB28
L67B5:
        cmp al,0C0h                     ; 67B5  3CC0
        jb L67D1                        ; 67B7  7218
        sub al,0C0h                     ; 67B9  2CC0
        test al,8h                      ; 67BB  A808
        jne L67CB                       ; 67BD  750C
        mov al,byte ptr es:[bx+1h]      ; 67BF  268A4701
        shr al,1                        ; 67C3  D0E8
        shr al,1                        ; 67C5  D0E8
        shr al,1                        ; 67C7  D0E8
        and al,7h                       ; 67C9  2407
L67CB:
        lea si,ds:[0E0C0h]              ; 67CB  8D36C0E0
        jmp short L67D7                 ; 67CF  EB06
L67D1:
        lea si,ds:[0E0A0h]              ; 67D1  8D36A0E0
        sub al,60h                      ; 67D5  2C60
L67D7:
        shl ax,1                        ; 67D7  D1E0
        add si,ax                       ; 67D9  03F0
        mov ax,word ptr [si]            ; 67DB  8B04
L67DD:
        ret                             ; 67DD  C3
L67DE:
        push ax                         ; 67DE  50
        push es                         ; 67DF  06
        push ds                         ; 67E0  1E
        pop es                          ; 67E1  07
        mov cx,0Eh                      ; 67E2  B90E00
        lea di,ds:[9EB8h]               ; 67E5  8D3EB89E
        cld                             ; 67E9  FC
        mov ax,2020h                    ; 67EA  B82020
        rep stosw                       ; 67ED  F3AB
        stosb                           ; 67EF  AA
        pop es                          ; 67F0  07
        pop ax                          ; 67F1  58
        ret                             ; 67F2  C3
L67F3:
        push ax                         ; 67F3  50
        cmp al,45h                      ; 67F4  3C45
        jne L67FD                       ; 67F6  7505
        mov ax,ds:[9F7Ch]               ; 67F8  A17C9F
        jmp short L6812                 ; 67FB  EB15
L67FD:
        cmp al,43h                      ; 67FD  3C43
        jne L6806                       ; 67FF  7505
        mov ax,ds:[9F70h]               ; 6801  A1709F
        jmp short L6812                 ; 6804  EB0C
L6806:
        cmp al,53h                      ; 6806  3C53
        jne L680F                       ; 6808  7505
        mov ax,ds:[9F82h]               ; 680A  A1829F
        jmp short L6812                 ; 680D  EB03
L680F:
        mov ax,ds:[9F76h]               ; 680F  A1769F
L6812:
        mov ds:[9EF5h],ax               ; 6812  A3F59E
        pop ax                          ; 6815  58
        ret                             ; 6816  C3
L6817:
        mov ds:[9EF3h],ax               ; 6817  A3F39E
        mov byte ptr ds:[9EF2h],1h      ; 681A  C606F29E01
        test dl,1h                      ; 681F  F6C201
        je L6828                        ; 6822  7404
        inc byte ptr ds:[9EF2h]         ; 6824  FE06F29E
L6828:
        ret                             ; 6828  C3
L6829:
        push ax                         ; 6829  50
        push bx                         ; 682A  53
        push si                         ; 682B  56
        mov byte ptr ds:[9EF2h],1h      ; 682C  C606F29E01
        test dl,1h                      ; 6831  F6C201
        je L683A                        ; 6834  7404
        inc byte ptr ds:[9EF2h]         ; 6836  FE06F29E
L683A:
        test al,8h                      ; 683A  A808
        jne L685C                       ; 683C  751E
        test al,4h                      ; 683E  A804
        jne L6848                       ; 6840  7506
        mov bx,word ptr ds:[9F72h]      ; 6842  8B1E729F
        jmp short L684C                 ; 6846  EB04
L6848:
        mov bx,word ptr ds:[9F7Ah]      ; 6848  8B1E7A9F
L684C:
        test al,2h                      ; 684C  A802
        jne L6856                       ; 684E  7506
        add bx,word ptr ds:[9F6Eh]      ; 6850  031E6E9F
        jmp short L6868                 ; 6854  EB12
L6856:
        add bx,word ptr ds:[9F74h]      ; 6856  031E749F
        jmp short L6868                 ; 685A  EB0C
L685C:
        db      81h,0E6h,7h,0h                          ; 685C  and    si,0x7
        mov ax,word ptr [si+6F3Dh]      ; 6860  8B843D6F
        mov si,ax                       ; 6864  8BF0
        mov bx,word ptr [si]            ; 6866  8B1C
L6868:
        mov word ptr ds:[9EF3h],bx      ; 6868  891EF39E
        pop si                          ; 686C  5E
        pop bx                          ; 686D  5B
        pop ax                          ; 686E  58
        ret                             ; 686F  C3
L6870:
        cmp byte ptr ds:[9EBFh],5Bh     ; 6870  803EBF9E5B
        jne L68AB                       ; 6875  7534
        push cx                         ; 6877  51
        push di                         ; 6878  57
        push si                         ; 6879  56
        push es                         ; 687A  06
        push ds                         ; 687B  1E
        pop es                          ; 687C  07
        lea di,ds:[9EB8h]               ; 687D  8D3EB89E
        add di,17h                      ; 6881  83C717
        mov si,di                       ; 6884  8BF7
        sub si,2h                       ; 6886  83EE02
        mov cx,11h                      ; 6889  B91100
        std                             ; 688C  FD
        rep movsb                       ; 688D  F3A4
        cld                             ; 688F  FC
        pop es                          ; 6890  07
        pop si                          ; 6891  5E
        pop di                          ; 6892  5F
        pop cx                          ; 6893  59
        mov byte ptr ds:[9EC0h],2Fh     ; 6894  C606C09E2F
        test byte ptr es:[bx],1h        ; 6899  26F60701
        je L68A6                        ; 689D  7407
        mov byte ptr ds:[9EBFh],57h     ; 689F  C606BF9E57
        jmp short L68AB                 ; 68A4  EB05
L68A6:
        mov byte ptr ds:[9EBFh],42h     ; 68A6  C606BF9E42
L68AB:
        ret                             ; 68AB  C3
L68AC:
        cmp word ptr ds:[9EB9h],5045h   ; 68AC  813EB99E4550
        jne L6900                       ; 68B2  754C
        mov ax,ds:[9EBBh]               ; 68B4  A1BB9E
        push ax                         ; 68B7  50
        inc bx                          ; 68B8  43
        call L664A                      ; 68B9  E88EFD
        cmp byte ptr ds:[8BFFh],1h      ; 68BC  803EFF8B01
        jne L68E8                       ; 68C1  7525
        push di                         ; 68C3  57
        push si                         ; 68C4  56
        push es                         ; 68C5  06
        push ds                         ; 68C6  1E
        pop es                          ; 68C7  07
        lea si,ds:[9EB8h]               ; 68C8  8D36B89E
        push si                         ; 68CC  56
        mov di,si                       ; 68CD  8BFE
        add di,7h                       ; 68CF  83C707
        mov cx,6h                       ; 68D2  B90600
        cld                             ; 68D5  FC
        rep movsb                       ; 68D6  F3A4
        pop di                          ; 68D8  5F
        mov cx,7h                       ; 68D9  B90700
        mov al,20h                      ; 68DC  B020
        rep stosb                       ; 68DE  F3AA
        pop es                          ; 68E0  07
        pop si                          ; 68E1  5E
        pop di                          ; 68E2  5F
        mov cx,2h                       ; 68E3  B90200
        jmp short L68EE                 ; 68E6  EB06
L68E8:
        call L67DE                      ; 68E8  E8F3FE
        mov cx,1h                       ; 68EB  B90100
L68EE:
        mov word ptr ds:[9EB8h],4552h   ; 68EE  C706B89E5245
        mov byte ptr ds:[9EBAh],50h     ; 68F4  C606BA9E50
        pop ax                          ; 68F9  58
        mov ds:[9EBBh],ax               ; 68FA  A3BB9E
        stc                             ; 68FD  F9
        jmp short L6901                 ; 68FE  EB01
L6900:
        clc                             ; 6900  F8
L6901:
        ret                             ; 6901  C3
L6902:
        ret                             ; 6902  C3
L6903:
        mov al,dl                       ; 6903  8AC2
        call L6CE4                      ; 6905  E8DC03
        ret                             ; 6908  C3
L6909:
        test dl,2h                      ; 6909  F6C202
        je L691D                        ; 690C  740F
        mov al,2h                       ; 690E  B002
        call L6CE4                      ; 6910  E8D103
        mov byte ptr [di-6148h],2Ch     ; 6913  C685B89E2C
        inc di                          ; 6918  47
        call L6D61                      ; 6919  E84504
        ret                             ; 691C  C3
L691D:
        call L6D61                      ; 691D  E84104
        mov byte ptr [di-6148h],2Ch     ; 6920  C685B89E2C
        inc di                          ; 6925  47
        mov al,2h                       ; 6926  B002
        call L6CE4                      ; 6928  E8B903
        ret                             ; 692B  C3
L692C:
        mov al,dl                       ; 692C  8AC2
        call L6D1A                      ; 692E  E8E903
        ret                             ; 6931  C3
L6932:
        ret                             ; 6932  C3
L6933:
        mov byte ptr ds:[8BFFh],1h      ; 6933  C606FF8B01
        test dl,1h                      ; 6938  F6C201
        je L6943                        ; 693B  7406
        mov byte ptr [di-614Bh],57h     ; 693D  C685B59E57
        ret                             ; 6942  C3
L6943:
        mov byte ptr [di-614Bh],42h     ; 6943  C685B59E42
        ret                             ; 6948  C3
L6949:
        dec di                          ; 6949  4F
        mov byte ptr ds:[8BFFh],1h      ; 694A  C606FF8B01
        ret                             ; 694F  C3
L6950:
        mov al,0h                       ; 6950  B000
        call L6CE4                      ; 6952  E88F03
        mov byte ptr [di-6148h],2Ch     ; 6955  C685B89E2C
        inc di                          ; 695A  47
        mov al,dl                       ; 695B  8AC2
        call L6CE4                      ; 695D  E88403
        ret                             ; 6960  C3
L6961:
        mov al,dl                       ; 6961  8AC2
        call L6D70                      ; 6963  E80A04
        ret                             ; 6966  C3
L6967:
        test dl,2h                      ; 6967  F6C202
        je L697B                        ; 696A  740F
        call L6DAA                      ; 696C  E83B04
        mov byte ptr [di-6148h],2Ch     ; 696F  C685B89E2C
        inc di                          ; 6974  47
        call L6D61                      ; 6975  E8E903
        mov cl,2h                       ; 6978  B102
        ret                             ; 697A  C3
L697B:
        call L6D61                      ; 697B  E8E303
        mov byte ptr [di-6148h],2Ch     ; 697E  C685B89E2C
        inc di                          ; 6983  47
        call L6DAA                      ; 6984  E82304
        mov cl,2h                       ; 6987  B102
        ret                             ; 6989  C3
L698A:
        mov al,dh                       ; 698A  8AC6
        cbw                             ; 698C  98
        mov dx,bx                       ; 698D  8BD3
        inc dx                          ; 698F  42
        inc dx                          ; 6990  42
        add ax,dx                       ; 6991  03C2
        call L6D8F                      ; 6993  E8F903
        mov cl,2h                       ; 6996  B102
        ret                             ; 6998  C3
L6999:
        mov al,dh                       ; 6999  8AC6
        and al,38h                      ; 699B  2438
        shr al,1                        ; 699D  D0E8
        shr al,1                        ; 699F  D0E8
        shr al,1                        ; 69A1  D0E8
        and dl,7h                       ; 69A3  80E207
        shl dl,1                        ; 69A6  D0E2
        shl dl,1                        ; 69A8  D0E2
        shl dl,1                        ; 69AA  D0E2
        or al,dl                        ; 69AC  0AC2
        call L6D70                      ; 69AE  E8BF03
        mov byte ptr [di-6148h],2Ch     ; 69B1  C685B89E2C
        inc di                          ; 69B6  47
        call L6DBE                      ; 69B7  E80404
        ret                             ; 69BA  C3
L69BB:
        mov al,dh                       ; 69BB  8AC6
        call L6D70                      ; 69BD  E8B003
        mov cl,2h                       ; 69C0  B102
        ret                             ; 69C2  C3
L69C3:
        cmp dh,0Ah                      ; 69C3  80FE0A
        jne L69CB                       ; 69C6  7503
        mov cl,2h                       ; 69C8  B102
        ret                             ; 69CA  C3
L69CB:
        mov word ptr ds:[9EB8h],4244h   ; 69CB  C706B89E4442
        mov byte ptr ds:[9EBAh],20h     ; 69D1  C606BA9E20
        mov al,dl                       ; 69D6  8AC2
        call L6D70                      ; 69D8  E89503
        mov cl,1h                       ; 69DB  B101
        ret                             ; 69DD  C3
L69DE:
        mov cl,2h                       ; 69DE  B102
        ret                             ; 69E0  C3
L69E1:
        mov byte ptr [di-6146h],2Ch     ; 69E1  C685BA9E2C
        mov al,dl                       ; 69E6  8AC2
        test al,8h                      ; 69E8  A808
        je L69FE                        ; 69EA  7412
        call L6CE4                      ; 69EC  E8F502
        inc di                          ; 69EF  47
        mov al,byte ptr es:[bx+1h]      ; 69F0  268A4701
        mov ah,byte ptr es:[bx+2h]      ; 69F4  268A6702
        call L6D8F                      ; 69F8  E89403
        mov cl,3h                       ; 69FB  B103
        ret                             ; 69FD  C3
L69FE:
        call L6CFF                      ; 69FE  E8FE02
        inc di                          ; 6A01  47
        mov al,dh                       ; 6A02  8AC6
        call L6D70                      ; 6A04  E86903
        mov cl,2h                       ; 6A07  B102
        ret                             ; 6A09  C3
L6A0A:
        test dl,2h                      ; 6A0A  F6C202
        jne L6A26                       ; 6A0D  7517
        call L6D61                      ; 6A0F  E84F03
        mov byte ptr [di-6148h],2Ch     ; 6A12  C685B89E2C
        inc di                          ; 6A17  47
        mov al,byte ptr es:[bx+1h]      ; 6A18  268A4701
        mov ah,byte ptr es:[bx+2h]      ; 6A1C  268A6702
        call L6D7C                      ; 6A20  E85903
        mov cl,3h                       ; 6A23  B103
        ret                             ; 6A25  C3
L6A26:
        mov al,byte ptr es:[bx+1h]      ; 6A26  268A4701
        mov ah,byte ptr es:[bx+2h]      ; 6A2A  268A6702
        call L6D7C                      ; 6A2E  E84B03
        mov byte ptr [di-6148h],2Ch     ; 6A31  C685B89E2C
        inc di                          ; 6A36  47
        call L6D61                      ; 6A37  E82703
        mov cl,3h                       ; 6A3A  B103
        ret                             ; 6A3C  C3
L6A3D:
        mov ax,bx                       ; 6A3D  8BC3
        add ax,3h                       ; 6A3F  050300
        push cx                         ; 6A42  51
        mov cl,byte ptr es:[bx+1h]      ; 6A43  268A4F01
        mov ch,byte ptr es:[bx+2h]      ; 6A47  268A6F02
        add ax,cx                       ; 6A4B  03C1
        pop cx                          ; 6A4D  59
        call L6D8F                      ; 6A4E  E83E03
        mov cl,3h                       ; 6A51  B103
        ret                             ; 6A53  C3
L6A54:
        test dl,8h                      ; 6A54  F6C208
        je L6A6B                        ; 6A57  7412
        mov byte ptr [di-6148h],46h     ; 6A59  C685B89E46
        inc di                          ; 6A5E  47
        mov byte ptr [di-6148h],61h     ; 6A5F  C685B89E61
        inc di                          ; 6A64  47
        mov byte ptr [di-6148h],72h     ; 6A65  C685B89E72
        inc di                          ; 6A6A  47
L6A6B:
        test dl,1h                      ; 6A6B  F6C201
        jne L6A80                       ; 6A6E  7510
        inc di                          ; 6A70  47
        inc di                          ; 6A71  47
        mov al,byte ptr es:[bx+1h]      ; 6A72  268A4701
        mov ah,byte ptr es:[bx+2h]      ; 6A76  268A6702
        call L6D8F                      ; 6A7A  E81203
        mov cl,3h                       ; 6A7D  B103
        ret                             ; 6A7F  C3
L6A80:
        mov cl,1h                       ; 6A80  B101
        ret                             ; 6A82  C3
L6A83:
        mov al,0h                       ; 6A83  B000
        test dl,1h                      ; 6A85  F6C201
        je L6AA1                        ; 6A88  7417
        call L6CE4                      ; 6A8A  E85702
        mov byte ptr [di-6148h],2Ch     ; 6A8D  C685B89E2C
        inc di                          ; 6A92  47
        mov al,byte ptr es:[bx+1h]      ; 6A93  268A4701
        mov ah,byte ptr es:[bx+2h]      ; 6A97  268A6702
        call L6D8F                      ; 6A9B  E8F102
        mov cl,3h                       ; 6A9E  B103
        ret                             ; 6AA0  C3
L6AA1:
        call L6CFF                      ; 6AA1  E85B02
        mov byte ptr [di-6148h],2Ch     ; 6AA4  C685B89E2C
        inc di                          ; 6AA9  47
        mov al,dh                       ; 6AAA  8AC6
        call L6D70                      ; 6AAC  E8C102
        mov cl,2h                       ; 6AAF  B102
        ret                             ; 6AB1  C3
L6AB2:
        mov al,byte ptr es:[bx+1h]      ; 6AB2  268A4701
        mov ah,byte ptr es:[bx+2h]      ; 6AB6  268A6702
        mov cl,3h                       ; 6ABA  B103
        test dl,2h                      ; 6ABC  F6C202
        je L6AC4                        ; 6ABF  7403
        cbw                             ; 6AC1  98
        dec cl                          ; 6AC2  FEC9
L6AC4:
        call L6D8F                      ; 6AC4  E8C802
        ret                             ; 6AC7  C3
L6AC8:
        push bx                         ; 6AC8  53
        inc bx                          ; 6AC9  43
        mov dh,byte ptr es:[bx+1h]      ; 6ACA  268A7701
        call L6DBE                      ; 6ACE  E8ED02
        inc cl                          ; 6AD1  FEC1
        pop bx                          ; 6AD3  5B
        call L6870                      ; 6AD4  E899FD
        ret                             ; 6AD7  C3
L6AD8:
        push bx                         ; 6AD8  53
        inc bx                          ; 6AD9  43
        mov dh,byte ptr es:[bx+1h]      ; 6ADA  268A7701
        call L6D37                      ; 6ADE  E85602
        mov byte ptr [di-6148h],2Ch     ; 6AE1  C685B89E2C
        inc di                          ; 6AE6  47
        call L6DBE                      ; 6AE7  E8D402
        inc cl                          ; 6AEA  FEC1
        pop bx                          ; 6AEC  5B
        ret                             ; 6AED  C3
L6AEE:
        push bx                         ; 6AEE  53
        inc bx                          ; 6AEF  43
        mov dh,byte ptr es:[bx+1h]      ; 6AF0  268A7701
        call L6EAF                      ; 6AF4  E8B803
        jb L6AFE                        ; 6AF7  7205
        call L6DBE                      ; 6AF9  E8C202
        inc cl                          ; 6AFC  FEC1
L6AFE:
        pop bx                          ; 6AFE  5B
        ret                             ; 6AFF  C3
L6B00:
        test dl,2h                      ; 6B00  F6C202
        jne L6B12                       ; 6B03  750D
        call L6DBE                      ; 6B05  E8B602
        mov byte ptr [di-6148h],2Ch     ; 6B08  C685B89E2C
        inc di                          ; 6B0D  47
        call L6D37                      ; 6B0E  E82602
        ret                             ; 6B11  C3
L6B12:
        call L6D37                      ; 6B12  E82202
        mov byte ptr [di-6148h],2Ch     ; 6B15  C685B89E2C
        inc di                          ; 6B1A  47
        call L6DBE                      ; 6B1B  E8A002
        ret                             ; 6B1E  C3
L6B1F:
        or dl,1h                        ; 6B1F  80CA01
        test dl,2h                      ; 6B22  F6C202
        jne L6B36                       ; 6B25  750F
        call L6DBE                      ; 6B27  E89402
        mov byte ptr [di-6148h],2Ch     ; 6B2A  C685B89E2C
        inc di                          ; 6B2F  47
        mov al,dh                       ; 6B30  8AC6
        call L6D1A                      ; 6B32  E8E501
        ret                             ; 6B35  C3
L6B36:
        mov al,dh                       ; 6B36  8AC6
        call L6D1A                      ; 6B38  E8DF01
        mov byte ptr [di-6148h],2Ch     ; 6B3B  C685B89E2C
        inc di                          ; 6B40  47
        call L6DBE                      ; 6B41  E87A02
        ret                             ; 6B44  C3
L6B45:
        call L6DBE                      ; 6B45  E87602
        call L6870                      ; 6B48  E825FD
        ret                             ; 6B4B  C3
L6B4C:
        call L6EAF                      ; 6B4C  E86003
        jb L6B60                        ; 6B4F  720F
        or dl,1h                        ; 6B51  80CA01
        call L6D37                      ; 6B54  E8E001
        mov byte ptr [di-6148h],2Ch     ; 6B57  C685B89E2C
        inc di                          ; 6B5C  47
        call L6DBE                      ; 6B5D  E85E02
L6B60:
        ret                             ; 6B60  C3
L6B61:
        call L6DBE                      ; 6B61  E85A02
        mov byte ptr [di-6148h],2Ch     ; 6B64  C685B89E2C
        inc di                          ; 6B69  47
        call L6D37                      ; 6B6A  E8CA01
        ret                             ; 6B6D  C3
L6B6E:
        mov cl,3h                       ; 6B6E  B103
        ret                             ; 6B70  C3
L6B71:
        call L6DBE                      ; 6B71  E84A02
        ret                             ; 6B74  C3
L6B75:
        call L6DBE                      ; 6B75  E84602
        mov byte ptr [di-6148h],2Ch     ; 6B78  C685B89E2C
        mov byte ptr [di-6147h],31h     ; 6B7D  C685B99E31
        test dl,2h                      ; 6B82  F6C202
        je L6B8D                        ; 6B85  7406
        mov word ptr [di-6147h],4C43h   ; 6B87  C785B99E434C
L6B8D:
        call L6870                      ; 6B8D  E8E0FC
        ret                             ; 6B90  C3
L6B91:
        test dh,8h                      ; 6B91  F6C608
        je L6BA8                        ; 6B94  7412
        mov byte ptr [di-6148h],46h     ; 6B96  C685B89E46
        mov byte ptr [di-6147h],61h     ; 6B9B  C685B99E61
        mov byte ptr [di-6146h],72h     ; 6BA0  C685BA9E72
        add di,4h                       ; 6BA5  83C704
L6BA8:
        call L6DBE                      ; 6BA8  E81302
        ret                             ; 6BAB  C3
L6BAC:
        call L6D37                      ; 6BAC  E88801
        mov byte ptr [di-6148h],2Ch     ; 6BAF  C685B89E2C
        inc di                          ; 6BB4  47
        call L6DBE                      ; 6BB5  E80602
        mov ax,word ptr [di-614Ah]      ; 6BB8  8B85B69E
        cmp ax,word ptr [di-614Dh]      ; 6BBC  3B85B39E
        jne L6BC5                       ; 6BC0  7503
        sub di,3h                       ; 6BC2  83EF03
L6BC5:
        cmp di,13h                      ; 6BC5  83FF13
        jbe L6BD7                       ; 6BC8  760D
        mov ax,di                       ; 6BCA  8BC7
        sub ax,13h                      ; 6BCC  2D1300
        call L6ECF                      ; 6BCF  E8FD02
        mov byte ptr ds:[8C00h],1h      ; 6BD2  C606008C01
L6BD7:
        mov byte ptr [di-6148h],2Ch     ; 6BD7  C685B89E2C
        inc di                          ; 6BDC  47
        mov al,cl                       ; 6BDD  8AC1
        xor ah,ah                       ; 6BDF  32E4
        mov si,ax                       ; 6BE1  8BF0
        mov al,byte ptr es:[bx+si]      ; 6BE3  268A00
        mov ah,byte ptr es:[bx+si+1h]   ; 6BE6  268A6001
        test dl,2h                      ; 6BEA  F6C202
        je L6BF2                        ; 6BED  7403
        cbw                             ; 6BEF  98
        dec cl                          ; 6BF0  FEC9
L6BF2:
        call L6D8F                      ; 6BF2  E89A01
        inc cl                          ; 6BF5  FEC1
        inc cl                          ; 6BF7  FEC1
        ret                             ; 6BF9  C3
L6BFA:
        mov al,byte ptr es:[bx+1h]      ; 6BFA  268A4701
        mov ah,byte ptr es:[bx+2h]      ; 6BFE  268A6702
        call L6D8F                      ; 6C02  E88A01
        mov byte ptr [di-6148h],2Ch     ; 6C05  C685B89E2C
        inc di                          ; 6C0A  47
        mov al,byte ptr es:[bx+3h]      ; 6C0B  268A4703
        call L6D70                      ; 6C0F  E85E01
        mov cl,4h                       ; 6C12  B104
        ret                             ; 6C14  C3
L6C15:
        call L6DBE                      ; 6C15  E8A601
        mov byte ptr [di-6148h],2Ch     ; 6C18  C685B89E2C
        inc di                          ; 6C1D  47
        test dl,1h                      ; 6C1E  F6C201
        je L6C39                        ; 6C21  7416
        push bx                         ; 6C23  53
        push cx                         ; 6C24  51
        xor ch,ch                       ; 6C25  32ED
        add bx,cx                       ; 6C27  03D9
        mov al,byte ptr es:[bx]         ; 6C29  268A07
        mov ah,byte ptr es:[bx+1h]      ; 6C2C  268A6701
        pop cx                          ; 6C30  59
        pop bx                          ; 6C31  5B
        call L6D8F                      ; 6C32  E85A01
        add cl,2h                       ; 6C35  80C102
        ret                             ; 6C38  C3
L6C39:
        push bx                         ; 6C39  53
        push cx                         ; 6C3A  51
        xor ch,ch                       ; 6C3B  32ED
        add bx,cx                       ; 6C3D  03D9
        mov al,byte ptr es:[bx]         ; 6C3F  268A07
        pop cx                          ; 6C42  59
        pop bx                          ; 6C43  5B
        inc cl                          ; 6C44  FEC1
        test dl,2h                      ; 6C46  F6C202
        je L6C50                        ; 6C49  7405
        cbw                             ; 6C4B  98
        call L6D8F                      ; 6C4C  E84001
        ret                             ; 6C4F  C3
L6C50:
        call L6D70                      ; 6C50  E81D01
        ret                             ; 6C53  C3
L6C54:
        mov al,byte ptr es:[bx+3h]      ; 6C54  268A4703
        mov ah,byte ptr es:[bx+4h]      ; 6C58  268A6704
        call L6D8F                      ; 6C5C  E83001
        mov byte ptr [di-6148h],3Ah     ; 6C5F  C685B89E3A
        inc di                          ; 6C64  47
        mov al,byte ptr es:[bx+1h]      ; 6C65  268A4701
        mov ah,byte ptr es:[bx+2h]      ; 6C69  268A6702
        call L6D8F                      ; 6C6D  E81F01
        mov cl,5h                       ; 6C70  B105
        ret                             ; 6C72  C3
L6C73:
        call L6DBE                      ; 6C73  E84801
        mov byte ptr [di-6148h],2Ch     ; 6C76  C685B89E2C
        inc di                          ; 6C7B  47
        push bx                         ; 6C7C  53
        push cx                         ; 6C7D  51
        xor ch,ch                       ; 6C7E  32ED
        add bx,cx                       ; 6C80  03D9
        pop cx                          ; 6C82  59
        test dl,1h                      ; 6C83  F6C201
        je L6C97                        ; 6C86  740F
        mov al,byte ptr es:[bx]         ; 6C88  268A07
        mov ah,byte ptr es:[bx+1h]      ; 6C8B  268A6701
        add cl,2h                       ; 6C8F  80C102
        call L6D8F                      ; 6C92  E8FA00
        pop bx                          ; 6C95  5B
        ret                             ; 6C96  C3
L6C97:
        mov al,byte ptr es:[bx]         ; 6C97  268A07
        inc cl                          ; 6C9A  FEC1
        call L6D70                      ; 6C9C  E8D100
        pop bx                          ; 6C9F  5B
        ret                             ; 6CA0  C3
L6CA1:
        call L6DBE                      ; 6CA1  E81A01
        mov byte ptr [di-6148h],2Ch     ; 6CA4  C685B89E2C
        inc di                          ; 6CA9  47
        push bx                         ; 6CAA  53
        push cx                         ; 6CAB  51
        xor ch,ch                       ; 6CAC  32ED
        add bx,cx                       ; 6CAE  03D9
        mov al,byte ptr es:[bx]         ; 6CB0  268A07
        mov ah,byte ptr es:[bx+1h]      ; 6CB3  268A6701
        pop cx                          ; 6CB7  59
        pop bx                          ; 6CB8  5B
        inc cl                          ; 6CB9  FEC1
        test dl,2h                      ; 6CBB  F6C202
        je L6CC5                        ; 6CBE  7405
        cbw                             ; 6CC0  98
        call L6D8F                      ; 6CC1  E8CB00
        ret                             ; 6CC4  C3
L6CC5:
        call L6D70                      ; 6CC5  E8A800
        ret                             ; 6CC8  C3
L6CC9:
        call L6DBE                      ; 6CC9  E8F200
        mov byte ptr [di-6148h],2Ch     ; 6CCC  C685B89E2C
        inc di                          ; 6CD1  47
        mov al,cl                       ; 6CD2  8AC1
        xor ah,ah                       ; 6CD4  32E4
        mov si,ax                       ; 6CD6  8BF0
        mov al,byte ptr es:[bx+si]      ; 6CD8  268A00
        call L6D70                      ; 6CDB  E89200
        inc cl                          ; 6CDE  FEC1
        call L6870                      ; 6CE0  E88DFB
        ret                             ; 6CE3  C3
L6CE4:
        xor ah,ah                       ; 6CE4  32E4
        and al,7h                       ; 6CE6  2407
        shl al,1                        ; 6CE8  D0E0
        mov si,ax                       ; 6CEA  8BF0
        mov al,byte ptr [si-1F1Ch]      ; 6CEC  8A84E4E0
        mov byte ptr [di-6148h],al      ; 6CF0  8885B89E
        inc di                          ; 6CF4  47
        mov al,byte ptr [si-1F1Bh]      ; 6CF5  8A84E5E0
        mov byte ptr [di-6148h],al      ; 6CF9  8885B89E
        inc di                          ; 6CFD  47
        ret                             ; 6CFE  C3
L6CFF:
        xor ah,ah                       ; 6CFF  32E4
        and al,7h                       ; 6D01  2407
        shl al,1                        ; 6D03  D0E0
        mov si,ax                       ; 6D05  8BF0
        mov al,byte ptr [si-1F2Ch]      ; 6D07  8A84D4E0
        mov byte ptr [di-6148h],al      ; 6D0B  8885B89E
        inc di                          ; 6D0F  47
        mov al,byte ptr [si-1F2Bh]      ; 6D10  8A84D5E0
        mov byte ptr [di-6148h],al      ; 6D14  8885B89E
        inc di                          ; 6D18  47
        ret                             ; 6D19  C3
L6D1A:
        xor ah,ah                       ; 6D1A  32E4
        and al,18h                      ; 6D1C  2418
        shr al,1                        ; 6D1E  D0E8
        shr al,1                        ; 6D20  D0E8
        mov si,ax                       ; 6D22  8BF0
        mov al,byte ptr [si-1F0Ch]      ; 6D24  8A84F4E0
        mov byte ptr [di-6148h],al      ; 6D28  8885B89E
        inc di                          ; 6D2C  47
        mov al,byte ptr [si-1F0Bh]      ; 6D2D  8A84F5E0
        mov byte ptr [di-6148h],al      ; 6D31  8885B89E
        inc di                          ; 6D35  47
        ret                             ; 6D36  C3
L6D37:
        xor ah,ah                       ; 6D37  32E4
        mov al,dh                       ; 6D39  8AC6
        and al,38h                      ; 6D3B  2438
        shr al,1                        ; 6D3D  D0E8
        shr al,1                        ; 6D3F  D0E8
        mov si,ax                       ; 6D41  8BF0
        test dl,1h                      ; 6D43  F6C201
        je L6D52                        ; 6D46  740A
        mov al,byte ptr [si-1F1Ch]      ; 6D48  8A84E4E0
        mov ah,byte ptr [si-1F1Bh]      ; 6D4C  8AA4E5E0
        jmp short L6D5A                 ; 6D50  EB08
L6D52:
        mov al,byte ptr [si-1F2Ch]      ; 6D52  8A84D4E0
        mov ah,byte ptr [si-1F2Bh]      ; 6D56  8AA4D5E0
L6D5A:
        mov word ptr [di-6148h],ax      ; 6D5A  8985B89E
        inc di                          ; 6D5E  47
        inc di                          ; 6D5F  47
        ret                             ; 6D60  C3
L6D61:
        mov al,0h                       ; 6D61  B000
        test dl,1h                      ; 6D63  F6C201
        je L6D6C                        ; 6D66  7404
        call L6CE4                      ; 6D68  E879FF
        ret                             ; 6D6B  C3
L6D6C:
        call L6CFF                      ; 6D6C  E890FF
        ret                             ; 6D6F  C3
L6D70:
        call L11BB                      ; 6D70  E848A4
        db      86h,0E0h                                ; 6D73  xchg   al,ah
        mov word ptr [di-6148h],ax      ; 6D75  8985B89E
        inc di                          ; 6D79  47
        inc di                          ; 6D7A  47
        ret                             ; 6D7B  C3
L6D7C:
        call L6817                      ; 6D7C  E898FA
        mov byte ptr [di-6148h],5Bh     ; 6D7F  C685B89E5B
        inc di                          ; 6D84  47
        call L6D8F                      ; 6D85  E80700
        mov byte ptr [di-6148h],5Dh     ; 6D88  C685B89E5D
        inc di                          ; 6D8D  47
        ret                             ; 6D8E  C3
L6D8F:
        push ax                         ; 6D8F  50
        mov al,ah                       ; 6D90  8AC4
        call L11BB                      ; 6D92  E826A4
        db      86h,0E0h                                ; 6D95  xchg   al,ah
        mov word ptr [di-6148h],ax      ; 6D97  8985B89E
        inc di                          ; 6D9B  47
        inc di                          ; 6D9C  47
        pop ax                          ; 6D9D  58
        call L11BB                      ; 6D9E  E81AA4
        db      86h,0E0h                                ; 6DA1  xchg   al,ah
        mov word ptr [di-6148h],ax      ; 6DA3  8985B89E
        inc di                          ; 6DA7  47
        inc di                          ; 6DA8  47
        ret                             ; 6DA9  C3
L6DAA:
        mov byte ptr [di-6148h],5Bh     ; 6DAA  C685B89E5B
        inc di                          ; 6DAF  47
        mov al,byte ptr es:[bx+1h]      ; 6DB0  268A4701
        call L6D70                      ; 6DB4  E8B9FF
        mov byte ptr [di-6148h],5Dh     ; 6DB7  C685B89E5D
        inc di                          ; 6DBC  47
        ret                             ; 6DBD  C3
L6DBE:
        mov cl,dh                       ; 6DBE  8ACE
        and cl,0C0h                     ; 6DC0  80E1C0
        cmp cl,0C0h                     ; 6DC3  80F9C0
        jne L6DCB                       ; 6DC6  7503
        jmp near ptr L6E95              ; 6DC8  E9CA00
L6DCB:
        mov byte ptr [di-6148h],5Bh     ; 6DCB  C685B89E5B
        inc di                          ; 6DD0  47
        cmp cl,0h                       ; 6DD1  80F900
        jne L6DF1                       ; 6DD4  751B
        mov al,dh                       ; 6DD6  8AC6
        and al,7h                       ; 6DD8  2407
        cmp al,6h                       ; 6DDA  3C06
        jne L6DF1                       ; 6DDC  7513
        mov al,byte ptr es:[bx+2h]      ; 6DDE  268A4702
        mov ah,byte ptr es:[bx+3h]      ; 6DE2  268A6703
        call L6817                      ; 6DE6  E82EFA
        call L6D8F                      ; 6DE9  E8A3FF
        mov cl,4h                       ; 6DEC  B104
        jmp near ptr L6EA8              ; 6DEE  E9B700
L6DF1:
        mov al,dh                       ; 6DF1  8AC6
        and al,7h                       ; 6DF3  2407
        shl al,1                        ; 6DF5  D0E0
        xor ah,ah                       ; 6DF7  32E4
        mov si,ax                       ; 6DF9  8BF0
        call L6829                      ; 6DFB  E82BFA
        mov al,byte ptr [si-1EFCh]      ; 6DFE  8A8404E1
        mov byte ptr [di-6148h],al      ; 6E02  8885B89E
        mov al,byte ptr [si-1EFBh]      ; 6E06  8A8405E1
        mov byte ptr [di-6147h],al      ; 6E0A  8885B99E
        cmp al,50h                      ; 6E0E  3C50
        jne L6E1A                       ; 6E10  7508
        push ax                         ; 6E12  50
        mov ax,ds:[9F82h]               ; 6E13  A1829F
        mov ds:[9EF5h],ax               ; 6E16  A3F59E
        pop ax                          ; 6E19  58
L6E1A:
        inc di                          ; 6E1A  47
        inc di                          ; 6E1B  47
        test dh,4h                      ; 6E1C  F6C604
        jne L6E41                       ; 6E1F  7520
        mov byte ptr [di-6148h],2Bh     ; 6E21  C685B89E2B
        db      81h,0CEh,8h,0h                          ; 6E26  or     si,0x8
        db      81h,0E6h,0Ah,0h                         ; 6E2A  and    si,0xa
        mov al,byte ptr [si-1EFCh]      ; 6E2E  8A8404E1
        mov byte ptr [di-6147h],al      ; 6E32  8885B99E
        mov al,byte ptr [si-1EFBh]      ; 6E36  8A8405E1
        mov byte ptr [di-6146h],al      ; 6E3A  8885BA9E
        add di,3h                       ; 6E3E  83C703
L6E41:
        cmp cl,0h                       ; 6E41  80F900
        jne L6E4A                       ; 6E44  7504
        mov cl,2h                       ; 6E46  B102
        jmp short L6EA8                 ; 6E48  EB5E
L6E4A:
        cmp cl,80h                      ; 6E4A  80F980
        je L6E7C                        ; 6E4D  742D
        mov byte ptr [di-6148h],2Bh     ; 6E4F  C685B89E2B
        mov al,byte ptr es:[bx+2h]      ; 6E54  268A4702
        xor ah,ah                       ; 6E58  32E4
        add word ptr ds:[9EF3h],ax      ; 6E5A  0106F39E
        test al,80h                     ; 6E5E  A880
        je L6E74                        ; 6E60  7412
        mov byte ptr [di-6148h],2Dh     ; 6E62  C685B89E2D
        sub word ptr ds:[9EF3h],ax      ; 6E67  2906F39E
        push ax                         ; 6E6B  50
        cbw                             ; 6E6C  98
        add word ptr ds:[9EF3h],ax      ; 6E6D  0106F39E
        pop ax                          ; 6E71  58
        neg al                          ; 6E72  F6D8
L6E74:
        inc di                          ; 6E74  47
        call L6D70                      ; 6E75  E8F8FE
        mov cl,3h                       ; 6E78  B103
        jmp short L6EA8                 ; 6E7A  EB2C
L6E7C:
        mov byte ptr [di-6148h],2Bh     ; 6E7C  C685B89E2B
        inc di                          ; 6E81  47
        mov al,byte ptr es:[bx+2h]      ; 6E82  268A4702
        mov ah,byte ptr es:[bx+3h]      ; 6E86  268A6703
        add word ptr ds:[9EF3h],ax      ; 6E8A  0106F39E
        call L6D8F                      ; 6E8E  E8FEFE
        mov cl,4h                       ; 6E91  B104
        jmp short L6EA8                 ; 6E93  EB13
L6E95:
        mov al,dh                       ; 6E95  8AC6
        and al,7h                       ; 6E97  2407
        mov cl,2h                       ; 6E99  B102
        test dl,1h                      ; 6E9B  F6C201
        je L6EA4                        ; 6E9E  7404
        call L6CE4                      ; 6EA0  E841FE
        ret                             ; 6EA3  C3
L6EA4:
        call L6CFF                      ; 6EA4  E858FE
        ret                             ; 6EA7  C3
L6EA8:
        mov byte ptr [di-6148h],5Dh     ; 6EA8  C685B89E5D
        inc di                          ; 6EAD  47
        ret                             ; 6EAE  C3
L6EAF:
        push ax                         ; 6EAF  50
        mov al,dh                       ; 6EB0  8AC6
        and al,0C0h                     ; 6EB2  24C0
        cmp al,0C0h                     ; 6EB4  3CC0
        jne L6ECC                       ; 6EB6  7514
        call L67DE                      ; 6EB8  E823F9
        mov di,7h                       ; 6EBB  BF0700
        mov word ptr ds:[9EB8h],4244h   ; 6EBE  C706B89E4442
        call L6961                      ; 6EC4  E89AFA
        mov cl,1h                       ; 6EC7  B101
        stc                             ; 6EC9  F9
        jmp short L6ECD                 ; 6ECA  EB01
L6ECC:
        clc                             ; 6ECC  F8
L6ECD:
        pop ax                          ; 6ECD  58
        ret                             ; 6ECE  C3
L6ECF:
        sub di,ax                       ; 6ECF  2BF8
        push cx                         ; 6ED1  51
        push di                         ; 6ED2  57
        push si                         ; 6ED3  56
        push es                         ; 6ED4  06
        push ds                         ; 6ED5  1E
        pop es                          ; 6ED6  07
        lea si,ds:[9EB8h]               ; 6ED7  8D36B89E
        add si,7h                       ; 6EDB  83C607
        mov di,si                       ; 6EDE  8BFE
        sub di,ax                       ; 6EE0  2BF8
        mov cx,0Fh                      ; 6EE2  B90F00
        cld                             ; 6EE5  FC
        rep movsb                       ; 6EE6  F3A4
        pop es                          ; 6EE8  07
        pop si                          ; 6EE9  5E
        pop di                          ; 6EEA  5F
        pop cx                          ; 6EEB  59
        ret                             ; 6EEC  C3

;--------------------------------------------------------------------
; JUMP TABLES for the operand-format handlers (index = class AND 0Fh)
;--------------------------------------------------------------------
JT_00h:                              ; classes 00h..08h  @6EED
        dw      L6902                ; class 00h
        dw      L6903                ; class 01h
        dw      L6909                ; class 02h
        dw      L692C                ; class 03h
        dw      L6932                ; class 04h
        dw      L6933                ; class 05h
        dw      L6949                ; class 06h
        dw      L6950                ; class 07h
        dw      L6961                ; class 08h
JT_10h:                              ; classes 10h..15h  @6EFF
        dw      L6967                ; class 10h
        dw      L698A                ; class 11h
        dw      L6999                ; class 12h
        dw      L69BB                ; class 13h
        dw      L69C3                ; class 14h
        dw      L69DE                ; class 15h
JT_20h:                              ; classes 20h..28h  @6F0B
        dw      L69E1                ; class 20h
        dw      L6A0A                ; class 21h
        dw      L6A3D                ; class 22h
        dw      L6A54                ; class 23h
        dw      L6A83                ; class 24h
        dw      L6AB2                ; class 25h
        dw      L6AC8                ; class 26h
        dw      L6AD8                ; class 27h
        dw      L6AEE                ; class 28h
JT_30h:                              ; classes 30h..3Ah  @6F1D
        dw      L6B00                ; class 30h
        dw      L6B1F                ; class 31h
        dw      L6B45                ; class 32h
        dw      L6B4C                ; class 33h
        dw      L6B61                ; class 34h
        dw      L6B6E                ; class 35h
        dw      L6B71                ; class 36h
        dw      L6B75                ; class 37h
        dw      L6B91                ; class 38h
        dw      L6BAC                ; class 39h
        dw      L6BFA                ; class 3Ah
JT_40h:                              ; classes 40h..44h  @6F33
        dw      L6C15                ; class 40h
        dw      L6C54                ; class 41h
        dw      L6C73                ; class 42h
        dw      L6CA1                ; class 43h
        dw      L6CC9                ; class 44h
EA_REGS:                             ; @6F3D  addresses of BX,SI?,DI?,BP register images used by L6829
        dw      09F6Eh
        dw      09F74h
        dw      09F7Ah
        dw      09F72h

;--------------------------------------------------------------------
; MNEM4 : 4-char mnemonics, index = mnemonic byte  (@DB4A)
;--------------------------------------------------------------------
MNEM4:
        db      'MOV '                ; 00h
        db      'PUSH'                ; 01h
        db      'POP '                ; 02h
        db      'XCHG'                ; 03h
        db      'IN  '                ; 04h
        db      'OUT '                ; 05h
        db      'XLAT'                ; 06h
        db      'LEA '                ; 07h
        db      'LDS '                ; 08h
        db      'LES '                ; 09h
        db      'LAHF'                ; 0Ah
        db      'SAHF'                ; 0Bh
        db      'POPF'                ; 0Ch
        db      'ADD '                ; 0Dh
        db      'ADC '                ; 0Eh
        db      'INC '                ; 0Fh
        db      'AAA '                ; 10h
        db      'DAA '                ; 11h
        db      'SUB '                ; 12h
        db      'SBB '                ; 13h
        db      'DEC '                ; 14h
        db      'NEG '                ; 15h
        db      'CMP '                ; 16h
        db      'AAS '                ; 17h
        db      'DAS '                ; 18h
        db      'MUL '                ; 19h
        db      'IMUL'                ; 1Ah
        db      'AAM '                ; 1Bh
        db      'DIV '                ; 1Ch
        db      'IDIV'                ; 1Dh
        db      'AAD '                ; 1Eh
        db      'CBW '                ; 1Fh
        db      'CWD '                ; 20h
        db      'NOT '                ; 21h
        db      'SHL '                ; 22h
        db      'SHR '                ; 23h
        db      'SAR '                ; 24h
        db      'ROL '                ; 25h
        db      'ROR '                ; 26h
        db      'RCL '                ; 27h
        db      'RCR '                ; 28h
        db      'AND '                ; 29h
        db      'TEST'                ; 2Ah
        db      'OR  '                ; 2Bh
        db      'XOR '                ; 2Ch
        db      'REP '                ; 2Dh
        db      'MOVS'                ; 2Eh
        db      'CMPS'                ; 2Fh
        db      'SCAS'                ; 30h
        db      'LODS'                ; 31h
        db      'STOS'                ; 32h
        db      'CALL'                ; 33h
        db      'JMP '                ; 34h
        db      'RET '                ; 35h
        db      'JZ  '                ; 36h
        db      'JL  '                ; 37h
        db      'JNG '                ; 38h
        db      'JC  '                ; 39h
        db      'JNA '                ; 3Ah
        db      'JP  '                ; 3Bh
        db      'JO  '                ; 3Ch
        db      'JS  '                ; 3Dh
        db      'JNZ '                ; 3Eh
        db      'JNL '                ; 3Fh
        db      'JG  '                ; 40h
        db      'JNC '                ; 41h
        db      'JA  '                ; 42h
        db      'JNP '                ; 43h
        db      'JNO '                ; 44h
        db      'JNS '                ; 45h
        db      'LOOP'                ; 46h
        db      'JCXZ'                ; 47h
        db      'INT '                ; 48h
        db      'INT3'                ; 49h
        db      'INTO'                ; 4Ah
        db      'IRET'                ; 4Bh
        db      'CLC '                ; 4Ch
        db      'CMC '                ; 4Dh
        db      'STC '                ; 4Eh
        db      'CLD '                ; 4Fh
        db      'STD '                ; 50h
        db      'CLI '                ; 51h
        db      'STI '                ; 52h
        db      'HLT '                ; 53h
        db      'WAIT'                ; 54h
        db      'ESC '                ; 55h
        db      'LOCK'                ; 56h
        db      'DS: '                ; 57h
        db      'CS: '                ; 58h
        db      'ES: '                ; 59h
        db      'SS: '                ; 5Ah
        db      'DB  '                ; 5Bh
        db      'NOP '                ; 5Ch
        db      'SAL '                ; 5Dh
        db      'JE  '                ; 5Eh
        db      'JNGE'                ; 5Fh
        db      'JLE '                ; 60h
        db      'JB  '                ; 61h
        db      'JNAE'                ; 62h
        db      'JBE '                ; 63h
        db      'JPE '                ; 64h
        db      'JNE '                ; 65h
        db      'JGE '                ; 66h
        db      'JNLE'                ; 67h
        db      'JNB '                ; 68h
        db      'JAE '                ; 69h
        db      'JNBE'                ; 6Ah
        db      'JPO '                ; 6Bh
        db      'REPE'                ; 6Ch
        db      'REPZ'                ; 6Dh
        db      'SLDT'                ; 6Eh
        db      'STR '                ; 6Fh
        db      'LLDT'                ; 70h
        db      'LTR '                ; 71h
        db      'VERR'                ; 72h
        db      'VERW'                ; 73h
        db      'SGDT'                ; 74h
        db      'SIDT'                ; 75h
        db      'LGDT'                ; 76h
        db      'LIDT'                ; 77h
        db      'SMSW'                ; 78h
        db      'LMSW'                ; 79h
        db      'LAR '                ; 7Ah
        db      'LSL '                ; 7Bh
        db      'CLTS'                ; 7Ch
        db      'POPA'                ; 7Dh
        db      'ARPL'                ; 7Eh
        db      'INSB'                ; 7Fh
        db      'OUTS'                ; 80h
        db      'INSW'                ; 81h
MNEM6:                                 ; 6-char mnemonics, mnemonic byte 90h..9Ah (@DD52)
        db      'PUSHF '              ; 90h
        db      'LOOPZ '              ; 91h
        db      'LOOPNZ'              ; 92h
        db      'REPNZ '              ; 93h
        db      'LOOPE '              ; 94h
        db      'LOOPNE'              ; 95h
        db      'REPNE '              ; 96h
        db      'PUSHA '              ; 97h
        db      'BOUND '              ; 98h
        db      'ENTER '              ; 99h
        db      'LEAVE '              ; 9Ah
;--------------------------------------------------------------------
; OPTAB1 (@DD94): index = (opcode AND FCh)/2 ; <class,mnemonic>; one entry per opcode quad
;--------------------------------------------------------------------
OPTAB1:
        db      30h,0Dh                        ; +00  class 30h  ADD
        db      81h,80h                        ; +02  class 81h  OUTS
        db      30h,2Bh                        ; +04  class 30h  OR
        db      81h,81h                        ; +06  class 81h  INSW
        db      30h,0Eh                        ; +08  class 30h  ADC
        db      81h,82h                        ; +0A  class 81h  ?
        db      30h,13h                        ; +0C  class 30h  SBB
        db      81h,83h                        ; +0E  class 81h  ?
        db      30h,29h                        ; +10  class 30h  AND
        db      81h,84h                        ; +12  class 81h  ?
        db      30h,12h                        ; +14  class 30h  SUB
        db      81h,85h                        ; +16  class 81h  ?
        db      30h,2Ch                        ; +18  class 30h  XOR
        db      81h,86h                        ; +1A  class 81h  ?
        db      30h,16h                        ; +1C  class 30h  CMP
        db      81h,87h                        ; +1E  class 81h  ?
        db      01h,0Fh                        ; +20  class 01h  INC
        db      01h,0Fh                        ; +22  class 01h  INC
        db      01h,14h                        ; +24  class 01h  DEC
        db      01h,14h                        ; +26  class 01h  DEC
        db      01h,01h                        ; +28  class 01h  PUSH
        db      01h,01h                        ; +2A  class 01h  PUSH
        db      01h,02h                        ; +2C  class 01h  POP
        db      01h,02h                        ; +2E  class 01h  POP
        db      09h,5Bh                        ; +30  class 09h  DB
        db      08h,5Bh                        ; +32  class 08h  DB
        db      09h,5Bh                        ; +34  class 09h  DB
        db      09h,5Bh                        ; +36  class 09h  DB
        db      81h,88h                        ; +38  class 81h  ?
        db      81h,89h                        ; +3A  class 81h  ?
        db      81h,8Ah                        ; +3C  class 81h  ?
        db      81h,8Bh                        ; +3E  class 81h  ?
        db      82h,80h                        ; +40  class 82h  OUTS
        db      80h,80h                        ; +42  class 80h  OUTS
        db      30h,00h                        ; +44  class 30h  MOV
        db      82h,81h                        ; +46  class 82h  INSW
        db      81h,8Ch                        ; +48  class 81h  ?
        db      07h,03h                        ; +4A  class 07h  XCHG
        db      81h,8Dh                        ; +4C  class 81h  ?
        db      81h,8Eh                        ; +4E  class 81h  ?
        db      21h,00h                        ; +50  class 21h  MOV
        db      80h,81h                        ; +52  class 80h  INSW
        db      80h,82h                        ; +54  class 80h  ?
        db      80h,83h                        ; +56  class 80h  ?
        db      20h,00h                        ; +58  class 20h  MOV
        db      20h,00h                        ; +5A  class 20h  MOV
        db      20h,00h                        ; +5C  class 20h  MOV
        db      20h,00h                        ; +5E  class 20h  MOV
        db      81h,8Fh                        ; +60  class 81h  ?
        db      82h,82h                        ; +62  class 82h  ?
        db      81h,90h                        ; +64  class 81h  PUSHF
        db      81h,91h                        ; +66  class 81h  LOOPZ
        db      82h,83h                        ; +68  class 82h  ?
        db      81h,92h                        ; +6A  class 81h  LOOPNZ
        db      12h,55h                        ; +6C  class 12h  ESC
        db      12h,55h                        ; +6E  class 12h  ESC
        db      81h,93h                        ; +70  class 81h  REPNZ
        db      80h,84h                        ; +72  class 80h  ?
        db      81h,94h                        ; +74  class 81h  LOOPE
        db      80h,85h                        ; +76  class 80h  ?
        db      81h,95h                        ; +78  class 81h  LOOPNE
        db      82h,84h                        ; +7A  class 82h  ?
        db      81h,96h                        ; +7C  class 81h  REPNE
        db      82h,85h                        ; +7E  class 82h  ?
;--------------------------------------------------------------------
; GRP_A (@DE14): class 80h escape
;--------------------------------------------------------------------
GRP_A:
        db      30h,2Ah                        ; +00  class 30h  TEST
        db      30h,03h                        ; +02  class 30h  XCHG
        db      05h,2Eh                        ; +04  class 05h  MOVS
        db      05h,2Fh                        ; +06  class 05h  CMPS
        db      24h,2Ah                        ; +08  class 24h  TEST
        db      05h,32h                        ; +0A  class 05h  STOS
        db      05h,31h                        ; +0C  class 05h  LODS
        db      05h,30h                        ; +0E  class 05h  SCAS
        db      10h,04h                        ; +10  class 10h  IN
        db      10h,05h                        ; +12  class 10h  OUT
        db      02h,04h                        ; +14  class 02h  IN
        db      02h,05h                        ; +16  class 02h  OUT
;--------------------------------------------------------------------
; GRP_B (@DE2C): class 81h escape, index=(AH*4+(opcode AND 3))*2
;--------------------------------------------------------------------
GRP_B:
        db      24h,0Dh                        ; +00  class 24h  ADD
        db      24h,0Dh                        ; +02  class 24h  ADD
        db      03h,01h                        ; +04  class 03h  PUSH
        db      03h,02h                        ; +06  class 03h  POP
        db      24h,2Bh                        ; +08  class 24h  OR
        db      24h,2Bh                        ; +0A  class 24h  OR
        db      03h,01h                        ; +0C  class 03h  PUSH
        db      09h,5Bh                        ; +0E  class 09h  DB
        db      24h,0Eh                        ; +10  class 24h  ADC
        db      24h,0Eh                        ; +12  class 24h  ADC
        db      03h,01h                        ; +14  class 03h  PUSH
        db      03h,02h                        ; +16  class 03h  POP
        db      24h,13h                        ; +18  class 24h  SBB
        db      24h,13h                        ; +1A  class 24h  SBB
        db      03h,01h                        ; +1C  class 03h  PUSH
        db      03h,02h                        ; +1E  class 03h  POP
        db      24h,29h                        ; +20  class 24h  AND
        db      24h,29h                        ; +22  class 24h  AND
        db      00h,59h                        ; +24  class 00h  ES:
        db      00h,11h                        ; +26  class 00h  DAA
        db      24h,12h                        ; +28  class 24h  SUB
        db      24h,12h                        ; +2A  class 24h  SUB
        db      00h,58h                        ; +2C  class 00h  CS:
        db      00h,18h                        ; +2E  class 00h  DAS
        db      24h,2Ch                        ; +30  class 24h  XOR
        db      24h,2Ch                        ; +32  class 24h  XOR
        db      00h,5Ah                        ; +34  class 00h  SS:
        db      00h,10h                        ; +36  class 00h  AAA
        db      24h,16h                        ; +38  class 24h  CMP
        db      24h,16h                        ; +3A  class 24h  CMP
        db      00h,57h                        ; +3C  class 00h  DS:
        db      00h,17h                        ; +3E  class 00h  AAS
        db      11h,3Ch                        ; +40  class 11h  JO
        db      11h,44h                        ; +42  class 11h  JNO
        db      11h,39h                        ; +44  class 11h  JC
        db      11h,41h                        ; +46  class 11h  JNC
        db      11h,36h                        ; +48  class 11h  JZ
        db      11h,3Eh                        ; +4A  class 11h  JNZ
        db      11h,3Ah                        ; +4C  class 11h  JNA
        db      11h,42h                        ; +4E  class 11h  JA
        db      11h,3Dh                        ; +50  class 11h  JS
        db      11h,45h                        ; +52  class 11h  JNS
        db      11h,3Bh                        ; +54  class 11h  JP
        db      11h,43h                        ; +56  class 11h  JNP
        db      11h,37h                        ; +58  class 11h  JL
        db      11h,3Fh                        ; +5A  class 11h  JNL
        db      11h,38h                        ; +5C  class 11h  JNG
        db      11h,40h                        ; +5E  class 11h  JG
        db      00h,5Ch                        ; +60  class 00h  NOP
        db      07h,03h                        ; +62  class 07h  XCHG
        db      07h,03h                        ; +64  class 07h  XCHG
        db      07h,03h                        ; +66  class 07h  XCHG
        db      00h,1Fh                        ; +68  class 00h  CBW
        db      00h,20h                        ; +6A  class 00h  CWD
        db      41h,33h                        ; +6C  class 41h  CALL
        db      00h,54h                        ; +6E  class 00h  WAIT
        db      00h,90h                        ; +70  class 00h  PUSHF
        db      00h,0Ch                        ; +72  class 00h  POPF
        db      00h,0Bh                        ; +74  class 00h  SAHF
        db      00h,0Ah                        ; +76  class 00h  LAHF
        db      09h,5Bh                        ; +78  class 09h  DB
        db      09h,5Bh                        ; +7A  class 09h  DB
        db      23h,35h                        ; +7C  class 23h  RET
        db      23h,35h                        ; +7E  class 23h  RET
        db      09h,5Bh                        ; +80  class 09h  DB
        db      09h,5Bh                        ; +82  class 09h  DB
        db      23h,35h                        ; +84  class 23h  RET
        db      23h,35h                        ; +86  class 23h  RET
        db      00h,49h                        ; +88  class 00h  INT3
        db      13h,48h                        ; +8A  class 13h  INT
        db      00h,4Ah                        ; +8C  class 00h  INTO
        db      00h,4Bh                        ; +8E  class 00h  IRET
        db      14h,1Bh                        ; +90  class 14h  AAM
        db      14h,1Eh                        ; +92  class 14h  AAD
        db      08h,5Bh                        ; +94  class 08h  DB
        db      00h,06h                        ; +96  class 00h  XLAT
        db      11h,92h                        ; +98  class 11h  LOOPNZ
        db      11h,91h                        ; +9A  class 11h  LOOPZ
        db      11h,46h                        ; +9C  class 11h  LOOP
        db      11h,47h                        ; +9E  class 11h  JCXZ
        db      22h,33h                        ; +A0  class 22h  CALL
        db      22h,34h                        ; +A2  class 22h  JMP
        db      41h,34h                        ; +A4  class 41h  JMP
        db      11h,34h                        ; +A6  class 11h  JMP
        db      00h,56h                        ; +A8  class 00h  LOCK
        db      08h,5Bh                        ; +AA  class 08h  DB
        db      00h,93h                        ; +AC  class 00h  REPNZ
        db      00h,2Dh                        ; +AE  class 00h  REP
        db      00h,4Ch                        ; +B0  class 00h  CLC
        db      00h,4Eh                        ; +B2  class 00h  STC
        db      00h,51h                        ; +B4  class 00h  CLI
        db      00h,52h                        ; +B6  class 00h  STI
;--------------------------------------------------------------------
; GRP_C (@DEE4): class 82h escape, index=((AH<<5)+((opcode AND 3)<<3)+ModRM.reg)*2
;--------------------------------------------------------------------
GRP_C:
        db      43h,0Dh                        ; +00  class 43h  ADD
        db      43h,2Bh                        ; +02  class 43h  OR
        db      43h,0Eh                        ; +04  class 43h  ADC
        db      43h,13h                        ; +06  class 43h  SBB
        db      43h,29h                        ; +08  class 43h  AND
        db      43h,12h                        ; +0A  class 43h  SUB
        db      43h,2Ch                        ; +0C  class 43h  XOR
        db      43h,16h                        ; +0E  class 43h  CMP
        db      40h,0Dh                        ; +10  class 40h  ADD
        db      40h,2Bh                        ; +12  class 40h  OR
        db      40h,0Eh                        ; +14  class 40h  ADC
        db      40h,13h                        ; +16  class 40h  SBB
        db      40h,29h                        ; +18  class 40h  AND
        db      40h,12h                        ; +1A  class 40h  SUB
        db      40h,2Ch                        ; +1C  class 40h  XOR
        db      40h,16h                        ; +1E  class 40h  CMP
        db      43h,0Dh                        ; +20  class 43h  ADD
        db      08h,5Bh                        ; +22  class 08h  DB
        db      43h,0Eh                        ; +24  class 43h  ADC
        db      43h,13h                        ; +26  class 43h  SBB
        db      08h,5Bh                        ; +28  class 08h  DB
        db      43h,12h                        ; +2A  class 43h  SUB
        db      08h,5Bh                        ; +2C  class 08h  DB
        db      43h,16h                        ; +2E  class 43h  CMP
        db      43h,0Dh                        ; +30  class 43h  ADD
        db      08h,5Bh                        ; +32  class 08h  DB
        db      43h,0Eh                        ; +34  class 43h  ADC
        db      43h,13h                        ; +36  class 43h  SBB
        db      08h,5Bh                        ; +38  class 08h  DB
        db      43h,12h                        ; +3A  class 43h  SUB
        db      08h,5Bh                        ; +3C  class 08h  DB
        db      43h,16h                        ; +3E  class 43h  CMP
        db      31h,00h                        ; +40  class 31h  MOV
        db      31h,00h                        ; +42  class 31h  MOV
        db      31h,00h                        ; +44  class 31h  MOV
        db      31h,00h                        ; +46  class 31h  MOV
        db      08h,5Bh                        ; +48  class 08h  DB
        db      08h,5Bh                        ; +4A  class 08h  DB
        db      08h,5Bh                        ; +4C  class 08h  DB
        db      08h,5Bh                        ; +4E  class 08h  DB
        db      33h,07h                        ; +50  class 33h  LEA
        db      33h,07h                        ; +52  class 33h  LEA
        db      33h,07h                        ; +54  class 33h  LEA
        db      33h,07h                        ; +56  class 33h  LEA
        db      33h,07h                        ; +58  class 33h  LEA
        db      33h,07h                        ; +5A  class 33h  LEA
        db      33h,07h                        ; +5C  class 33h  LEA
        db      33h,07h                        ; +5E  class 33h  LEA
        db      31h,00h                        ; +60  class 31h  MOV
        db      31h,00h                        ; +62  class 31h  MOV
        db      31h,00h                        ; +64  class 31h  MOV
        db      31h,00h                        ; +66  class 31h  MOV
        db      08h,5Bh                        ; +68  class 08h  DB
        db      08h,5Bh                        ; +6A  class 08h  DB
        db      08h,5Bh                        ; +6C  class 08h  DB
        db      08h,5Bh                        ; +6E  class 08h  DB
        db      36h,02h                        ; +70  class 36h  POP
        db      08h,5Bh                        ; +72  class 08h  DB
        db      08h,5Bh                        ; +74  class 08h  DB
        db      08h,5Bh                        ; +76  class 08h  DB
        db      08h,5Bh                        ; +78  class 08h  DB
        db      08h,5Bh                        ; +7A  class 08h  DB
        db      08h,5Bh                        ; +7C  class 08h  DB
        db      08h,5Bh                        ; +7E  class 08h  DB
        db      33h,09h                        ; +80  class 33h  LES
        db      33h,09h                        ; +82  class 33h  LES
        db      33h,09h                        ; +84  class 33h  LES
        db      33h,09h                        ; +86  class 33h  LES
        db      33h,09h                        ; +88  class 33h  LES
        db      33h,09h                        ; +8A  class 33h  LES
        db      33h,09h                        ; +8C  class 33h  LES
        db      33h,09h                        ; +8E  class 33h  LES
        db      33h,08h                        ; +90  class 33h  LDS
        db      33h,08h                        ; +92  class 33h  LDS
        db      33h,08h                        ; +94  class 33h  LDS
        db      33h,08h                        ; +96  class 33h  LDS
        db      33h,08h                        ; +98  class 33h  LDS
        db      33h,08h                        ; +9A  class 33h  LDS
        db      33h,08h                        ; +9C  class 33h  LDS
        db      33h,08h                        ; +9E  class 33h  LDS
        db      42h,00h                        ; +A0  class 42h  MOV
        db      08h,5Bh                        ; +A2  class 08h  DB
        db      08h,5Bh                        ; +A4  class 08h  DB
        db      08h,5Bh                        ; +A6  class 08h  DB
        db      08h,5Bh                        ; +A8  class 08h  DB
        db      08h,5Bh                        ; +AA  class 08h  DB
        db      08h,5Bh                        ; +AC  class 08h  DB
        db      08h,5Bh                        ; +AE  class 08h  DB
        db      42h,00h                        ; +B0  class 42h  MOV
        db      08h,5Bh                        ; +B2  class 08h  DB
        db      08h,5Bh                        ; +B4  class 08h  DB
        db      08h,5Bh                        ; +B6  class 08h  DB
        db      08h,5Bh                        ; +B8  class 08h  DB
        db      08h,5Bh                        ; +BA  class 08h  DB
        db      08h,5Bh                        ; +BC  class 08h  DB
        db      08h,5Bh                        ; +BE  class 08h  DB
        db      37h,25h                        ; +C0  class 37h  ROL
        db      37h,26h                        ; +C2  class 37h  ROR
        db      37h,27h                        ; +C4  class 37h  RCL
        db      37h,28h                        ; +C6  class 37h  RCR
        db      37h,22h                        ; +C8  class 37h  SHL
        db      37h,23h                        ; +CA  class 37h  SHR
        db      08h,5Bh                        ; +CC  class 08h  DB
        db      37h,24h                        ; +CE  class 37h  SAR
        db      37h,25h                        ; +D0  class 37h  ROL
        db      37h,26h                        ; +D2  class 37h  ROR
        db      37h,27h                        ; +D4  class 37h  RCL
        db      37h,28h                        ; +D6  class 37h  RCR
        db      37h,22h                        ; +D8  class 37h  SHL
        db      37h,23h                        ; +DA  class 37h  SHR
        db      08h,5Bh                        ; +DC  class 08h  DB
        db      37h,24h                        ; +DE  class 37h  SAR
        db      37h,25h                        ; +E0  class 37h  ROL
        db      37h,26h                        ; +E2  class 37h  ROR
        db      37h,27h                        ; +E4  class 37h  RCL
        db      37h,28h                        ; +E6  class 37h  RCR
        db      37h,22h                        ; +E8  class 37h  SHL
        db      37h,23h                        ; +EA  class 37h  SHR
        db      08h,5Bh                        ; +EC  class 08h  DB
        db      37h,24h                        ; +EE  class 37h  SAR
        db      37h,25h                        ; +F0  class 37h  ROL
        db      37h,26h                        ; +F2  class 37h  ROR
        db      37h,27h                        ; +F4  class 37h  RCL
        db      37h,28h                        ; +F6  class 37h  RCR
        db      37h,22h                        ; +F8  class 37h  SHL
        db      37h,23h                        ; +FA  class 37h  SHR
        db      08h,5Bh                        ; +FC  class 08h  DB
        db      37h,24h                        ; +FE  class 37h  SAR
        db      00h,53h                        ; +100  class 00h  HLT
        db      00h,53h                        ; +102  class 00h  HLT
        db      00h,53h                        ; +104  class 00h  HLT
        db      00h,53h                        ; +106  class 00h  HLT
        db      00h,53h                        ; +108  class 00h  HLT
        db      00h,53h                        ; +10A  class 00h  HLT
        db      00h,53h                        ; +10C  class 00h  HLT
        db      00h,53h                        ; +10E  class 00h  HLT
        db      00h,4Dh                        ; +110  class 00h  CMC
        db      00h,4Dh                        ; +112  class 00h  CMC
        db      00h,4Dh                        ; +114  class 00h  CMC
        db      00h,4Dh                        ; +116  class 00h  CMC
        db      00h,4Dh                        ; +118  class 00h  CMC
        db      00h,4Dh                        ; +11A  class 00h  CMC
        db      00h,4Dh                        ; +11C  class 00h  CMC
        db      00h,4Dh                        ; +11E  class 00h  CMC
        db      42h,2Ah                        ; +120  class 42h  TEST
        db      08h,5Bh                        ; +122  class 08h  DB
        db      32h,21h                        ; +124  class 32h  NOT
        db      32h,15h                        ; +126  class 32h  NEG
        db      32h,19h                        ; +128  class 32h  MUL
        db      32h,1Ah                        ; +12A  class 32h  IMUL
        db      32h,1Ch                        ; +12C  class 32h  DIV
        db      32h,1Dh                        ; +12E  class 32h  IDIV
        db      42h,2Ah                        ; +130  class 42h  TEST
        db      08h,5Bh                        ; +132  class 08h  DB
        db      32h,21h                        ; +134  class 32h  NOT
        db      32h,15h                        ; +136  class 32h  NEG
        db      32h,19h                        ; +138  class 32h  MUL
        db      32h,1Ah                        ; +13A  class 32h  IMUL
        db      32h,1Ch                        ; +13C  class 32h  DIV
        db      32h,1Dh                        ; +13E  class 32h  IDIV
        db      00h,4Fh                        ; +140  class 00h  CLD
        db      00h,4Fh                        ; +142  class 00h  CLD
        db      00h,4Fh                        ; +144  class 00h  CLD
        db      00h,4Fh                        ; +146  class 00h  CLD
        db      00h,4Fh                        ; +148  class 00h  CLD
        db      00h,4Fh                        ; +14A  class 00h  CLD
        db      00h,4Fh                        ; +14C  class 00h  CLD
        db      00h,4Fh                        ; +14E  class 00h  CLD
        db      00h,50h                        ; +150  class 00h  STD
        db      00h,50h                        ; +152  class 00h  STD
        db      00h,50h                        ; +154  class 00h  STD
        db      00h,50h                        ; +156  class 00h  STD
        db      00h,50h                        ; +158  class 00h  STD
        db      00h,50h                        ; +15A  class 00h  STD
        db      00h,50h                        ; +15C  class 00h  STD
        db      00h,50h                        ; +15E  class 00h  STD
        db      32h,0Fh                        ; +160  class 32h  INC
        db      32h,14h                        ; +162  class 32h  DEC
        db      08h,5Bh                        ; +164  class 08h  DB
        db      08h,5Bh                        ; +166  class 08h  DB
        db      08h,5Bh                        ; +168  class 08h  DB
        db      08h,5Bh                        ; +16A  class 08h  DB
        db      08h,5Bh                        ; +16C  class 08h  DB
        db      08h,5Bh                        ; +16E  class 08h  DB
        db      32h,0Fh                        ; +170  class 32h  INC
        db      32h,14h                        ; +172  class 32h  DEC
        db      38h,33h                        ; +174  class 38h  CALL
        db      38h,33h                        ; +176  class 38h  CALL
        db      38h,34h                        ; +178  class 38h  JMP
        db      38h,34h                        ; +17A  class 38h  JMP
        db      36h,01h                        ; +17C  class 36h  PUSH
        db      08h,5Bh                        ; +17E  class 08h  DB
;--------------------------------------------------------------------
; 0F-prefix (286) tables @E064/E084 and x87 ESC tables @E0A0/E0C0
;--------------------------------------------------------------------
TAB286_ESC:
        db      26h,6Eh                        ; +00  class 26h  SLDT
        db      26h,6Fh                        ; +02  class 26h  STR
        db      26h,70h                        ; +04  class 26h  LLDT
        db      26h,71h                        ; +06  class 26h  LTR
        db      26h,72h                        ; +08  class 26h  VERR
        db      26h,73h                        ; +0A  class 26h  VERW
        db      08h,5Bh                        ; +0C  class 08h  DB
        db      08h,5Bh                        ; +0E  class 08h  DB
        db      28h,74h                        ; +10  class 28h  SGDT
        db      28h,75h                        ; +12  class 28h  SIDT
        db      28h,76h                        ; +14  class 28h  LGDT
        db      28h,77h                        ; +16  class 28h  LIDT
        db      26h,78h                        ; +18  class 26h  SMSW
        db      08h,5Bh                        ; +1A  class 08h  DB
        db      26h,79h                        ; +1C  class 26h  LMSW
        db      08h,5Bh                        ; +1E  class 08h  DB
        db      27h,7Ah                        ; +20  class 27h  LAR
        db      27h,7Bh                        ; +22  class 27h  LSL
        db      08h,5Bh                        ; +24  class 08h  DB
        db      08h,5Bh                        ; +26  class 08h  DB
        db      15h,7Ch                        ; +28  class 15h  CLTS
        db      08h,5Bh                        ; +2A  class 08h  DB
        db      08h,5Bh                        ; +2C  class 08h  DB
        db      08h,5Bh                        ; +2E  class 08h  DB
        db      08h,5Bh                        ; +30  class 08h  DB
        db      08h,5Bh                        ; +32  class 08h  DB
        db      08h,5Bh                        ; +34  class 08h  DB
        db      08h,5Bh                        ; +36  class 08h  DB
        db      08h,5Bh                        ; +38  class 08h  DB
        db      08h,5Bh                        ; +3A  class 08h  DB
        db      00h,97h                        ; +3C  class 00h  PUSHA
        db      00h,7Dh                        ; +3E  class 00h  POPA
        db      33h,98h                        ; +40  class 33h  BOUND
        db      34h,7Eh                        ; +42  class 34h  ARPL
        db      08h,5Bh                        ; +44  class 08h  DB
        db      08h,5Bh                        ; +46  class 08h  DB
        db      08h,5Bh                        ; +48  class 08h  DB
        db      08h,5Bh                        ; +4A  class 08h  DB
        db      25h,01h                        ; +4C  class 25h  PUSH
        db      39h,1Ah                        ; +4E  class 39h  IMUL
        db      25h,01h                        ; +50  class 25h  PUSH
        db      39h,1Ah                        ; +52  class 39h  IMUL
        db      06h,7Fh                        ; +54  class 06h  INSB
        db      06h,81h                        ; +56  class 06h  INSW
        db      05h,80h                        ; +58  class 05h  OUTS
        db      05h,80h                        ; +5A  class 05h  OUTS
        db      44h,25h                        ; +5C  class 44h  ROL
        db      44h,26h                        ; +5E  class 44h  ROR
        db      44h,27h                        ; +60  class 44h  RCL
        db      44h,28h                        ; +62  class 44h  RCR
        db      44h,22h                        ; +64  class 44h  SHL
        db      44h,23h                        ; +66  class 44h  SHR
        db      08h,5Bh                        ; +68  class 08h  DB
        db      44h,24h                        ; +6A  class 44h  SAR
        db      3Ah,99h                        ; +6C  class 3Ah  ENTER
        db      00h,9Ah                        ; +6E  class 00h  LEAVE
;--------------------------------------------------------------------
; REGISTER / ADDRESSING NAME TABLE (@E0D4):  AL CL DL BL AH CH DH BH | AX CX DX BX SP BP SI DI |
;  ES CS SS DS FL IP FS HS? | EA base/index names (BX+SI, BX+DI, BP+SI, BP+DI ...)
;--------------------------------------------------------------------
REGNAMES:
        db      'AL'
        db      'CL'
        db      'DL'
        db      'BL'
        db      'AH'
        db      'CH'
        db      'DH'
        db      'BH'
        db      'AX'
        db      'CX'
        db      'DX'
        db      'BX'
        db      'SP'
        db      'BP'
        db      'SI'
        db      'DI'
        db      'ES'
        db      'CS'
        db      'SS'
        db      'DS'
        db      'FL'
        db      'IP'
        db      'FS'
        db      'HS'
        db      'BX'
        db      'BX'
        db      'BP'
        db      'BP'
        db      'SI'
        db      'DI'
        db      'BP'
        db      'BX'

cseg    ends
        end
