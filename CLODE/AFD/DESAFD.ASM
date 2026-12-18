; ======================================================================
;  AFD.COM  -  "AFD V1.00 (C) Copyright H.-P. Puttkammer 1985"
;  Advanced Fullscreen Debugger (resident-capable, 8086/286)
;  Disassembly of the 65278-byte .COM image (ORG 100h)
;  Generated: recursive-descent from entry points, interrupt handlers and
;  dispatch tables; remaining bytes emitted as DB/DW.
;  Lines starting with DB + ";" comment keep the ORIGINAL bytes where an
;  assembler could choose another (functionally equal) encoding.
;  Every code line carries "; address  bytes" so it can be checked 1:1.
; ======================================================================
        .8086
cseg    segment byte public 'CODE'
        assume  cs:cseg, ds:cseg, es:cseg, ss:cseg
        org     100h

        jmp short start                 ; 0100  EB2E
        db      'AFD V1.00(C) Copyright Puttkammer 1985'                ; 0102
        db      93h,43h,0EDh,9Fh,0EDh,0FAh,37h,0C3h                ; 0128
start:
        cli                             ; 0130  FA
        mov sp,0FFFCh                   ; 0131  BCFCFF
        mov ax,cs                       ; 0134  8CC8
        mov ss,ax                       ; 0136  8ED0
        mov ds,ax                       ; 0138  8ED8
        sti                             ; 013A  FB
        mov ah,30h                      ; 013B  B430
        int 21h                         ; 013D  CD21
        mov ds:[8C5Bh],al               ; 013F  A25B8C
        cmp al,2h                       ; 0142  3C02
        jae L0153                       ; 0144  730D
        lea dx,ds:[0A835h]              ; 0146  8D1635A8
        mov ah,9h                       ; 014A  B409
        int 21h                         ; 014C  CD21
        push cs                         ; 014E  0E
        xor ax,ax                       ; 014F  33C0
        push ax                         ; 0151  50
        retf                            ; 0152  CB
L0153:
        lea dx,ds:[4EDh]                ; 0153  8D16ED04
        mov ax,2522h                    ; 0157  B82225
        int 21h                         ; 015A  CD21
        call init_sub572                ; 015C  E81304
        mov ax,3524h                    ; 015F  B82435
        int 21h                         ; 0162  CD21
        mov word ptr ds:[9F4Fh],bx      ; 0164  891E4F9F
        mov word ptr ds:[9F53h],bx      ; 0168  891E539F
        mov word ptr ds:[9F51h],es      ; 016C  8C06519F
        mov word ptr ds:[9F55h],es      ; 0170  8C06559F
        call chk_resident               ; 0174  E8DB02
        jb L01EE                        ; 0177  7275
        mov ax,3501h                    ; 0179  B80135
        int 21h                         ; 017C  CD21
        mov word ptr ds:[9F27h],bx      ; 017E  891E279F
        mov word ptr ds:[9F29h],es      ; 0182  8C06299F
        mov ax,3502h                    ; 0186  B80235
        int 21h                         ; 0189  CD21
        mov word ptr ds:[9F33h],bx      ; 018B  891E339F
        mov word ptr ds:[9F35h],es      ; 018F  8C06359F
        mov ax,3503h                    ; 0193  B80335
        int 21h                         ; 0196  CD21
        mov word ptr ds:[9F2Bh],bx      ; 0198  891E2B9F
        mov word ptr ds:[9F2Dh],es      ; 019C  8C062D9F
        mov ax,3509h                    ; 01A0  B80935
        int 21h                         ; 01A3  CD21
        mov word ptr ds:[9F37h],bx      ; 01A5  891E379F
        mov word ptr ds:[9F39h],es      ; 01A9  8C06399F
        mov ax,3500h                    ; 01AD  B80035
        int 21h                         ; 01B0  CD21
        mov word ptr ds:[9F3Bh],bx      ; 01B2  891E3B9F
        mov word ptr ds:[9F3Dh],es      ; 01B6  8C063D9F
        mov ax,3505h                    ; 01BA  B80535
        int 21h                         ; 01BD  CD21
        mov word ptr ds:[9F3Fh],bx      ; 01BF  891E3F9F
        mov word ptr ds:[9F41h],es      ; 01C3  8C06419F
        mov ax,3506h                    ; 01C7  B80635
        int 21h                         ; 01CA  CD21
        mov word ptr ds:[9F43h],bx      ; 01CC  891E439F
        mov word ptr ds:[9F45h],es      ; 01D0  8C06459F
        mov ax,3507h                    ; 01D4  B80735
        int 21h                         ; 01D7  CD21
        mov word ptr ds:[9F47h],bx      ; 01D9  891E479F
        mov word ptr ds:[9F49h],es      ; 01DD  8C06499F
        mov ax,350Dh                    ; 01E1  B80D35
        int 21h                         ; 01E4  CD21
        mov word ptr ds:[9F4Bh],bx      ; 01E6  891E4B9F
        mov word ptr ds:[9F4Dh],es      ; 01EA  8C064D9F
L01EE:
        mov ax,351Bh                    ; 01EE  B81B35
        int 21h                         ; 01F1  CD21
        mov word ptr ds:[9F2Fh],bx      ; 01F3  891E2F9F
        mov word ptr ds:[9F31h],es      ; 01F7  8C06319F
        mov dx,4008h                    ; 01FB  BA0840
        mov ax,2501h                    ; 01FE  B80125
        int 21h                         ; 0201  CD21
        lea dx,ds:[4AFFh]               ; 0203  8D16FF4A
        mov ax,2502h                    ; 0207  B80225
        int 21h                         ; 020A  CD21
        mov dx,4001h                    ; 020C  BA0140
        mov ax,2503h                    ; 020F  B80325
        int 21h                         ; 0212  CD21
        lea dx,ds:[4B6Fh]               ; 0214  8D166F4B
        mov ax,2509h                    ; 0218  B80925
        int 21h                         ; 021B  CD21
        mov dx,4AF7h                    ; 021D  BAF74A
        mov ax,251Bh                    ; 0220  B81B25
        int 21h                         ; 0223  CD21
        lea dx,ds:[6367h]               ; 0225  8D166763
        mov ax,2524h                    ; 0229  B82425
        int 21h                         ; 022C  CD21
        lea dx,ds:[3FF1h]               ; 022E  8D16F13F
        mov ax,2500h                    ; 0232  B80025
        int 21h                         ; 0235  CD21
        cmp byte ptr ds:[8C59h],0FCh    ; 0237  803E598CFC
        jne L0262                       ; 023C  7524
        lea dx,ds:[3FC4h]               ; 023E  8D16C43F
        mov ax,2505h                    ; 0242  B80525
        int 21h                         ; 0245  CD21
        lea dx,ds:[3FF9h]               ; 0247  8D16F93F
        mov ax,2506h                    ; 024B  B80625
        int 21h                         ; 024E  CD21
        lea dx,ds:[3FF9h]               ; 0250  8D16F93F
        mov ax,2507h                    ; 0254  B80725
        int 21h                         ; 0257  CD21
        lea dx,ds:[3FDDh]               ; 0259  8D16DD3F
        mov ax,250Dh                    ; 025D  B80D25
        int 21h                         ; 0260  CD21
L0262:
        mov dx,word ptr ds:[9EACh]      ; 0262  8B16AC9E
        mov word ptr ds:[9F70h],dx      ; 0266  8916709F
        mov word ptr ds:[9F5Eh],dx      ; 026A  89165E9F
        mov word ptr ds:[9F58h],dx      ; 026E  8916589F
        mov word ptr ds:[9F76h],dx      ; 0272  8916769F
        mov word ptr ds:[9F68h],dx      ; 0276  8916689F
        mov word ptr ds:[9F6Ah],dx      ; 027A  89166A9F
        mov word ptr ds:[9F7Ch],dx      ; 027E  89167C9F
        mov word ptr ds:[9F82h],dx      ; 0282  8916829F
        mov word ptr ds:[9F84h],100h    ; 0286  C706849F0001
        mov word ptr ds:[9F60h],100h    ; 028C  C706609F0001
        mov word ptr ds:[9F5Ah],100h    ; 0292  C7065A9F0001
        mov si,word ptr ds:[9F80h]      ; 0298  8B36809F
        mov di,9F86h                    ; 029C  BF869F
        mov ds,dx                       ; 029F  8EDA
        push cs                         ; 02A1  0E
        pop es                          ; 02A2  07
        cld                             ; 02A3  FC
        mov cx,8h                       ; 02A4  B90800
        rep movsb                       ; 02A7  F3A4
        push cs                         ; 02A9  0E
        pop ds                          ; 02AA  1F
        call L0751                      ; 02AB  E8A304
        call L0718                      ; 02AE  E86704
        mov es,word ptr ds:[8C65h]      ; 02B1  8E06658C
        call L5CED                      ; 02B5  E8355A
        test byte ptr ds:[9CA7h],80h    ; 02B8  F606A79C80
        jne L02C2                       ; 02BD  7503
        call L07AD                      ; 02BF  E8EB04
L02C2:
        call L0803                      ; 02C2  E83E05
        call reset_iochk_nmi            ; 02C5  E8263F
        call L4241                      ; 02C8  E8763F
        call L4308                      ; 02CB  E83A40
        call L44BF                      ; 02CE  E8EE41
        call L1113                      ; 02D1  E83F0E
        call L5CB2                      ; 02D4  E8DB59
        test byte ptr ds:[9CA7h],80h    ; 02D7  F606A79C80
        je L02E3                        ; 02DC  7405
        mov byte ptr ds:[9CA7h],1h      ; 02DE  C606A79C01
L02E3:
        call L0815                      ; 02E3  E82F05
        call L5CED                      ; 02E6  E8045A
        test byte ptr ds:[8C56h],10h    ; 02E9  F606568C10
        je L02F5                        ; 02EE  7405
        call install_vectors            ; 02F0  E8F300
        jmp short L02F8                 ; 02F3  EB03
L02F5:
        call restore_vectors            ; 02F5  E88B00
L02F8:
        mov byte ptr ds:[8C5Ch],0h      ; 02F8  C6065C8C00
        mov byte ptr ds:[8C5Dh],0h      ; 02FD  C6065D8C00
        call L5CB2                      ; 0302  E8AD59
        mov cx,word ptr ds:[8C80h]      ; 0305  8B0E808C
        mov ah,1h                       ; 0309  B401
        int 10h                         ; 030B  CD10
        and byte ptr ds:[8C68h],0FEh    ; 030D  8026688CFE
        or byte ptr ds:[8C68h],2h       ; 0312  800E688C02
        lea di,ds:[8C70h]               ; 0317  8D3E708C
        mov bl,byte ptr [di+12h]        ; 031B  8A5D12
        xor bh,bh                       ; 031E  32FF
        mov word ptr [bx+di],0h         ; 0320  C7010000
        call L5A50                      ; 0324  E82957
        lea si,ds:[8C69h]               ; 0327  8D36698C
        mov al,byte ptr [si+19h]        ; 032B  8A4419
        mov ds:[8C67h],al               ; 032E  A2678C
        mov al,byte ptr [si]            ; 0331  8A04
        call L59C1                      ; 0333  E88B56
        mov cx,word ptr ds:[8C80h]      ; 0336  8B0E808C
        mov ah,1h                       ; 033A  B401
        int 10h                         ; 033C  CD10
        call L04B8                      ; 033E  E87701
        call restore_vec_sub            ; 0341  E82100
        mov ax,4C00h                    ; 0344  B8004C
        int 21h                         ; 0347  CD21
        push cs                         ; 0349  0E
        pop ds                          ; 034A  1F
        mov byte ptr ds:[8C56h],1h      ; 034B  C606568C01
        call L04B8                      ; 0350  E86501
        call restore_vec_sub            ; 0353  E80F00
        mov dx,word ptr cs:[9EA4h]      ; 0356  2E8B16A49E
        mov ax,cs                       ; 035B  8CC8
        sub dx,ax                       ; 035D  2BD0
        dec dx                          ; 035F  4A
        mov ax,3100h                    ; 0360  B80031
        int 21h                         ; 0363  CD21
restore_vec_sub:
        push es                         ; 0365  06
        push cs                         ; 0366  0E
        pop ds                          ; 0367  1F
        xor ax,ax                       ; 0368  33C0
        mov es,ax                       ; 036A  8EC0
        mov di,88h                      ; 036C  BF8800
        mov si,0Ah                      ; 036F  BE0A00
        cld                             ; 0372  FC
        movsw                           ; 0373  A5
        movsw                           ; 0374  A5
        mov di,90h                      ; 0375  BF9000
        lea si,ds:[9F4Fh]               ; 0378  8D364F9F
        add si,4h                       ; 037C  83C604
        movsw                           ; 037F  A5
        movsw                           ; 0380  A5
        pop es                          ; 0381  07
        ret                             ; 0382  C3
restore_vectors:
        push es                         ; 0383  06
        push di                         ; 0384  57
        push si                         ; 0385  56
        xor ax,ax                       ; 0386  33C0
        mov es,ax                       ; 0388  8EC0
        cld                             ; 038A  FC
        cli                             ; 038B  FA
        mov di,4h                       ; 038C  BF0400
        lea si,ds:[9F27h]               ; 038F  8D36279F
        movsw                           ; 0393  A5
        movsw                           ; 0394  A5
        lea si,ds:[9F33h]               ; 0395  8D36339F
        movsw                           ; 0399  A5
        movsw                           ; 039A  A5
        lea si,ds:[9F2Bh]               ; 039B  8D362B9F
        movsw                           ; 039F  A5
        movsw                           ; 03A0  A5
        mov di,24h                      ; 03A1  BF2400
        lea si,ds:[9F37h]               ; 03A4  8D36379F
        movsw                           ; 03A8  A5
        movsw                           ; 03A9  A5
        mov di,6Ch                      ; 03AA  BF6C00
        lea si,ds:[9F2Fh]               ; 03AD  8D362F9F
        movsw                           ; 03B1  A5
        movsw                           ; 03B2  A5
        mov di,0h                       ; 03B3  BF0000
        lea si,ds:[9F3Bh]               ; 03B6  8D363B9F
        movsw                           ; 03BA  A5
        movsw                           ; 03BB  A5
        cmp byte ptr ds:[8C59h],0FCh    ; 03BC  803E598CFC
        jne L03E1                       ; 03C1  751E
        mov di,14h                      ; 03C3  BF1400
        lea si,ds:[9F3Fh]               ; 03C6  8D363F9F
        movsw                           ; 03CA  A5
        movsw                           ; 03CB  A5
        lea si,ds:[9F43h]               ; 03CC  8D36439F
        movsw                           ; 03D0  A5
        movsw                           ; 03D1  A5
        lea si,ds:[9F47h]               ; 03D2  8D36479F
        movsw                           ; 03D6  A5
        movsw                           ; 03D7  A5
        mov di,34h                      ; 03D8  BF3400
        lea si,ds:[9F4Bh]               ; 03DB  8D364B9F
        movsw                           ; 03DF  A5
        movsw                           ; 03E0  A5
L03E1:
        sti                             ; 03E1  FB
        pop si                          ; 03E2  5E
        pop di                          ; 03E3  5F
        pop es                          ; 03E4  07
        ret                             ; 03E5  C3
install_vectors:
        push es                         ; 03E6  06
        xor ax,ax                       ; 03E7  33C0
        mov es,ax                       ; 03E9  8EC0
        cli                             ; 03EB  FA
        cld                             ; 03EC  FC
        mov bx,word ptr ds:[8C57h]      ; 03ED  8B1E578C
        mov di,4h                       ; 03F1  BF0400
        lea ax,ds:[4008h]               ; 03F4  8D060840
        stosw                           ; 03F8  AB
        mov ax,bx                       ; 03F9  8BC3
        stosw                           ; 03FB  AB
        lea ax,ds:[4AFFh]               ; 03FC  8D06FF4A
L0400:
        stosw                           ; 0400  AB
        mov ax,bx                       ; 0401  8BC3
        stosw                           ; 0403  AB
        lea ax,ds:[4001h]               ; 0404  8D060140
        stosw                           ; 0408  AB
        mov ax,bx                       ; 0409  8BC3
        stosw                           ; 040B  AB
        mov di,24h                      ; 040C  BF2400
        lea ax,ds:[4B6Fh]               ; 040F  8D066F4B
        stosw                           ; 0413  AB
        mov ax,bx                       ; 0414  8BC3
        stosw                           ; 0416  AB
        mov di,0h                       ; 0417  BF0000
        lea ax,ds:[3FF1h]               ; 041A  8D06F13F
        stosw                           ; 041E  AB
        mov ax,bx                       ; 041F  8BC3
        stosw                           ; 0421  AB
        cmp byte ptr ds:[8C59h],0FCh    ; 0422  803E598CFC
        jne L044F                       ; 0427  7526
        mov di,14h                      ; 0429  BF1400
        lea ax,ds:[3FC4h]               ; 042C  8D06C43F
        stosw                           ; 0430  AB
        mov ax,bx                       ; 0431  8BC3
        stosw                           ; 0433  AB
        lea ax,ds:[3FF9h]               ; 0434  8D06F93F
        stosw                           ; 0438  AB
        mov ax,bx                       ; 0439  8BC3
        stosw                           ; 043B  AB
        lea ax,ds:[3FF9h]               ; 043C  8D06F93F
        stosw                           ; 0440  AB
        mov ax,bx                       ; 0441  8BC3
        stosw                           ; 0443  AB
        mov di,34h                      ; 0444  BF3400
        lea ax,ds:[3FDDh]               ; 0447  8D06DD3F
        stosw                           ; 044B  AB
        mov ax,bx                       ; 044C  8BC3
        stosw                           ; 044E  AB
L044F:
        sti                             ; 044F  FB
        pop es                          ; 0450  07
        ret                             ; 0451  C3
chk_resident:
        push ax                         ; 0452  50
        push bx                         ; 0453  53
        push cx                         ; 0454  51
        push di                         ; 0455  57
        push si                         ; 0456  56
        push ds                         ; 0457  1E
        mov ax,3503h                    ; 0458  B80335
        int 21h                         ; 045B  CD21
        mov di,bx                       ; 045D  8BFB
        lea si,ds:[4001h]               ; 045F  8D360140
        mov cx,100h                     ; 0463  B90001
        cld                             ; 0466  FC
        repe cmpsb                      ; 0467  F3A6
        je L047E                        ; 0469  7413
        mov ax,3509h                    ; 046B  B80935
        int 21h                         ; 046E  CD21
        mov di,bx                       ; 0470  8BFB
        lea si,ds:[4B6Fh]               ; 0472  8D366F4B
        mov cx,20h                      ; 0476  B92000
        cld                             ; 0479  FC
        repe cmpsb                      ; 047A  F3A6
        jne L04B0                       ; 047C  7532
L047E:
        mov byte ptr ds:[8C56h],10h     ; 047E  C606568C10
        mov word ptr ds:[8C57h],es      ; 0483  8C06578C
        mov ax,es                       ; 0487  8CC0
        mov ds,ax                       ; 0489  8ED8
        push cs                         ; 048B  0E
        pop es                          ; 048C  07
        lea di,ds:[9F33h]               ; 048D  8D3E339F
        mov si,di                       ; 0491  8BF7
        movsw                           ; 0493  A5
        movsw                           ; 0494  A5
        lea di,ds:[9F37h]               ; 0495  8D3E379F
        mov si,di                       ; 0499  8BF7
        movsw                           ; 049B  A5
        movsw                           ; 049C  A5
        lea di,ds:[9F3Fh]               ; 049D  8D3E3F9F
        mov si,di                       ; 04A1  8BF7
        movsw                           ; 04A3  A5
        movsw                           ; 04A4  A5
        lea di,ds:[9F4Bh]               ; 04A5  8D3E4B9F
        mov si,di                       ; 04A9  8BF7
        movsw                           ; 04AB  A5
        movsw                           ; 04AC  A5
        stc                             ; 04AD  F9
        jmp short L04B1                 ; 04AE  EB01
L04B0:
        clc                             ; 04B0  F8
L04B1:
        pop ds                          ; 04B1  1F
        pop si                          ; 04B2  5E
        pop di                          ; 04B3  5F
        pop cx                          ; 04B4  59
        pop bx                          ; 04B5  5B
        pop ax                          ; 04B6  58
        ret                             ; 04B7  C3
L04B8:
        push es                         ; 04B8  06
        cld                             ; 04B9  FC
        mov cx,0Fh                      ; 04BA  B90F00
        mov ah,3Eh                      ; 04BD  B43E
        mov bx,5h                       ; 04BF  BB0500
L04C2:
        push ax                         ; 04C2  50
        push bx                         ; 04C3  53
        push cx                         ; 04C4  51
        int 21h                         ; 04C5  CD21
        pop cx                          ; 04C7  59
        pop bx                          ; 04C8  5B
        pop ax                          ; 04C9  58
        inc bx                          ; 04CA  43
        loop L04C2                      ; 04CB  E2F5
        mov ah,50h                      ; 04CD  B450
        mov bx,word ptr ds:[9EACh]      ; 04CF  8B1EAC9E
        int 21h                         ; 04D3  CD21
        mov es,word ptr ds:[9EACh]      ; 04D5  8E06AC9E
        mov ah,49h                      ; 04D9  B449
        int 21h                         ; 04DB  CD21
        mov es,word ptr ds:[9EA4h]      ; 04DD  8E06A49E
        mov ah,49h                      ; 04E1  B449
        int 21h                         ; 04E3  CD21
        mov ah,50h                      ; 04E5  B450
        mov bx,cs                       ; 04E7  8CCB
        int 21h                         ; 04E9  CD21
        pop es                          ; 04EB  07
        ret                             ; 04EC  C3
int22_term:
        cli                             ; 04ED  FA
        mov ax,cs                       ; 04EE  8CC8
        mov ds,ax                       ; 04F0  8ED8
        mov ss,ax                       ; 04F2  8ED0
        mov sp,0FFFCh                   ; 04F4  BCFCFF
        mov byte ptr ds:[9EF9h],0h      ; 04F7  C606F99E00
        sti                             ; 04FC  FB
        cld                             ; 04FD  FC
        call L06EA                      ; 04FE  E8E901
        call L06D4                      ; 0501  E8D001
        mov ax,ds:[9F58h]               ; 0504  A1589F
        mov ds:[9F70h],ax               ; 0507  A3709F
        mov ds:[9F5Eh],ax               ; 050A  A35E9F
        mov ax,ds:[9F5Ah]               ; 050D  A15A9F
        mov ds:[9F84h],ax               ; 0510  A3849F
        mov ds:[9F60h],ax               ; 0513  A3609F
        mov ds:[9ED5h],ax               ; 0516  A3D59E
        mov ax,ds:[9F62h]               ; 0519  A1629F
        mov ds:[9F76h],ax               ; 051C  A3769F
        mov ds:[9F7Ch],ax               ; 051F  A37C9F
        mov ax,ds:[9F64h]               ; 0522  A1649F
        mov ds:[9F82h],ax               ; 0525  A3829F
        mov ax,ds:[9F66h]               ; 0528  A1669F
        mov ds:[9F80h],ax               ; 052B  A3809F
        xor ax,ax                       ; 052E  33C0
        mov ds:[9F6Ch],ax               ; 0530  A36C9F
        mov ds:[9F72h],ax               ; 0533  A3729F
        mov ds:[9F78h],ax               ; 0536  A3789F
        mov ds:[9F6Eh],ax               ; 0539  A36E9F
        mov ds:[9F74h],ax               ; 053C  A3749F
        mov ds:[9F7Ah],ax               ; 053F  A37A9F
        mov word ptr ds:[9F8Eh],200h    ; 0542  C7068E9F0002
        push ds                         ; 0548  1E
        mov ds,word ptr ds:[9EACh]      ; 0549  8E1EAC9E
        mov dx,80h                      ; 054D  BA8000
        mov ah,1Ah                      ; 0550  B41A
        int 21h                         ; 0552  CD21
        pop ds                          ; 0554  1F
        call L4A0F                      ; 0555  E8B744
        call L5A7D                      ; 0558  E82255
        call L4241                      ; 055B  E8E33C
        call L4308                      ; 055E  E8A73D
        call L44BF                      ; 0561  E85B3F
        call L1113                      ; 0564  E8AC0B
        call L08B5                      ; 0567  E84B03
        mov al,0FBh                     ; 056A  B0FB
        call L109E                      ; 056C  E82F0B
        jmp near ptr L02E3              ; 056F  E971FD
init_sub572:
        push ds                         ; 0572  1E
        push es                         ; 0573  06
        mov ax,0FFFFh                   ; 0574  B8FFFF
        mov es,ax                       ; 0577  8EC0
        mov si,0Eh                      ; 0579  BE0E00
        mov al,byte ptr es:[si]         ; 057C  268A04
        mov ds:[8C59h],al               ; 057F  A2598C
        cmp al,0FCh                     ; 0582  3CFC
        je L0596                        ; 0584  7410
        mov ax,sp                       ; 0586  8BC4

        db      60h,90h,90h,3Bh,0C4h,74h,0Ch,8Bh,0E0h,0C6h,6h,59h,8Ch,0FCh                ; 0588
L0596:
        mov byte ptr ds:[8BFAh],3h      ; 0596  C606FA8B03
        mov ax,cs                       ; 059B  8CC8
        mov ds:[9EAAh],ax               ; 059D  A3AA9E
        mov ax,5100h                    ; 05A0  B80051
        int 21h                         ; 05A3  CD21
        mov word ptr ds:[9EA2h],bx      ; 05A5  891EA29E
        mov dx,0FFFCh                   ; 05A9  BAFCFF
        add dx,0h                       ; 05AC  83C200
        mov cl,4h                       ; 05AF  B104
        shr dx,cl                       ; 05B1  D3EA
        mov ax,cs                       ; 05B3  8CC8
        cld                             ; 05B5  FC
        add dx,ax                       ; 05B6  03D0
        add dx,4h                       ; 05B8  83C204
        mov word ptr ds:[9EA8h],dx      ; 05BB  8916A89E
        mov bx,dx                       ; 05BF  8BDA
        sub bx,word ptr ds:[9EAAh]      ; 05C1  2B1EAA9E
        mov es,word ptr ds:[9EAAh]      ; 05C5  8E06AA9E
        mov ah,4Ah                      ; 05C9  B44A
        int 21h                         ; 05CB  CD21
        mov bx,0FFFFh                   ; 05CD  BBFFFF
        mov ah,48h                      ; 05D0  B448
        int 21h                         ; 05D2  CD21
        mov ah,48h                      ; 05D4  B448
        int 21h                         ; 05D6  CD21
        mov ds:[9EA4h],ax               ; 05D8  A3A49E
        mov es,ax                       ; 05DB  8EC0
        push es                         ; 05DD  06
        call L06A3                      ; 05DE  E8C200
        push ax                         ; 05E1  50
        mov bx,es                       ; 05E2  8CC3
        add bx,ax                       ; 05E4  03D8
        inc bx                          ; 05E6  43
        mov word ptr ds:[9EACh],bx      ; 05E7  891EAC9E
        mov ax,5000h                    ; 05EB  B80050
        int 21h                         ; 05EE  CD21
        pop bx                          ; 05F0  5B
        pop es                          ; 05F1  07
        mov ah,4Ah                      ; 05F2  B44A
        int 21h                         ; 05F4  CD21
        mov bx,0FFFFh                   ; 05F6  BBFFFF
        mov ah,48h                      ; 05F9  B448
        int 21h                         ; 05FB  CD21
        mov ah,48h                      ; 05FD  B448
        int 21h                         ; 05FF  CD21
        mov dx,ax                       ; 0601  8BD0
        mov ah,26h                      ; 0603  B426
        int 21h                         ; 0605  CD21
        push ds                         ; 0607  1E
        mov ds,word ptr ds:[9EACh]      ; 0608  8E1EAC9E
        mov dx,80h                      ; 060C  BA8000
        mov ah,1Ah                      ; 060F  B41A
        int 21h                         ; 0611  CD21
        pop ds                          ; 0613  1F
        mov es,word ptr ds:[9EACh]      ; 0614  8E06AC9E
        mov bx,word ptr ds:[9EAAh]      ; 0618  8B1EAA9E
        mov word ptr es:[16h],bx        ; 061C  26891E1600
        mov bx,word ptr ds:[9EA4h]      ; 0621  8B1EA49E
        mov word ptr es:[2Ch],bx        ; 0625  26891E2C00
        mov ax,es:[6h]                  ; 062A  26A10600
        mov cx,ax                       ; 062E  8BC8
        sub ax,2h                       ; 0630  2D0200
        mov bx,ax                       ; 0633  8BD8
        mov word ptr es:[bx],0h         ; 0635  26C7070000
        mov ds:[9F80h],ax               ; 063A  A3809F
        mov es:[6h],ax                  ; 063D  26A30600
        mov bx,cx                       ; 0641  8BD9
        sub bx,ax                       ; 0643  2BD8
        mov cl,4h                       ; 0645  B104
        shr bx,cl                       ; 0647  D3EB
        add word ptr es:[8h],bx         ; 0649  26011E0800
        cld                             ; 064E  FC
        mov di,5Dh                      ; 064F  BF5D00
        mov cx,0Bh                      ; 0652  B90B00
        mov al,20h                      ; 0655  B020
        rep stosb                       ; 0657  F3AA
        mov di,6Dh                      ; 0659  BF6D00
        mov cx,0Bh                      ; 065C  B90B00
        rep stosb                       ; 065F  F3AA
        xor ax,ax                       ; 0661  33C0
        mov di,68h                      ; 0663  BF6800
        stosw                           ; 0666  AB
        stosw                           ; 0667  AB
        mov di,78h                      ; 0668  BF7800
        mov cx,44h                      ; 066B  B94400
        rep stosw                       ; 066E  F3AB
        lea ax,ds:[4EDh]                ; 0670  8D06ED04
        mov di,0Ah                      ; 0674  BF0A00
        stosw                           ; 0677  AB
        mov ax,cs                       ; 0678  8CC8
        stosw                           ; 067A  AB
        add di,4h                       ; 067B  83C704
        mov word ptr es:[80h],0D00h     ; 067E  26C7068000000D
        call L068B                      ; 0685  E80300
        pop es                          ; 0688  07
        pop ds                          ; 0689  1F
        ret                             ; 068A  C3
L068B:
        push ds                         ; 068B  1E
        push es                         ; 068C  06
        push cs                         ; 068D  0E
        pop es                          ; 068E  07
        lea di,ds:[9E42h]               ; 068F  8D3E429E
        mov ds,word ptr ds:[9EACh]      ; 0693  8E1EAC9E
        mov si,0h                       ; 0697  BE0000
        mov cx,5Ch                      ; 069A  B95C00
        cld                             ; 069D  FC
        rep movsb                       ; 069E  F3A4
        pop es                          ; 06A0  07
        pop ds                          ; 06A1  1F
        ret                             ; 06A2  C3
L06A3:
        push ds                         ; 06A3  1E
        mov ax,cs:[2Ch]                 ; 06A4  2EA12C00
        mov ds,ax                       ; 06A8  8ED8
        mov cx,0h                       ; 06AA  B90000
        mov si,cx                       ; 06AD  8BF1
        mov di,si                       ; 06AF  8BFE
        cld                             ; 06B1  FC
L06B2:
        lodsb                           ; 06B2  AC
        stosb                           ; 06B3  AA
        inc cx                          ; 06B4  41
        cmp al,0h                       ; 06B5  3C00
        jne L06B2                       ; 06B7  75F9
        lodsb                           ; 06B9  AC
        stosb                           ; 06BA  AA
        inc cx                          ; 06BB  41
        cmp al,0h                       ; 06BC  3C00
        jne L06B2                       ; 06BE  75F2
        pop ds                          ; 06C0  1F
        mov ax,cx                       ; 06C1  8BC1
        mov cl,4h                       ; 06C3  B104
        shr ax,cl                       ; 06C5  D3E8
        inc ax                          ; 06C7  40
        cmp ax,5h                       ; 06C8  3D0500
        jae L06D0                       ; 06CB  7303
        mov ax,5h                       ; 06CD  B80500
L06D0:
        mov ds:[9EA6h],ax               ; 06D0  A3A69E
        ret                             ; 06D3  C3
L06D4:
        push es                         ; 06D4  06
        push cs                         ; 06D5  0E
        pop ds                          ; 06D6  1F
        lea si,ds:[9E42h]               ; 06D7  8D36429E
        mov es,word ptr ds:[9EACh]      ; 06DB  8E06AC9E
        mov di,0h                       ; 06DF  BF0000
        mov cx,5Ch                      ; 06E2  B95C00
        cld                             ; 06E5  FC
        rep movsb                       ; 06E6  F3A4
        pop es                          ; 06E8  07
        ret                             ; 06E9  C3
L06EA:
        push es                         ; 06EA  06
        push cs                         ; 06EB  0E
        pop ds                          ; 06EC  1F
        cld                             ; 06ED  FC
        mov bx,word ptr ds:[9EACh]      ; 06EE  8B1EAC9E
        mov ax,5000h                    ; 06F2  B80050
        int 21h                         ; 06F5  CD21
        mov es,word ptr ds:[9EA4h]      ; 06F7  8E06A49E
        mov bx,word ptr ds:[9EA6h]      ; 06FB  8B1EA69E
        mov ah,4Ah                      ; 06FF  B44A
        int 21h                         ; 0701  CD21
        mov es,word ptr ds:[9EACh]      ; 0703  8E06AC9E
        mov bx,0FFFFh                   ; 0707  BBFFFF
        mov ah,4Ah                      ; 070A  B44A
        int 21h                         ; 070C  CD21
        mov es,word ptr ds:[9EACh]      ; 070E  8E06AC9E
        mov ah,4Ah                      ; 0712  B44A
        int 21h                         ; 0714  CD21
        pop es                          ; 0716  07
        ret                             ; 0717  C3
L0718:
        lea di,ds:[8C69h]               ; 0718  8D3E698C
        call L5C27                      ; 071C  E80855
        lea di,ds:[8C70h]               ; 071F  8D3E708C
        mov bl,byte ptr [di+12h]        ; 0723  8A5D12
        xor bh,bh                       ; 0726  32FF
        mov word ptr [bx+di],0h         ; 0728  C7010000
        cmp byte ptr ds:[8C69h],7h      ; 072C  803E698C07
        je L0750                        ; 0731  741D
        mov word ptr ds:[8C65h],0B800h  ; 0733  C706658C00B8
        mov byte ptr ds:[8C68h],30h     ; 0739  C606688C30
        mov al,3h                       ; 073E  B003
        mov ds:[8C89h],al               ; 0740  A2898C
        mov ah,0h                       ; 0743  B400
        int 10h                         ; 0745  CD10
        mov al,0h                       ; 0747  B000
        mov ds:[8C67h],al               ; 0749  A2678C
        mov ah,5h                       ; 074C  B405
        int 10h                         ; 074E  CD10
L0750:
        ret                             ; 0750  C3
L0751:
        push cx                         ; 0751  51
        push di                         ; 0752  57
        push si                         ; 0753  56
        push es                         ; 0754  06
        mov es,word ptr ds:[9EAAh]      ; 0755  8E06AA9E
        mov si,80h                      ; 0759  BE8000
        mov cl,byte ptr es:[si]         ; 075C  268A0C
        xor ch,ch                       ; 075F  32ED
        jcxz L07A8                      ; 0761  E345
        lea di,ds:[9D8Bh]               ; 0763  8D3E8B9D
        inc si                          ; 0767  46
L0768:
        cmp byte ptr es:[si],20h        ; 0768  26803C20
        jne L0773                       ; 076C  7505
        inc si                          ; 076E  46
        loop L0768                      ; 076F  E2F7
        jcxz L07A8                      ; 0771  E335
L0773:
        cmp byte ptr es:[si],22h        ; 0773  26803C22
        jne L077F                       ; 0777  7506
        inc si                          ; 0779  46
        dec cx                          ; 077A  49
        jcxz L07A8                      ; 077B  E32B
        jmp short L0786                 ; 077D  EB07
L077F:
        mov word ptr [di],204Ch         ; 077F  C7054C20
        add di,2h                       ; 0783  83C702
L0786:
        mov al,byte ptr es:[si]         ; 0786  268A04
        cmp al,22h                      ; 0789  3C22
        jne L078F                       ; 078B  7502
        mov al,0Dh                      ; 078D  B00D
L078F:
        mov byte ptr [di],al            ; 078F  8805
        inc di                          ; 0791  47
        inc si                          ; 0792  46
        loop L0786                      ; 0793  E2F1
        mov byte ptr [di],0Dh           ; 0795  C6050D
        inc di                          ; 0798  47
        mov ax,di                       ; 0799  8BC7
        sub ax,9D8Bh                    ; 079B  2D8B9D
        db      86h,0E0h                                ; 079E  xchg   al,ah
        mov ds:[9D87h],ax               ; 07A0  A3879D
        mov byte ptr ds:[9CA7h],80h     ; 07A3  C606A79C80
L07A8:
        pop es                          ; 07A8  07
        pop si                          ; 07A9  5E
        pop di                          ; 07AA  5F
        pop cx                          ; 07AB  59
        ret                             ; 07AC  C3
L07AD:
        push ax                         ; 07AD  50
        push bx                         ; 07AE  53
        push cx                         ; 07AF  51
        push dx                         ; 07B0  52
        push di                         ; 07B1  57
        push es                         ; 07B2  06
        mov es,word ptr ds:[8C65h]      ; 07B3  8E06658C
        call L5CCB                      ; 07B7  E81155
        call L1305                      ; 07BA  E8480B
        mov di,0C8h                     ; 07BD  BFC800
        lea si,ds:[8CABh]               ; 07C0  8D36AB8C
        mov ah,0Ah                      ; 07C4  B40A
        mov cx,14h                      ; 07C6  B91400
        call L07EA                      ; 07C9  E81E00
        mov ah,7h                       ; 07CC  B407
        mov di,848h                     ; 07CE  BF4808
        mov cx,0Ah                      ; 07D1  B90A00
        call L07EA                      ; 07D4  E81300
        mov di,0F00h                    ; 07D7  BF000F
        call L110A                      ; 07DA  E82D09
        call L1322                      ; 07DD  E8420B
        call L0EF7                      ; 07E0  E81407
        pop es                          ; 07E3  07
        pop di                          ; 07E4  5F
        pop dx                          ; 07E5  5A
        pop cx                          ; 07E6  59
        pop bx                          ; 07E7  5B
        pop ax                          ; 07E8  58
        ret                             ; 07E9  C3
L07EA:
        cld                             ; 07EA  FC
L07EB:
        cmp byte ptr [si],0h            ; 07EB  803C00
        je L0801                        ; 07EE  7411
        push cx                         ; 07F0  51
        push di                         ; 07F1  57
        mov cx,3Ch                      ; 07F2  B93C00
        call L110A                      ; 07F5  E81209
        pop di                          ; 07F8  5F
        pop cx                          ; 07F9  59
        add di,0A0h                     ; 07FA  81C7A000
        loop L07EB                      ; 07FE  E2EB
L0800:
        dec si                          ; 0800  4E
L0801:
        inc si                          ; 0801  46
        ret                             ; 0802  C3
L0803:
        push es                         ; 0803  06
        push cs                         ; 0804  0E
        pop es                          ; 0805  07
        lea di,ds:[8CA9h]               ; 0806  8D3EA98C
        mov cx,7D0h                     ; 080A  B9D007
        mov ax,720h                     ; 080D  B82007
        cld                             ; 0810  FC
        rep stosw                       ; 0811  F3AB
        pop es                          ; 0813  07
        ret                             ; 0814  C3
L0815:
        call L08B5                      ; 0815  E89D00
L0818:
        call L0EF7                      ; 0818  E8DC06
        cmp al,0Dh                      ; 081B  3C0D
        je L0853                        ; 081D  7434
L081F:
        lea dx,ds:[0E99h]               ; 081F  8D16990E
        call L0FB5                      ; 0823  E88F07
        jb L083A                        ; 0826  7212
        call dx                         ; 0828  FFD2
        jae L082F                       ; 082A  7303
        jmp near ptr L08AE              ; 082C  E97F00
L082F:
        or al,al                        ; 082F  0AC0
        jne L0818                       ; 0831  75E5
        cmp ah,3Bh                      ; 0833  80FC3B
        jb L0818                        ; 0836  72E0
        jmp short L081F                 ; 0838  EBE5
L083A:
        cmp al,0h                       ; 083A  3C00
        jne L084E                       ; 083C  7510
        mov byte ptr ds:[9CA1h],0FDh    ; 083E  C606A19CFD
        call L20C1                      ; 0843  E87B18
        call L106B                      ; 0846  E82208
        call L1113                      ; 0849  E8C708
        jmp short L0818                 ; 084C  EBCA
L084E:
        call L5524                      ; 084E  E8D34C
        jmp short L0818                 ; 0851  EBC5
L0853:
        call L0E4F                      ; 0853  E8F905
        call L0E2C                      ; 0856  E8D305
        mov si,0h                       ; 0859  BE0000
        mov cx,25h                      ; 085C  B92500
        call L102A                      ; 085F  E8C807
        jb L08A8                        ; 0862  7244
        call L0DDE                      ; 0864  E87705
        mov al,byte ptr [si-63B4h]      ; 0867  8A844C9C
        cmp al,51h                      ; 086B  3C51
        jne L087D                       ; 086D  750E
        call L091C                      ; 086F  E8AA00
        jb L08AE                        ; 0872  723A
        call L09CD                      ; 0874  E85601
        jae L08B4                       ; 0877  733B
        mov al,47h                      ; 0879  B047
        jmp short L0890                 ; 087B  EB13
L087D:
        cmp al,52h                      ; 087D  3C52
        je L0890                        ; 087F  740F
        push ax                         ; 0881  50
        push cx                         ; 0882  51
        push si                         ; 0883  56
        mov al,3Dh                      ; 0884  B03D
        call L1E74                      ; 0886  E8EB15
        pop si                          ; 0889  5E
        pop cx                          ; 088A  59
        pop ax                          ; 088B  58
        jb L0890                        ; 088C  7202
        mov al,52h                      ; 088E  B052
L0890:
        lea dx,ds:[1338h]               ; 0890  8D163813
        call L0FB5                      ; 0894  E81E07
        jae L08A4                       ; 0897  730B
        mov byte ptr ds:[9CA1h],0FEh    ; 0899  C606A19CFE
        mov word ptr ds:[9CA4h],si      ; 089E  8936A49C
        jmp short L08AE                 ; 08A2  EB0A
L08A4:
        call dx                         ; 08A4  FFD2
        jb L08AE                        ; 08A6  7206
L08A8:
        call L08B5                      ; 08A8  E80A00
        jmp near ptr L0818              ; 08AB  E96AFF
L08AE:
        call L08EF                      ; 08AE  E83E00
        jmp near ptr L0818              ; 08B1  E964FF
L08B4:
        ret                             ; 08B4  C3
L08B5:
        call L55F4                      ; 08B5  E83C4D
        push ds                         ; 08B8  1E
        pop es                          ; 08B9  07
        lea di,ds:[0CC4Ah]              ; 08BA  8D3E4ACC
        add di,32Ch                     ; 08BE  81C72C03
        mov cx,25h                      ; 08C2  B92500
        mov ax,0A20h                    ; 08C5  B8200A
        rep stosw                       ; 08C8  F3AB
        mov es,word ptr ds:[8C65h]      ; 08CA  8E06658C
        mov di,32Ch                     ; 08CE  BF2C03
        mov cx,25h                      ; 08D1  B92500
        push cx                         ; 08D4  51
        push di                         ; 08D5  57
        mov ax,0A20h                    ; 08D6  B8200A
        call L12C5                      ; 08D9  E8E909
        rep stosw                       ; 08DC  F3AB
        sti                             ; 08DE  FB
        pop di                          ; 08DF  5F
        pop cx                          ; 08E0  59
        mov byte ptr ds:[8C5Ch],6h      ; 08E1  C6065C8C06
        mov byte ptr ds:[8C5Dh],5h      ; 08E6  C6065D8C05
        call L5CB2                      ; 08EB  E8C453
        ret                             ; 08EE  C3
L08EF:
        push ax                         ; 08EF  50
        call L20C1                      ; 08F0  E8CE17
        mov di,32Ch                     ; 08F3  BF2C03
        mov ax,ds:[9CA4h]               ; 08F6  A1A49C
        add di,ax                       ; 08F9  03F8
        add di,ax                       ; 08FB  03F8
        add al,6h                       ; 08FD  0406
        mov ds:[8C5Ch],al               ; 08FF  A25C8C
        mov byte ptr ds:[8C5Dh],5h      ; 0902  C6065D8C05
        call L5CB2                      ; 0907  E8A853
        mov es,word ptr ds:[8C65h]      ; 090A  8E06658C
        call L106B                      ; 090E  E85A07
        call L1113                      ; 0911  E8FF07
        mov word ptr ds:[9CA4h],0h      ; 0914  C706A49C0000
        pop ax                          ; 091A  58
        ret                             ; 091B  C3
L091C:
        inc si                          ; 091C  46
        cmp byte ptr [si-63B4h],55h     ; 091D  80BC4C9C55
        jne L097D                       ; 0922  7559
        inc si                          ; 0924  46
        cmp byte ptr [si-63B4h],49h     ; 0925  80BC4C9C49
        jne L097D                       ; 092A  7551
        inc si                          ; 092C  46
        cmp byte ptr [si-63B4h],54h     ; 092D  80BC4C9C54
        jne L097D                       ; 0932  7549
        sub cx,4h                       ; 0934  83E904
        inc si                          ; 0937  46
        call L102A                      ; 0938  E8EF06
        jb L0962                        ; 093B  7225
        cmp byte ptr [si-63B4h],52h     ; 093D  80BC4C9C52
        je L0948                        ; 0942  7404
        mov al,86h                      ; 0944  B086
        jmp short L098F                 ; 0946  EB47
L0948:
        test byte ptr ds:[8C56h],10h    ; 0948  F606568C10
        jne L095F                       ; 094D  7510
        test byte ptr ds:[8C56h],1h     ; 094F  F606568C01
        je L095A                        ; 0954  7404
        mov al,0AEh                     ; 0956  B0AE
        jmp short L098F                 ; 0958  EB35
L095A:
        mov byte ptr ds:[8C56h],2h      ; 095A  C606568C02
L095F:
        clc                             ; 095F  F8
        jmp short L0997                 ; 0960  EB35
L0962:
        test byte ptr ds:[8C56h],1h     ; 0962  F606568C01
        je L097A                        ; 0967  7411
        call L0998                      ; 0969  E82C00
        jb L0976                        ; 096C  7208
        or byte ptr ds:[8C56h],4h       ; 096E  800E568C04
        clc                             ; 0973  F8
        jmp short L0997                 ; 0974  EB21
L0976:
        mov al,0ADh                     ; 0976  B0AD
        jmp short L098F                 ; 0978  EB15
L097A:
        clc                             ; 097A  F8
        jmp short L0997                 ; 097B  EB1A
L097D:
        cmp byte ptr ds:[8C56h],1h      ; 097D  803E568C01
        jne L098D                       ; 0982  7509
        call L0998                      ; 0984  E81100
        jae L098D                       ; 0987  7304
        mov al,0ADh                     ; 0989  B0AD
        jmp short L098F                 ; 098B  EB02
L098D:
        mov al,0FCh                     ; 098D  B0FC
L098F:
        mov ds:[9CA1h],al               ; 098F  A2A19C
        mov word ptr ds:[9CA4h],si      ; 0992  8936A49C
        stc                             ; 0996  F9
L0997:
        ret                             ; 0997  C3
L0998:
        push ax                         ; 0998  50
        push es                         ; 0999  06
        mov ax,cs                       ; 099A  8CC8
        dec ax                          ; 099C  48
        mov es,ax                       ; 099D  8EC0
        add ax,word ptr es:[3h]         ; 099F  2603060300
        inc ax                          ; 09A4  40
        mov es,ax                       ; 09A5  8EC0
        cmp byte ptr es:[0h],5Ah        ; 09A7  26803E00005A
        jne L09B6                       ; 09AD  7507
        cmp word ptr es:[1h],ax         ; 09AF  2639060100
        jb L09C9                        ; 09B4  7213
L09B6:
        cmp byte ptr es:[0h],4Dh        ; 09B6  26803E00004D
        jne L09C6                       ; 09BC  7508
        cmp byte ptr es:[1h],0h         ; 09BE  26803E010000
        je L09C9                        ; 09C4  7403
L09C6:
        stc                             ; 09C6  F9
        jmp short L09CA                 ; 09C7  EB01
L09C9:
        clc                             ; 09C9  F8
L09CA:
        pop es                          ; 09CA  07
        pop ax                          ; 09CB  58
        ret                             ; 09CC  C3
L09CD:
        push ax                         ; 09CD  50
        push si                         ; 09CE  56
        push di                         ; 09CF  57
        test byte ptr ds:[8C56h],2h     ; 09D0  F606568C02
        jne L0A1E                       ; 09D5  7547
        test byte ptr ds:[8C56h],4h     ; 09D7  F606568C04
        jne L09E1                       ; 09DC  7503
        jmp near ptr L0A6F              ; 09DE  E98E00
L09E1:
        lea si,ds:[0A85Dh]              ; 09E1  8D365DA8
        lea di,ds:[8CA9h]               ; 09E5  8D3EA98C
        cld                             ; 09E9  FC
L09EA:
        lodsb                           ; 09EA  AC
        or al,al                        ; 09EB  0AC0
        je L09F7                        ; 09ED  7408
        cmp al,byte ptr [di]            ; 09EF  3A05
        jne L0A07                       ; 09F1  7514
        inc di                          ; 09F3  47
        inc di                          ; 09F4  47
        jmp short L09EA                 ; 09F5  EBF3
L09F7:
        push es                         ; 09F7  06
        push ds                         ; 09F8  1E
        pop es                          ; 09F9  07
        mov ax,720h                     ; 09FA  B82007
        mov cx,0A0h                     ; 09FD  B9A000
        lea di,ds:[8CA9h]               ; 0A00  8D3EA98C
        rep stosw                       ; 0A04  F3AB
        pop es                          ; 0A06  07
L0A07:
        mov ax,ds:[9F60h]               ; 0A07  A1609F
        mov ds:[9F84h],ax               ; 0A0A  A3849F
        mov ax,ds:[9F5Eh]               ; 0A0D  A15E9F
        mov ds:[9F70h],ax               ; 0A10  A3709F
        call L5CED                      ; 0A13  E8D752
        call restore_vectors            ; 0A16  E86AF9
        call L0A74                      ; 0A19  E85800
        jmp short L0A5A                 ; 0A1C  EB3C
L0A1E:
        push cs                         ; 0A1E  0E
        pop ax                          ; 0A1F  58
        mov ds:[9F70h],ax               ; 0A20  A3709F
        mov ds:[9F76h],ax               ; 0A23  A3769F
        mov word ptr ds:[9F7Ch],es      ; 0A26  8C067C9F
        lea ax,ds:[349h]                ; 0A2A  8D064903
        mov ds:[9F84h],ax               ; 0A2E  A3849F
        mov ax,1h                       ; 0A31  B80100
        call L5887                      ; 0A34  E8504E
        call L0803                      ; 0A37  E8C9FD
        push es                         ; 0A3A  06
        push ds                         ; 0A3B  1E
        pop es                          ; 0A3C  07
        lea di,ds:[8CA9h]               ; 0A3D  8D3EA98C
        lea si,ds:[0A85Dh]              ; 0A41  8D365DA8
        mov ah,0Ch                      ; 0A45  B40C
        push di                         ; 0A47  57
        call L110A                      ; 0A48  E8BF06
        pop di                          ; 0A4B  5F
        add di,0A0h                     ; 0A4C  81C7A000
        call L110A                      ; 0A50  E8B706
        pop es                          ; 0A53  07
        mov word ptr ds:[8C70h],300h    ; 0A54  C706708C0003
L0A5A:
        lea si,ds:[9F4Fh]               ; 0A5A  8D364F9F
        mov ax,word ptr [si+4h]         ; 0A5E  8B4404
        mov word ptr [si],ax            ; 0A61  8904
        mov ax,word ptr [si+6h]         ; 0A63  8B4406
        mov word ptr [si+2h],ax         ; 0A66  894402
        call L7688                      ; 0A69  E81C6C
        stc                             ; 0A6C  F9
        jmp short L0A70                 ; 0A6D  EB01
L0A6F:
        clc                             ; 0A6F  F8
L0A70:
        pop di                          ; 0A70  5F
        pop si                          ; 0A71  5E
        pop ax                          ; 0A72  58
        ret                             ; 0A73  C3
L0A74:
        push ax                         ; 0A74  50
        push bx                         ; 0A75  53
        push cx                         ; 0A76  51
        push es                         ; 0A77  06
        mov es,word ptr ds:[9EAAh]      ; 0A78  8E06AA9E
        mov ah,49h                      ; 0A7C  B449
        int 21h                         ; 0A7E  CD21
        mov ax,cs                       ; 0A80  8CC8
        mov bx,ax                       ; 0A82  8BD8
        dec ax                          ; 0A84  48
        mov cx,64h                      ; 0A85  B96400
L0A88:
        dec ax                          ; 0A88  48
        mov es,ax                       ; 0A89  8EC0
        cmp bx,word ptr es:[1h]         ; 0A8B  263B1E0100
        je L0A96                        ; 0A90  7404
        loop L0A88                      ; 0A92  E2F4
        jmp short L0A9D                 ; 0A94  EB07
L0A96:
        inc ax                          ; 0A96  40
        mov es,ax                       ; 0A97  8EC0
        mov ah,49h                      ; 0A99  B449
        int 21h                         ; 0A9B  CD21
L0A9D:
        pop es                          ; 0A9D  07
        pop cx                          ; 0A9E  59
        pop bx                          ; 0A9F  5B
        pop ax                          ; 0AA0  58
        ret                             ; 0AA1  C3
L0AA2:
        push bx                         ; 0AA2  53
        push di                         ; 0AA3  57
        push es                         ; 0AA4  06
        call L0E4F                      ; 0AA5  E8A703
        call L0B60                      ; 0AA8  E8B500
        jae L0AB5                       ; 0AAB  7308
        call L20A9                      ; 0AAD  E8F915
        call L109E                      ; 0AB0  E8EB05
        jmp short L0ACF                 ; 0AB3  EB1A
L0AB5:
        call L20E2                      ; 0AB5  E82A16
        mov si,500h                     ; 0AB8  BE0005
        call L1252                      ; 0ABB  E89407
        mov word ptr ds:[9F84h],bx      ; 0ABE  891E849F
        mov byte ptr ds:[9FCDh],0h      ; 0AC2  C606CD9F00
        mov byte ptr ds:[9EF9h],2h      ; 0AC7  C606F99E02
        call L3EC2                      ; 0ACC  E8F333
L0ACF:
        call L5CB2                      ; 0ACF  E8E051
        xor ax,ax                       ; 0AD2  33C0
        pop es                          ; 0AD4  07
        pop di                          ; 0AD5  5F
        pop bx                          ; 0AD6  5B
        ret                             ; 0AD7  C3
L0AD8:
        push bx                         ; 0AD8  53
        push di                         ; 0AD9  57
        push si                         ; 0ADA  56
        push es                         ; 0ADB  06
        call L0E4F                      ; 0ADC  E87003
        call L0B60                      ; 0ADF  E87E00
        jae L0AE9                       ; 0AE2  7305
        call L20A9                      ; 0AE4  E8C215
        jmp short L0B53                 ; 0AE7  EB6A
L0AE9:
        mov si,500h                     ; 0AE9  BE0005
        call L1252                      ; 0AEC  E86307
        mov word ptr ds:[9F84h],bx      ; 0AEF  891E849F
        mov es,word ptr ds:[9F70h]      ; 0AF3  8E06709F
        call L658C                      ; 0AF7  E8925A
        add bx,cx                       ; 0AFA  03D9
        mov al,ds:[9EB8h]               ; 0AFC  A0B89E
        cmp al,4Ah                      ; 0AFF  3C4A
        je L0B3B                        ; 0B01  7438
        mov ah,byte ptr ds:[9EB9h]      ; 0B03  8A26B99E
        cmp ax,4952h                    ; 0B07  3D5249
        je L0B3B                        ; 0B0A  742F
        mov al,ds:[9EBAh]               ; 0B0C  A0BA9E
        cmp ax,4554h                    ; 0B0F  3D5445
        je L0B3B                        ; 0B12  7427
        cmp ax,533Ah                    ; 0B14  3D3A53
        je L0B1E                        ; 0B17  7405
        cmp ax,4F43h                    ; 0B19  3D434F
        jne L0B23                       ; 0B1C  7505
L0B1E:
        call L658C                      ; 0B1E  E86B5A
        add bx,cx                       ; 0B21  03D9
L0B23:
        mov dx,word ptr ds:[9F70h]      ; 0B23  8B16709F
        mov word ptr ds:[9FC8h],bx      ; 0B27  891EC89F
        mov word ptr ds:[9FCAh],dx      ; 0B2B  8916CA9F
        mov byte ptr ds:[9FCDh],1h      ; 0B2F  C606CD9F01
        mov byte ptr ds:[9EF9h],8h      ; 0B34  C606F99E08
        jmp short L0B40                 ; 0B39  EB05
L0B3B:
        mov byte ptr ds:[9EF9h],0Ah     ; 0B3B  C606F99E0A
L0B40:
        call L20E2                      ; 0B40  E89F15
        call L20C1                      ; 0B43  E87B15
        call L3EC2                      ; 0B46  E87933
        jae L0B56                       ; 0B49  730B
        call L20A9                      ; 0B4B  E85B15
        call L5CB2                      ; 0B4E  E86151
        mov al,0BFh                     ; 0B51  B0BF
L0B53:
        call L109E                      ; 0B53  E84805
L0B56:
        call L5CB2                      ; 0B56  E85951
        xor ax,ax                       ; 0B59  33C0
        pop es                          ; 0B5B  07
        pop si                          ; 0B5C  5E
        pop di                          ; 0B5D  5F
        pop bx                          ; 0B5E  5B
        ret                             ; 0B5F  C3
L0B60:
        push di                         ; 0B60  57
        push es                         ; 0B61  06
        mov es,word ptr ds:[9F82h]      ; 0B62  8E06829F
        mov di,word ptr ds:[9F80h]      ; 0B66  8B3E809F
        sub di,2h                       ; 0B6A  83EF02
        mov al,byte ptr es:[di]         ; 0B6D  268A05
        mov ah,byte ptr es:[di+1h]      ; 0B70  268A6501
        neg al                          ; 0B74  F6D8
        neg ah                          ; 0B76  F6DC
        mov byte ptr es:[di],al         ; 0B78  268805
        mov byte ptr es:[di+1h],ah      ; 0B7B  26886501
        cmp al,byte ptr es:[di]         ; 0B7F  263A05
        jne L0B8A                       ; 0B82  7506
        cmp ah,byte ptr es:[di+1h]      ; 0B84  263A6501
        je L0B90                        ; 0B88  7406
L0B8A:
        mov al,0A9h                     ; 0B8A  B0A9
        stc                             ; 0B8C  F9
        jmp short L0B98                 ; 0B8D  EB09

        db      90h                ; 0B8F
L0B90:
        neg byte ptr es:[di]            ; 0B90  26F61D
        neg byte ptr es:[di+1h]         ; 0B93  26F65D01
        clc                             ; 0B97  F8
L0B98:
        pop es                          ; 0B98  07
        pop di                          ; 0B99  5F
        ret                             ; 0B9A  C3
L0B9B:
        push cx                         ; 0B9B  51
        push si                         ; 0B9C  56
        mov es,word ptr ds:[8C65h]      ; 0B9D  8E06658C
        mov di,32Ch                     ; 0BA1  BF2C03
        mov si,9CA9h                    ; 0BA4  BEA99C
        mov al,ds:[9CA8h]               ; 0BA7  A0A89C
        xor ah,ah                       ; 0BAA  32E4
        mov cx,25h                      ; 0BAC  B92500
        mul cx                          ; 0BAF  F7E1
        add si,ax                       ; 0BB1  03F0
        cld                             ; 0BB3  FC
        mov ah,0Ah                      ; 0BB4  B40A
        call L12C5                      ; 0BB6  E80C07
L0BB9:
        lodsb                           ; 0BB9  AC
        stosw                           ; 0BBA  AB
        loop L0BB9                      ; 0BBB  E2FC
        sti                             ; 0BBD  FB
        cmp byte ptr ds:[9CA8h],0h      ; 0BBE  803EA89C00
        je L0BCB                        ; 0BC3  7406
        dec byte ptr ds:[9CA8h]         ; 0BC5  FE0EA89C
        jmp short L0BD0                 ; 0BC9  EB05
L0BCB:
        mov byte ptr ds:[9CA8h],5h      ; 0BCB  C606A89C05
L0BD0:
        call L555D                      ; 0BD0  E88A49
        xor ax,ax                       ; 0BD3  33C0
        pop si                          ; 0BD5  5E
        pop cx                          ; 0BD6  59
        ret                             ; 0BD7  C3
L0BD8:
        test byte ptr ds:[8C68h],1h     ; 0BD8  F606688C01
        je L0BF3                        ; 0BDD  7414
        call L0E4F                      ; 0BDF  E86D02
        call L5A50                      ; 0BE2  E86B4E
        call L0EF7                      ; 0BE5  E80F03
        call L5A7D                      ; 0BE8  E8924E
        call L1113                      ; 0BEB  E82505
        call L5CB2                      ; 0BEE  E8C150
        jmp short L0BF8                 ; 0BF1  EB05
L0BF3:
        mov al,0FDh                     ; 0BF3  B0FD
        call L109E                      ; 0BF5  E8A604
L0BF8:
        xor ax,ax                       ; 0BF8  33C0
        ret                             ; 0BFA  C3
L0BFB:
        call L0E4F                      ; 0BFB  E85102
        call L0E74                      ; 0BFE  E87302
        call L4BF5                      ; 0C01  E8F13F
        call L0E85                      ; 0C04  E87E02
        clc                             ; 0C07  F8
        ret                             ; 0C08  C3
L0C09:
        call L0E4F                      ; 0C09  E84302
        call L0E74                      ; 0C0C  E86502
        mov al,1h                       ; 0C0F  B001
        call L4F08                      ; 0C11  E8F442
        call L0E85                      ; 0C14  E86E02
        clc                             ; 0C17  F8
        ret                             ; 0C18  C3
L0C19:
        call L0E4F                      ; 0C19  E83302
        call L0E74                      ; 0C1C  E85502
        mov al,2h                       ; 0C1F  B002
        call L4F08                      ; 0C21  E8E442
        call L0E85                      ; 0C24  E85E02
        clc                             ; 0C27  F8
        ret                             ; 0C28  C3
L0C29:
        call L0E4F                      ; 0C29  E82302
        call L0E74                      ; 0C2C  E84502
        mov al,1h                       ; 0C2F  B001
        call L4F08                      ; 0C31  E8D442
        call L0E85                      ; 0C34  E84E02
        clc                             ; 0C37  F8
        ret                             ; 0C38  C3
L0C39:
        push bx                         ; 0C39  53
        push di                         ; 0C3A  57
        push si                         ; 0C3B  56
        push es                         ; 0C3C  06
        call L0E4F                      ; 0C3D  E80F02
        call L0C4D                      ; 0C40  E80A00
        call L1113                      ; 0C43  E8CD04
        xor ax,ax                       ; 0C46  33C0
        pop es                          ; 0C48  07
        pop si                          ; 0C49  5E
        pop di                          ; 0C4A  5F
        pop bx                          ; 0C4B  5B
        ret                             ; 0C4C  C3
L0C4D:
        call L20E2                      ; 0C4D  E89214
        mov si,5A0h                     ; 0C50  BEA005
        call L1252                      ; 0C53  E8FC05
        mov word ptr ds:[9ED5h],bx      ; 0C56  891ED59E
        call L44BF                      ; 0C5A  E86238
        ret                             ; 0C5D  C3
L0C5E:
        push bx                         ; 0C5E  53
        push cx                         ; 0C5F  51
        push di                         ; 0C60  57
        push si                         ; 0C61  56
        push es                         ; 0C62  06
        call L0E4F                      ; 0C63  E8E901
        call L0C74                      ; 0C66  E80B00
        call L1113                      ; 0C69  E8A704
        xor ax,ax                       ; 0C6C  33C0
        pop es                          ; 0C6E  07
        pop si                          ; 0C6F  5E
        pop di                          ; 0C70  5F
        pop cx                          ; 0C71  59
        pop bx                          ; 0C72  5B
        ret                             ; 0C73  C3
L0C74:
        mov ax,ds                       ; 0C74  8CD8
        mov es,ax                       ; 0C76  8EC0
        lea si,ds:[0CC4Ah]              ; 0C78  8D364ACC
        mov di,si                       ; 0C7C  8BFE
        add si,960h                     ; 0C7E  81C66009
        add di,460h                     ; 0C82  81C76004
        mov cx,2Ch                      ; 0C86  B92C00
        cld                             ; 0C89  FC
        rep movsw                       ; 0C8A  F3A5
        mov si,460h                     ; 0C8C  BE6004
        call L1252                      ; 0C8F  E8C005
        mov es,word ptr ds:[9F70h]      ; 0C92  8E06709F
        call L658C                      ; 0C96  E8F358
        add bx,cx                       ; 0C99  03D9
        mov word ptr ds:[9ED5h],bx      ; 0C9B  891ED59E
        call L44BF                      ; 0C9F  E81D38
        ret                             ; 0CA2  C3
L0CA3:
        push bx                         ; 0CA3  53
        push cx                         ; 0CA4  51
        push di                         ; 0CA5  57
        push si                         ; 0CA6  56
        push es                         ; 0CA7  06
        call L0E4F                      ; 0CA8  E8A401
        call L0CC0                      ; 0CAB  E81200
        jb L0CB5                        ; 0CAE  7205
        call L1113                      ; 0CB0  E86004
        jmp short L0CB8                 ; 0CB3  EB03
L0CB5:
        call L109E                      ; 0CB5  E8E603
L0CB8:
        xor ax,ax                       ; 0CB8  33C0
        pop es                          ; 0CBA  07
        pop si                          ; 0CBB  5E
        pop di                          ; 0CBC  5F
        pop cx                          ; 0CBD  59
        pop bx                          ; 0CBE  5B
        ret                             ; 0CBF  C3
L0CC0:
        mov si,460h                     ; 0CC0  BE6004
        cmp byte ptr [si-33B6h],20h     ; 0CC3  80BC4ACC20
        jne L0CCE                       ; 0CC8  7504
        add si,0A0h                     ; 0CCA  81C6A000
L0CCE:
        call L1252                      ; 0CCE  E88105
        mov es,word ptr ds:[9F70h]      ; 0CD1  8E06709F
        mov cx,8h                       ; 0CD5  B90800
L0CD8:
        mov word ptr ds:[9ED5h],bx      ; 0CD8  891ED59E
        call L0D9C                      ; 0CDC  E8BD00
        jb L0CEB                        ; 0CDF  720A
        sub bx,ax                       ; 0CE1  2BD8
        loop L0CD8                      ; 0CE3  E2F3
        call L0D36                      ; 0CE5  E84E00
        clc                             ; 0CE8  F8
        jmp short L0CED                 ; 0CE9  EB02
L0CEB:
        mov al,84h                      ; 0CEB  B084
L0CED:
        ret                             ; 0CED  C3
L0CEE:
        push bx                         ; 0CEE  53
        push cx                         ; 0CEF  51
        push di                         ; 0CF0  57
        push si                         ; 0CF1  56
        push es                         ; 0CF2  06
        call L0E4F                      ; 0CF3  E85901
        call L0D0B                      ; 0CF6  E81200
        jb L0D00                        ; 0CF9  7205
        call L1113                      ; 0CFB  E81504
        jmp short L0D03                 ; 0CFE  EB03
L0D00:
        call L109E                      ; 0D00  E89B03
L0D03:
        xor ax,ax                       ; 0D03  33C0
        pop es                          ; 0D05  07
        pop si                          ; 0D06  5E
        pop di                          ; 0D07  5F
        pop cx                          ; 0D08  59
        pop bx                          ; 0D09  5B
        ret                             ; 0D0A  C3
L0D0B:
        mov si,460h                     ; 0D0B  BE6004
        mov ah,byte ptr [si-33B6h]      ; 0D0E  8AA44ACC
        cmp ah,20h                      ; 0D12  80FC20
        jne L0D1B                       ; 0D15  7504
        add si,0A0h                     ; 0D17  81C6A000
L0D1B:
        call L1252                      ; 0D1B  E83405
        mov word ptr ds:[9ED5h],bx      ; 0D1E  891ED59E
        mov es,word ptr ds:[9F70h]      ; 0D22  8E06709F
        call L0D9C                      ; 0D26  E87300
        jb L0D33                        ; 0D29  7208
        sub bx,ax                       ; 0D2B  2BD8
        call L0D36                      ; 0D2D  E80600
        clc                             ; 0D30  F8
        jmp short L0D35                 ; 0D31  EB02
L0D33:
        mov al,84h                      ; 0D33  B084
L0D35:
        ret                             ; 0D35  C3
L0D36:
        push dx                         ; 0D36  52
        call L658C                      ; 0D37  E85258
        mov di,460h                     ; 0D3A  BF6004
        mov al,bh                       ; 0D3D  8AC7
        call L11BB                      ; 0D3F  E87904
        mov byte ptr [di-33B6h],ah      ; 0D42  88A54ACC
        mov byte ptr [di-33B4h],al      ; 0D46  88854CCC
        mov al,bl                       ; 0D4A  8AC3
        call L11BB                      ; 0D4C  E86C04
        mov byte ptr [di-33B2h],ah      ; 0D4F  88A54ECC
        mov byte ptr [di-33B0h],al      ; 0D53  888550CC
        add di,0Ah                      ; 0D57  83C70A
        mov dl,cl                       ; 0D5A  8AD1
        jcxz L0D72                      ; 0D5C  E314
L0D5E:
        mov al,byte ptr es:[bx]         ; 0D5E  268A07
        call L11BB                      ; 0D61  E85704
        mov byte ptr [di-33B6h],ah      ; 0D64  88A54ACC
        mov byte ptr [di-33B4h],al      ; 0D68  88854CCC
        add di,4h                       ; 0D6C  83C704
        inc bx                          ; 0D6F  43
        loop L0D5E                      ; 0D70  E2EC
L0D72:
        mov cl,7h                       ; 0D72  B107
        sub cl,dl                       ; 0D74  2ACA
        shl cl,1                        ; 0D76  D0E1
        jcxz L0D84                      ; 0D78  E30A
L0D7A:
        mov byte ptr [di-33B6h],20h     ; 0D7A  C6854ACC20
        add di,2h                       ; 0D7F  83C702
        loop L0D7A                      ; 0D82  E2F6
L0D84:
        mov cl,18h                      ; 0D84  B118
        mov si,0h                       ; 0D86  BE0000
L0D89:
        mov al,byte ptr [si-6148h]      ; 0D89  8A84B89E
        inc si                          ; 0D8D  46
        add di,2h                       ; 0D8E  83C702
        mov byte ptr [di-33B6h],al      ; 0D91  88854ACC
        loop L0D89                      ; 0D95  E2F2
        call L44BF                      ; 0D97  E82537
        pop dx                          ; 0D9A  5A
        ret                             ; 0D9B  C3
L0D9C:
        push bx                         ; 0D9C  53
        push cx                         ; 0D9D  51
        push dx                         ; 0D9E  52
        mov bx,word ptr ds:[9ED5h]      ; 0D9F  8B1ED59E
        mov dx,20h                      ; 0DA3  BA2000
        cmp dx,bx                       ; 0DA6  3BD3
        jb L0DAC                        ; 0DA8  7202
        mov dx,bx                       ; 0DAA  8BD3
L0DAC:
        mov bx,word ptr ds:[9ED5h]      ; 0DAC  8B1ED59E
        mov word ptr ds:[9EF0h],dx      ; 0DB0  8916F09E
        sub bx,dx                       ; 0DB4  2BDA
        mov es,word ptr ds:[9F70h]      ; 0DB6  8E06709F
L0DBA:
        call L658C                      ; 0DBA  E8CF57
        add bx,cx                       ; 0DBD  03D9
        cmp bx,word ptr ds:[9ED5h]      ; 0DBF  3B1ED59E
        jb L0DBA                        ; 0DC3  72F5
        je L0DD7                        ; 0DC5  7410
        mov dx,word ptr ds:[9EF0h]      ; 0DC7  8B16F09E
        inc dx                          ; 0DCB  42
        cmp dx,50h                      ; 0DCC  83FA50
        jb L0DAC                        ; 0DCF  72DB
        mov cx,1h                       ; 0DD1  B90100
        stc                             ; 0DD4  F9
        jmp short L0DD8                 ; 0DD5  EB01
L0DD7:
        clc                             ; 0DD7  F8
L0DD8:
        mov ax,cx                       ; 0DD8  8BC1
        pop dx                          ; 0DDA  5A
        pop cx                          ; 0DDB  59
        pop bx                          ; 0DDC  5B
        ret                             ; 0DDD  C3
L0DDE:
        push ax                         ; 0DDE  50
        push bx                         ; 0DDF  53
        push cx                         ; 0DE0  51
        push di                         ; 0DE1  57
        push si                         ; 0DE2  56
        push es                         ; 0DE3  06
        push ds                         ; 0DE4  1E
        pop es                          ; 0DE5  07
        cmp byte ptr ds:[9CA8h],5h      ; 0DE6  803EA89C05
        je L0DF3                        ; 0DEB  7406
        inc byte ptr ds:[9CA8h]         ; 0DED  FE06A89C
        jmp short L0DF8                 ; 0DF1  EB05
L0DF3:
        mov byte ptr ds:[9CA8h],0h      ; 0DF3  C606A89C00
L0DF8:
        mov si,9C4Ch                    ; 0DF8  BE4C9C
        mov di,9CA9h                    ; 0DFB  BFA99C
        mov al,ds:[9CA8h]               ; 0DFE  A0A89C
        xor ah,ah                       ; 0E01  32E4
        mov cx,25h                      ; 0E03  B92500
        mul cx                          ; 0E06  F7E1
        add di,ax                       ; 0E08  03F8
        cld                             ; 0E0A  FC
        rep movsb                       ; 0E0B  F3A4
        mov si,0h                       ; 0E0D  BE0000
        mov cx,25h                      ; 0E10  B92500
L0E13:
        mov al,byte ptr [si-63B4h]      ; 0E13  8A844C9C
        cmp al,27h                      ; 0E17  3C27
        je L0E25                        ; 0E19  740A
        call L0FAA                      ; 0E1B  E88C01
        mov byte ptr [si-63B4h],al      ; 0E1E  88844C9C
        inc si                          ; 0E22  46
        loop L0E13                      ; 0E23  E2EE
L0E25:
        pop es                          ; 0E25  07
        pop si                          ; 0E26  5E
        pop di                          ; 0E27  5F
        pop cx                          ; 0E28  59
        pop bx                          ; 0E29  5B
        pop ax                          ; 0E2A  58
        ret                             ; 0E2B  C3
L0E2C:
        push ax                         ; 0E2C  50
        push cx                         ; 0E2D  51
        push di                         ; 0E2E  57
        push si                         ; 0E2F  56
        push ds                         ; 0E30  1E
        push es                         ; 0E31  06
        push ds                         ; 0E32  1E
        pop es                          ; 0E33  07
        mov ax,ds:[8C65h]               ; 0E34  A1658C
        mov ds,ax                       ; 0E37  8ED8
        lea di,ds:[9C4Ch]               ; 0E39  8D3E4C9C
        mov si,32Ch                     ; 0E3D  BE2C03
        mov cx,25h                      ; 0E40  B92500
        cld                             ; 0E43  FC
L0E44:
        lodsw                           ; 0E44  AD
        stosb                           ; 0E45  AA
        loop L0E44                      ; 0E46  E2FC
        pop es                          ; 0E48  07
        pop ds                          ; 0E49  1F
        pop si                          ; 0E4A  5E
        pop di                          ; 0E4B  5F
        pop cx                          ; 0E4C  59
        pop ax                          ; 0E4D  58
        ret                             ; 0E4E  C3
L0E4F:
        push cx                         ; 0E4F  51
        push di                         ; 0E50  57
        push si                         ; 0E51  56
        push es                         ; 0E52  06
        push ds                         ; 0E53  1E
        push ds                         ; 0E54  1E
        pop es                          ; 0E55  07
        lea di,ds:[0CC4Ah]              ; 0E56  8D3E4ACC
        mov si,32Ch                     ; 0E5A  BE2C03
        add di,si                       ; 0E5D  03FE
        mov cx,word ptr ds:[8C65h]      ; 0E5F  8B0E658C
        call L12C5                      ; 0E63  E85F04
        mov ds,cx                       ; 0E66  8ED9
        mov cx,25h                      ; 0E68  B92500
        rep movsw                       ; 0E6B  F3A5
        sti                             ; 0E6D  FB
        pop ds                          ; 0E6E  1F
        pop es                          ; 0E6F  07
        pop si                          ; 0E70  5E
        pop di                          ; 0E71  5F
        pop cx                          ; 0E72  59
        ret                             ; 0E73  C3
L0E74:
        push ax                         ; 0E74  50
        mov ah,byte ptr ds:[8C5Ch]      ; 0E75  8A265C8C
        mov al,ds:[8C5Dh]               ; 0E79  A05D8C
        mov ds:[8C5Eh],ax               ; 0E7C  A35E8C
        mov word ptr ds:[8C60h],di      ; 0E7F  893E608C
        pop ax                          ; 0E83  58
        ret                             ; 0E84  C3
L0E85:
        push ax                         ; 0E85  50
        mov ax,ds:[8C5Eh]               ; 0E86  A15E8C
        mov byte ptr ds:[8C5Ch],ah      ; 0E89  88265C8C
        mov ds:[8C5Dh],al               ; 0E8D  A25D8C
        mov di,word ptr ds:[8C60h]      ; 0E90  8B3E608C
        call L5CB2                      ; 0E94  E81B4E
        pop ax                          ; 0E97  58
        ret                             ; 0E98  C3

T0E99:
        dw      8h                ; 0E99
        dw      L54A0                ; 0E9B
        dw      1Bh                ; 0E9D
        dw      L5487                ; 0E9F
        dw      5200h                ; 0EA1
        dw      L55CA                ; 0EA3
        dw      L5300                ; 0EA5
        dw      L563F                ; 0EA7
        dw      L4D00                ; 0EA9
        dw      L54FD                ; 0EAB
        dw      L4B00                ; 0EAD
        dw      L54D6                ; 0EAF
        dw      L3B00                ; 0EB1
        dw      L0AA2                ; 0EB3
        dw      3C00h                ; 0EB5
        dw      L0AD8                ; 0EB7
        dw      3D00h                ; 0EB9
        dw      L0B9B                ; 0EBB
        dw      L3E00                ; 0EBD
        dw      L1783                ; 0EBF
        dw      L3F00                ; 0EC1
        dw      6F45h                ; 0EC3
        dw      4000h                ; 0EC5
        dw      L0BD8                ; 0EC7
        dw      4100h                ; 0EC9
        dw      L0BFB                ; 0ECB
        dw      L4200                ; 0ECD
        dw      L0C19                ; 0ECF
        dw      4300h                ; 0ED1
        dw      L0C29                ; 0ED3
        dw      4400h                ; 0ED5
        dw      L0C09                ; 0ED7
        dw      L6300                ; 0ED9
        dw      L2AA3                ; 0EDB
        dw      4700h                ; 0EDD
        dw      L55B0                ; 0EDF
        dw      4F00h                ; 0EE1
        dw      L555D                ; 0EE3
        dw      L4800                ; 0EE5
        dw      L0CEE                ; 0EE7
        dw      L5000                ; 0EE9
        dw      L0C39                ; 0EEB
        dw      L4900                ; 0EED
        dw      L0CA3                ; 0EEF
        dw      5100h                ; 0EF1
        dw      L0C5E                ; 0EF3
        dw      0h                ; 0EF5
L0EF7:
        test byte ptr ds:[9CA7h],1h     ; 0EF7  F606A79C01
        je L0F33                        ; 0EFC  7435
        push bx                         ; 0EFE  53
        mov bx,word ptr ds:[9D87h]      ; 0EFF  8B1E879D
L0F03:
        cmp bh,bl                       ; 0F03  3AFB
        je L0F2D                        ; 0F05  7426
        mov ah,bh                       ; 0F07  8AE7
        xor bh,bh                       ; 0F09  32FF
        mov al,byte ptr [bx-6275h]      ; 0F0B  8A878B9D
        inc bl                          ; 0F0F  FEC3
        mov bh,ah                       ; 0F11  8AFC
        mov word ptr ds:[9D87h],bx      ; 0F13  891E879D
        cmp al,0Ah                      ; 0F17  3C0A
        je L0F03                        ; 0F19  74E8
        cmp al,1Ah                      ; 0F1B  3C1A
        je L0F03                        ; 0F1D  74E4
        xor ah,ah                       ; 0F1F  32E4
        cmp al,23h                      ; 0F21  3C23
        jne L0F2A                       ; 0F23  7505
        call L0F4C                      ; 0F25  E82400
        jb L0F2D                        ; 0F28  7203
L0F2A:
        pop bx                          ; 0F2A  5B
        jmp short L0F4B                 ; 0F2B  EB1E
L0F2D:
        pop bx                          ; 0F2D  5B
        and byte ptr ds:[9CA7h],0FEh    ; 0F2E  8026A79CFE
L0F33:
        mov ah,1h                       ; 0F33  B401
        int 16h                         ; 0F35  CD16
        je L0F33                        ; 0F37  74FA
        mov ah,0h                       ; 0F39  B400
        int 16h                         ; 0F3B  CD16
        or ah,al                        ; 0F3D  0AE0
        je L0F33                        ; 0F3F  74F2
        test byte ptr ds:[9CA7h],2h     ; 0F41  F606A79C02
        je L0F4B                        ; 0F46  7403
        call L0F6C                      ; 0F48  E82100
L0F4B:
        ret                             ; 0F4B  C3
L0F4C:
        cmp bh,bl                       ; 0F4C  3AFB
        je L0F67                        ; 0F4E  7417
        mov al,bh                       ; 0F50  8AC7
        xor bh,bh                       ; 0F52  32FF
        mov ah,byte ptr [bx-6275h]      ; 0F54  8AA78B9D
        inc bl                          ; 0F58  FEC3
        mov bh,al                       ; 0F5A  8AF8
        mov word ptr ds:[9D87h],bx      ; 0F5C  891E879D
        add ah,0Ah                      ; 0F60  80C40A
        xor al,al                       ; 0F63  32C0
        jmp short L0F6A                 ; 0F65  EB03
L0F67:
        stc                             ; 0F67  F9
        jmp short L0F6B                 ; 0F68  EB01
L0F6A:
        clc                             ; 0F6A  F8
L0F6B:
        ret                             ; 0F6B  C3
L0F6C:
        push ax                         ; 0F6C  50
        push bx                         ; 0F6D  53
        mov bx,word ptr ds:[9D87h]      ; 0F6E  8B1E879D
        db      86h,0DFh                                ; 0F72  xchg   bh,bl
        xor bh,bh                       ; 0F74  32FF
        or al,al                        ; 0F76  0AC0
        jne L0F86                       ; 0F78  750C
        mov byte ptr [bx-6275h],23h     ; 0F7A  C6878B9D23
        inc bl                          ; 0F7F  FEC3
        sub ah,0Ah                      ; 0F81  80EC0A
        db      86h,0C4h                                ; 0F84  xchg   ah,al
L0F86:
        mov byte ptr [bx-6275h],al      ; 0F86  88878B9D
        inc bl                          ; 0F8A  FEC3
        db      86h,0FBh                                ; 0F8C  xchg   bl,bh
        mov word ptr ds:[9D87h],bx      ; 0F8E  891E879D
        cmp bh,7Eh                      ; 0F92  80FF7E
        jb L0FA7                        ; 0F95  7210
        and byte ptr ds:[9CA7h],0FCh    ; 0F97  8026A79CFC
        mov byte ptr ds:[9CA1h],0C6h    ; 0F9C  C606A19CC6
        call L10C6                      ; 0FA1  E82201
        call L126F                      ; 0FA4  E8C802
L0FA7:
        pop bx                          ; 0FA7  5B
        pop ax                          ; 0FA8  58
        ret                             ; 0FA9  C3
L0FAA:
        cmp al,60h                      ; 0FAA  3C60
        jb L0FB4                        ; 0FAC  7206
        cmp al,7Ah                      ; 0FAE  3C7A
        ja L0FB4                        ; 0FB0  7702
        sub al,20h                      ; 0FB2  2C20
L0FB4:
        ret                             ; 0FB4  C3
L0FB5:
        push di                         ; 0FB5  57
        push es                         ; 0FB6  06
        push ds                         ; 0FB7  1E
        pop es                          ; 0FB8  07
        mov di,dx                       ; 0FB9  8BFA
        or al,al                        ; 0FBB  0AC0
        je L0FC2                        ; 0FBD  7403
        mov ah,0h                       ; 0FBF  B400
        cld                             ; 0FC1  FC
L0FC2:
        cmp word ptr [di],0h            ; 0FC2  833D00
        je L0FD4                        ; 0FC5  740D
        scasw                           ; 0FC7  AF
        je L0FCF                        ; 0FC8  7405
        add di,2h                       ; 0FCA  83C702
        jmp short L0FC2                 ; 0FCD  EBF3
L0FCF:
        mov dx,word ptr [di]            ; 0FCF  8B15
        clc                             ; 0FD1  F8
        jmp short L0FD5                 ; 0FD2  EB01
L0FD4:
        stc                             ; 0FD4  F9
L0FD5:
        pop es                          ; 0FD5  07
        pop di                          ; 0FD6  5F
        ret                             ; 0FD7  C3
L0FD8:
        inc di                          ; 0FD8  47
        inc si                          ; 0FD9  46
        dec cx                          ; 0FDA  49
        jbe L0FFE                       ; 0FDB  7621
        mov al,byte ptr [di]            ; 0FDD  8A05
        or al,al                        ; 0FDF  0AC0
        je L0FFE                        ; 0FE1  741B
        cmp byte ptr [si-63B4h],al      ; 0FE3  38844C9C
        je L0FD8                        ; 0FE7  74EF
        cmp byte ptr [si-63B4h],20h     ; 0FE9  80BC4C9C20
        je L0FFE                        ; 0FEE  740E
        cmp byte ptr [si-63B4h],2Ch     ; 0FF0  80BC4C9C2C
        jne L0FFB                       ; 0FF5  7504
        inc si                          ; 0FF7  46
        dec cx                          ; 0FF8  49
        jmp short L0FFE                 ; 0FF9  EB03
L0FFB:
        stc                             ; 0FFB  F9
        jmp short L1000                 ; 0FFC  EB02
L0FFE:
        xor ax,ax                       ; 0FFE  33C0
L1000:
        ret                             ; 1000  C3
L1001:
        call L100A                      ; 1001  E80600
        jb L1009                        ; 1004  7203
        call L102A                      ; 1006  E82100
L1009:
        ret                             ; 1009  C3
L100A:
        jcxz L1013                      ; 100A  E307
        clc                             ; 100C  F8
        inc si                          ; 100D  46
        dec cx                          ; 100E  49
        jne L1014                       ; 100F  7503
        inc cx                          ; 1011  41
        dec si                          ; 1012  4E
L1013:
        stc                             ; 1013  F9
L1014:
        ret                             ; 1014  C3
L1015:
        call L102A                      ; 1015  E81200
        jb L1029                        ; 1018  720F
        cmp byte ptr [si-63B4h],2Ch     ; 101A  80BC4C9C2C
        jne L1028                       ; 101F  7507
        inc si                          ; 1021  46
        dec cx                          ; 1022  49
        call L102A                      ; 1023  E80400
        jb L1029                        ; 1026  7201
L1028:
        clc                             ; 1028  F8
L1029:
        ret                             ; 1029  C3
L102A:
        jcxz L103C                      ; 102A  E310
        push ax                         ; 102C  50
        push cx                         ; 102D  51
        push si                         ; 102E  56
L102F:
        cmp byte ptr [si-63B4h],20h     ; 102F  80BC4C9C20
        jne L103E                       ; 1034  7508
        inc si                          ; 1036  46
        loop L102F                      ; 1037  E2F6
        pop si                          ; 1039  5E
        pop cx                          ; 103A  59
        pop ax                          ; 103B  58
L103C:
        stc                             ; 103C  F9
        ret                             ; 103D  C3
L103E:
        pop ax                          ; 103E  58
        pop ax                          ; 103F  58
        clc                             ; 1040  F8
        pop ax                          ; 1041  58
        ret                             ; 1042  C3
L1043:
        push ax                         ; 1043  50
        push cx                         ; 1044  51
        push di                         ; 1045  57
        push es                         ; 1046  06
        mov es,word ptr ds:[8C65h]      ; 1047  8E06658C
        mov di,0F00h                    ; 104B  BF000F
        mov cx,0Ah                      ; 104E  B90A00
        call L12C5                      ; 1051  E87102
        jmp short L105A                 ; 1054  EB04
L1056:
        mov ax,720h                     ; 1056  B82007
        stosw                           ; 1059  AB
L105A:
        mov ah,7h                       ; 105A  B407
        lodsb                           ; 105C  AC
        stosw                           ; 105D  AB
        mov ah,70h                      ; 105E  B470
        call L110A                      ; 1060  E8A700
        loop L1056                      ; 1063  E2F1
        sti                             ; 1065  FB
        pop es                          ; 1066  07
        pop di                          ; 1067  5F
        pop cx                          ; 1068  59
        pop ax                          ; 1069  58
        ret                             ; 106A  C3
L106B:
        push ax                         ; 106B  50
        push cx                         ; 106C  51
        push di                         ; 106D  57
        push si                         ; 106E  56
        push es                         ; 106F  06
        and byte ptr ds:[9CA7h],0FEh    ; 1070  8026A79CFE
        call L10C6                      ; 1075  E84E00
        jb L1093                        ; 1078  7219
        mov cx,ax                       ; 107A  8BC8
        call L126F                      ; 107C  E8F001
L107F:
        mov ah,1h                       ; 107F  B401
        int 16h                         ; 1081  CD16
        je L107F                        ; 1083  74FA
        mov es,word ptr ds:[8C65h]      ; 1085  8E06658C
        mov di,word ptr ds:[9CA2h]      ; 1089  8B3EA29C
        mov ax,720h                     ; 108D  B82007
        cld                             ; 1090  FC
        rep stosw                       ; 1091  F3AB
L1093:
        mov byte ptr ds:[9CA1h],0FFh    ; 1093  C606A19CFF
        pop es                          ; 1098  07
        pop si                          ; 1099  5E
        pop di                          ; 109A  5F
        pop cx                          ; 109B  59
        pop ax                          ; 109C  58
        ret                             ; 109D  C3
L109E:
        push ax                         ; 109E  50
        push bx                         ; 109F  53
        push cx                         ; 10A0  51
        push dx                         ; 10A1  52
        push di                         ; 10A2  57
        push si                         ; 10A3  56
        push ds                         ; 10A4  1E
        push es                         ; 10A5  06
        sti                             ; 10A6  FB
        call L0E4F                      ; 10A7  E8A5FD
        call L20C1                      ; 10AA  E81410
        mov ds:[9CA1h],al               ; 10AD  A2A19C
        call L106B                      ; 10B0  E8B8FF
        call L1113                      ; 10B3  E85D00
        mov byte ptr ds:[9CA1h],0FFh    ; 10B6  C606A19CFF
        xor ax,ax                       ; 10BB  33C0
        pop es                          ; 10BD  07
        pop ds                          ; 10BE  1F
        pop si                          ; 10BF  5E
        pop di                          ; 10C0  5F
        pop dx                          ; 10C1  5A
        pop cx                          ; 10C2  59
        pop bx                          ; 10C3  5B
        pop ax                          ; 10C4  58
        ret                             ; 10C5  C3
L10C6:
        push cx                         ; 10C6  51
        push di                         ; 10C7  57
        push si                         ; 10C8  56
        push es                         ; 10C9  06
        mov ax,ds                       ; 10CA  8CD8
        mov es,ax                       ; 10CC  8EC0
        lea di,ds:[0ACFDh]              ; 10CE  8D3EFDAC
        lea cx,ds:[0B85Ah]              ; 10D2  8D0E5AB8
        sub cx,di                       ; 10D6  2BCF
        mov al,ds:[9CA1h]               ; 10D8  A0A19C
        cld                             ; 10DB  FC
        repne scasb                     ; 10DC  F2AE
        jcxz L1104                      ; 10DE  E324
        mov si,di                       ; 10E0  8BF7
        mov es,word ptr ds:[8C65h]      ; 10E2  8E06658C
        mov di,word ptr ds:[9CA2h]      ; 10E6  8B3EA29C
        mov ah,8Ch                      ; 10EA  B48C
        mov cx,46h                      ; 10EC  B94600
L10EF:
        lodsb                           ; 10EF  AC
        or al,al                        ; 10F0  0AC0
        je L10F7                        ; 10F2  7403
        stosw                           ; 10F4  AB
        loop L10EF                      ; 10F5  E2F8
L10F7:
        mov ax,46h                      ; 10F7  B84600
        sub ax,cx                       ; 10FA  2BC1
        mov byte ptr ds:[9CA1h],0FFh    ; 10FC  C606A19CFF
        clc                             ; 1101  F8
        jmp short L1105                 ; 1102  EB01
L1104:
        stc                             ; 1104  F9
L1105:
        pop es                          ; 1105  07
        pop si                          ; 1106  5E
        pop di                          ; 1107  5F
        pop cx                          ; 1108  59
        ret                             ; 1109  C3
L110A:
        lodsb                           ; 110A  AC
        cmp al,0h                       ; 110B  3C00
        je L1112                        ; 110D  7403
        stosw                           ; 110F  AB
        jmp short L110A                 ; 1110  EBF8
L1112:
        ret                             ; 1112  C3
L1113:
        push ax                         ; 1113  50
        push cx                         ; 1114  51
        push dx                         ; 1115  52
        push di                         ; 1116  57
        push si                         ; 1117  56
        push es                         ; 1118  06
        mov es,word ptr ds:[8C65h]      ; 1119  8E06658C
        lea si,ds:[0CC4Ah]              ; 111D  8D364ACC
        mov cx,780h                     ; 1121  B98007
        xor di,di                       ; 1124  33FF
        cld                             ; 1126  FC
        call L129D                      ; 1127  E87301
        cmp byte ptr ds:[0E114h],0h     ; 112A  803E14E100
        jne L113B                       ; 112F  750A
        call L1155                      ; 1131  E82100
        lea si,ds:[0A60Ch]              ; 1134  8D360CA6
        call L1043                      ; 1138  E808FF
L113B:
        cmp byte ptr ds:[8C56h],1h      ; 113B  803E568C01
        jne L114E                       ; 1140  750C
        mov di,28Ch                     ; 1142  BF8C02
        lea si,ds:[0A7DDh]              ; 1145  8D36DDA7
        mov ah,0Ch                      ; 1149  B40C
        call L110A                      ; 114B  E8BCFF
L114E:
        pop es                          ; 114E  07
        pop si                          ; 114F  5E
        pop di                          ; 1150  5F
        pop dx                          ; 1151  5A
        pop cx                          ; 1152  59
        pop ax                          ; 1153  58
        ret                             ; 1154  C3
L1155:
        push ax                         ; 1155  50
        push bx                         ; 1156  53
        push di                         ; 1157  57
        push si                         ; 1158  56
        push es                         ; 1159  06
        mov si,500h                     ; 115A  BE0005
        call L1252                      ; 115D  E8F200
        mov es,word ptr ds:[9F70h]      ; 1160  8E06709F
        call L658C                      ; 1164  E82554
        cmp byte ptr ds:[9EF2h],0h      ; 1167  803EF29E00
        je L1198                        ; 116C  742A
        mov es,word ptr ds:[9EF5h]      ; 116E  8E06F59E
        mov di,word ptr ds:[9EF3h]      ; 1172  8B3EF39E
        mov bl,byte ptr es:[di]         ; 1176  268A1D
        mov bh,byte ptr es:[di+1h]      ; 1179  268A7D01
        mov es,word ptr ds:[8C65h]      ; 117D  8E06658C
        mov di,412h                     ; 1181  BF1204
        mov al,bl                       ; 1184  8AC3
        call L119E                      ; 1186  E81500
        cmp byte ptr ds:[9EF2h],2h      ; 1189  803EF29E02
        jne L1198                       ; 118E  7508
        mov al,bh                       ; 1190  8AC7
        mov di,40Eh                     ; 1192  BF0E04
        call L119E                      ; 1195  E80600
L1198:
        pop es                          ; 1198  07
        pop si                          ; 1199  5E
        pop di                          ; 119A  5F
        pop bx                          ; 119B  5B
        pop ax                          ; 119C  58
        ret                             ; 119D  C3
L119E:
        call L11BB                      ; 119E  E81A00
        mov byte ptr es:[di],ah         ; 11A1  268825
        mov byte ptr es:[di+2h],al      ; 11A4  26884502
        mov al,70h                      ; 11A8  B070
        mov byte ptr es:[di+1h],al      ; 11AA  26884501
        mov byte ptr es:[di+3h],al      ; 11AE  26884503
        mov byte ptr es:[di+5h],al      ; 11B2  26884505
        mov byte ptr es:[di-1h],al      ; 11B6  268845FF
        ret                             ; 11BA  C3
L11BB:
        mov ah,al                       ; 11BB  8AE0
        and al,0Fh                      ; 11BD  240F
        add al,30h                      ; 11BF  0430
        cmp al,3Ah                      ; 11C1  3C3A
        jb L11C7                        ; 11C3  7202
        add al,7h                       ; 11C5  0407
L11C7:
        shr ah,1                        ; 11C7  D0EC
        shr ah,1                        ; 11C9  D0EC
        shr ah,1                        ; 11CB  D0EC
        shr ah,1                        ; 11CD  D0EC
        add ah,30h                      ; 11CF  80C430
        cmp ah,3Ah                      ; 11D2  80FC3A
        jb L11DA                        ; 11D5  7203
        add ah,7h                       ; 11D7  80C407
L11DA:
        ret                             ; 11DA  C3
L11DB:
        push ax                         ; 11DB  50
        push bx                         ; 11DC  53
        push cx                         ; 11DD  51
        push dx                         ; 11DE  52
        push si                         ; 11DF  56
        mov cx,5h                       ; 11E0  B90500
        mov bx,2710h                    ; 11E3  BB1027
L11E6:
        mov dl,0h                       ; 11E6  B200
L11E8:
        cmp ax,bx                       ; 11E8  3BC3
        jb L11F2                        ; 11EA  7206
        sub ax,bx                       ; 11EC  2BC3
        inc dl                          ; 11EE  FEC2
        jmp short L11E8                 ; 11F0  EBF6
L11F2:
        add dl,30h                      ; 11F2  80C230
        mov byte ptr [si],dl            ; 11F5  8814
        inc si                          ; 11F7  46
        push ax                         ; 11F8  50
        mov ax,bx                       ; 11F9  8BC3
        cwd                             ; 11FB  99
        mov bx,0Ah                      ; 11FC  BB0A00
        div bx                          ; 11FF  F7F3
        xchg bx,ax                      ; 1201  93
        pop ax                          ; 1202  58
        loop L11E6                      ; 1203  E2E1
        mov cx,4h                       ; 1205  B90400
        pop si                          ; 1208  5E
        push si                         ; 1209  56
L120A:
        cmp byte ptr [si],30h           ; 120A  803C30
        ja L1215                        ; 120D  7706
        mov byte ptr [si],20h           ; 120F  C60420
        inc si                          ; 1212  46
        loop L120A                      ; 1213  E2F5
L1215:
        pop si                          ; 1215  5E
        pop dx                          ; 1216  5A
        pop cx                          ; 1217  59
        pop bx                          ; 1218  5B
        pop ax                          ; 1219  58
        ret                             ; 121A  C3
L121B:
        sub al,30h                      ; 121B  2C30
        jb L1250                        ; 121D  7231
        cmp al,0Ah                      ; 121F  3C0A
        jb L122D                        ; 1221  720A
        sub al,7h                       ; 1223  2C07
        cmp al,0Ah                      ; 1225  3C0A
        jb L1250                        ; 1227  7227
        cmp al,0Fh                      ; 1229  3C0F
        ja L1250                        ; 122B  7723
L122D:
        sub ah,30h                      ; 122D  80EC30
        jb L1250                        ; 1230  721E
        cmp ah,0Ah                      ; 1232  80FC0A
        jb L1244                        ; 1235  720D
        sub ah,7h                       ; 1237  80EC07
        cmp ah,0Ah                      ; 123A  80FC0A
        jb L1250                        ; 123D  7211
        cmp ah,0Fh                      ; 123F  80FC0F
        ja L1250                        ; 1242  770C
L1244:
        shl ah,1                        ; 1244  D0E4
        shl ah,1                        ; 1246  D0E4
        shl ah,1                        ; 1248  D0E4
        shl ah,1                        ; 124A  D0E4
        or al,ah                        ; 124C  0AC4
        clc                             ; 124E  F8
        ret                             ; 124F  C3
L1250:
        stc                             ; 1250  F9
        ret                             ; 1251  C3
L1252:
        push ax                         ; 1252  50
        mov ah,byte ptr [si-33B6h]      ; 1253  8AA44ACC
        mov al,byte ptr [si-33B4h]      ; 1257  8A844CCC
        call L121B                      ; 125B  E8BDFF
        mov bh,al                       ; 125E  8AF8
        mov ah,byte ptr [si-33B2h]      ; 1260  8AA44ECC
        mov al,byte ptr [si-33B0h]      ; 1264  8A8450CC
        call L121B                      ; 1268  E8B0FF
        mov bl,al                       ; 126B  8AD8
        pop ax                          ; 126D  58
        ret                             ; 126E  C3
L126F:
        cmp byte ptr ds:[9CA6h],0h      ; 126F  803EA69C00
        jne L129C                       ; 1274  7526
        push ax                         ; 1276  50
        push bx                         ; 1277  53
        push cx                         ; 1278  51
        cli                             ; 1279  FA
        mov bx,80h                      ; 127A  BB8000
        in al,61h                       ; 127D  E461
        push ax                         ; 127F  50
L1280:
        and al,0FCh                     ; 1280  24FC
        out 61h,al                      ; 1282  E661
        mov cx,90h                      ; 1284  B99000
L1287:
        loop L1287                      ; 1287  E2FE
        or al,2h                        ; 1289  0C02
        out 61h,al                      ; 128B  E661
        mov cx,90h                      ; 128D  B99000
L1290:
        loop L1290                      ; 1290  E2FE
        dec bx                          ; 1292  4B
        jne L1280                       ; 1293  75EB
        pop ax                          ; 1295  58
        out 61h,al                      ; 1296  E661
        sti                             ; 1298  FB
        pop cx                          ; 1299  59
        pop bx                          ; 129A  5B
        pop ax                          ; 129B  58
L129C:
        ret                             ; 129C  C3
L129D:
        pushf                           ; 129D  9C
        cmp word ptr cs:[8C65h],0B000h  ; 129E  2E813E658C00B0
        je L12C1                        ; 12A5  741A
        push ax                         ; 12A7  50
        push dx                         ; 12A8  52
        mov dx,3DAh                     ; 12A9  BADA03
L12AC:
        in al,dx                        ; 12AC  EC
        test al,8h                      ; 12AD  A808
        je L12AC                        ; 12AF  74FB
        mov dl,0D8h                     ; 12B1  B2D8
        mov al,25h                      ; 12B3  B025
        out dx,al                       ; 12B5  EE
        cli                             ; 12B6  FA
        rep movsw                       ; 12B7  F3A5
        sti                             ; 12B9  FB
        mov al,2Dh                      ; 12BA  B02D
        out dx,al                       ; 12BC  EE
        pop dx                          ; 12BD  5A
        pop ax                          ; 12BE  58
        jmp short L12C3                 ; 12BF  EB02
L12C1:
        rep movsw                       ; 12C1  F3A5
L12C3:
        popf                            ; 12C3  9D
        ret                             ; 12C4  C3
L12C5:
        pushf                           ; 12C5  9C
        cmp word ptr cs:[8C65h],0B000h  ; 12C6  2E813E658C00B0
        je L12E1                        ; 12CD  7412
        push ax                         ; 12CF  50
        push dx                         ; 12D0  52
        mov dx,3DAh                     ; 12D1  BADA03
L12D4:
        in al,dx                        ; 12D4  EC
        test al,8h                      ; 12D5  A808
        jne L12D4                       ; 12D7  75FB
L12D9:
        in al,dx                        ; 12D9  EC
        test al,8h                      ; 12DA  A808
        je L12D9                        ; 12DC  74FB
        cli                             ; 12DE  FA
        pop dx                          ; 12DF  5A
        pop ax                          ; 12E0  58
L12E1:
        popf                            ; 12E1  9D
        ret                             ; 12E2  C3
L12E3:
        pushf                           ; 12E3  9C
        cmp word ptr cs:[8C65h],0B000h  ; 12E4  2E813E658C00B0
        je L12FF                        ; 12EB  7412
        push ax                         ; 12ED  50
        push dx                         ; 12EE  52
        mov dx,3DAh                     ; 12EF  BADA03
L12F2:
        in al,dx                        ; 12F2  EC
        test al,1h                      ; 12F3  A801
        jne L12F2                       ; 12F5  75FB
        cli                             ; 12F7  FA
L12F8:
        in al,dx                        ; 12F8  EC
        test al,1h                      ; 12F9  A801
        je L12F8                        ; 12FB  74FB
        pop dx                          ; 12FD  5A
        pop ax                          ; 12FE  58
L12FF:
        mov word ptr es:[di],ax         ; 12FF  268905
        sti                             ; 1302  FB
        popf                            ; 1303  9D
        ret                             ; 1304  C3
L1305:
        pushf                           ; 1305  9C
        cmp word ptr cs:[8C65h],0B000h  ; 1306  2E813E658C00B0
        je L1320                        ; 130D  7411
        push ax                         ; 130F  50
        push dx                         ; 1310  52
        mov dx,3DAh                     ; 1311  BADA03
L1314:
        in al,dx                        ; 1314  EC
        test al,8h                      ; 1315  A808
        je L1314                        ; 1317  74FB
        mov dl,0D8h                     ; 1319  B2D8
        mov al,25h                      ; 131B  B025
        out dx,al                       ; 131D  EE
        pop dx                          ; 131E  5A
        pop ax                          ; 131F  58
L1320:
        popf                            ; 1320  9D
        ret                             ; 1321  C3
L1322:
        pushf                           ; 1322  9C
        cmp word ptr cs:[8C65h],0B000h  ; 1323  2E813E658C00B0
        je L1336                        ; 132A  740A
        push ax                         ; 132C  50
        push dx                         ; 132D  52
        mov dx,3D8h                     ; 132E  BAD803
        mov al,2Dh                      ; 1331  B02D
        out dx,al                       ; 1333  EE
        pop dx                          ; 1334  5A
        pop ax                          ; 1335  58
L1336:
        popf                            ; 1336  9D
        ret                             ; 1337  C3

T1338:
        dw      41h                ; 1338
        dw      L285C                ; 133A
        dw      42h                ; 133C
        dw      L137E                ; 133E
        dw      43h                ; 1340
        dw      L2134                ; 1342
        dw      44h                ; 1344
        dw      L14E8                ; 1346
        dw      46h                ; 1348
        dw      L199D                ; 134A
        dw      47h                ; 134C
        dw      L142B                ; 134E
        dw      49h                ; 1350
        dw      L1BCE                ; 1352
        dw      4Ch                ; 1354
        dw      L140A                ; 1356
        dw      4Dh                ; 1358
        dw      L1854                ; 135A
        dw      4Fh                ; 135C
        dw      L1C27                ; 135E
        dw      50h                ; 1360
        dw      L167B                ; 1362
        dw      52h                ; 1364
        dw      L1539                ; 1366
        dw      53h                ; 1368
        dw      L1868                ; 136A
        dw      54h                ; 136C
        dw      L1743                ; 136E
        dw      57h                ; 1370
        dw      L6385                ; 1372
        dw      58h                ; 1374
        dw      L3D8D                ; 1376
        dw      32h                ; 1378
        dw      L2305                ; 137A
        dw      0h                ; 137C
L137E:
        cmp byte ptr [si-63B3h],45h     ; 137E  80BC4D9C45
        jne L138A                       ; 1383  7505
        call L138E                      ; 1385  E80600
        jmp short L138D                 ; 1388  EB03
L138A:
        call L7AE9                      ; 138A  E85C67
L138D:
        ret                             ; 138D  C3
L138E:
        push di                         ; 138E  57
        push es                         ; 138F  06
        lea di,ds:[0A691h]              ; 1390  8D3E91A6
        call L0FD8                      ; 1394  E841FC
        jae L13A5                       ; 1397  730C
        mov byte ptr ds:[9CA1h],0FEh    ; 1399  C606A19CFE
        mov word ptr ds:[9CA4h],si      ; 139E  8936A49C
        stc                             ; 13A2  F9
        jmp short L13E0                 ; 13A3  EB3B
L13A5:
        call L102A                      ; 13A5  E882FC
        jae L13D2                       ; 13A8  7328
        mov es,word ptr ds:[8C65h]      ; 13AA  8E06658C
        mov di,32Ch                     ; 13AE  BF2C03
        mov ax,0A20h                    ; 13B1  B8200A
        mov cx,14h                      ; 13B4  B91400
        cld                             ; 13B7  FC
        push di                         ; 13B8  57
        rep stosw                       ; 13B9  F3AB
        pop di                          ; 13BB  5F
        lea si,ds:[0A691h]              ; 13BC  8D3691A6
        mov ah,0Ch                      ; 13C0  B40C
        call L110A                      ; 13C2  E845FD
        mov si,4h                       ; 13C5  BE0400
        cmp byte ptr ds:[9CA6h],0h      ; 13C8  803EA69C00
        call L13E3                      ; 13CD  E81300
        jmp short L13E0                 ; 13D0  EB0E
L13D2:
        call L2809                      ; 13D2  E83414
        jb L13E0                        ; 13D5  7209
        sub al,1h                       ; 13D7  2C01
        and al,1h                       ; 13D9  2401
        mov ds:[9CA6h],al               ; 13DB  A2A69C
        xor ax,ax                       ; 13DE  33C0
L13E0:
        pop es                          ; 13E0  07
        pop di                          ; 13E1  5F
        ret                             ; 13E2  C3
L13E3:
        je L13EB                        ; 13E3  7406
        lea di,ds:[0A69Ch]              ; 13E5  8D3E9CA6
        jmp short L13EF                 ; 13E9  EB04
L13EB:
        lea di,ds:[0A696h]              ; 13EB  8D3E96A6
L13EF:
        mov es,word ptr ds:[8C65h]      ; 13EF  8E06658C
        add si,si                       ; 13F3  03F6
        add si,32Eh                     ; 13F5  81C62E03
        db      87h,0F7h                                ; 13F9  xchg   di,si
        mov ah,0Ch                      ; 13FB  B40C
        call L110A                      ; 13FD  E80AFD
        call L5CCB                      ; 1400  E8C848
        mov al,0F9h                     ; 1403  B0F9
        call L109E                      ; 1405  E896FC
        clc                             ; 1408  F8
        ret                             ; 1409  C3
L140A:
        push bx                         ; 140A  53
        call L5D0F                      ; 140B  E80149
        jb L1429                        ; 140E  7219
        call L20A9                      ; 1410  E8960C
        call L4241                      ; 1413  E82B2E
        call L4308                      ; 1416  E8EF2E
        mov bx,word ptr ds:[9F84h]      ; 1419  8B1E849F
        mov word ptr ds:[9ED5h],bx      ; 141D  891ED59E
        call L44BF                      ; 1421  E89B30
        call L1113                      ; 1424  E8ECFC
        xor ax,ax                       ; 1427  33C0
L1429:
        pop bx                          ; 1429  5B
        ret                             ; 142A  C3
L142B:
        call L0B60                      ; 142B  E832F7
        jae L143C                       ; 142E  730C
        mov ds:[9CA1h],al               ; 1430  A2A19C
        mov word ptr ds:[9CA4h],0h      ; 1433  C706A49C0000
        jmp near ptr L14E2              ; 1439  E9A600
L143C:
        mov byte ptr ds:[9FCDh],0h      ; 143C  C606CD9F00
        mov ax,ds:[9F70h]               ; 1441  A1709F
        mov ds:[9FCAh],ax               ; 1444  A3CA9F
        mov ax,ds:[9F84h]               ; 1447  A1849F
        mov ds:[9FC8h],ax               ; 144A  A3C89F
        inc si                          ; 144D  46
        dec cx                          ; 144E  49
        test byte ptr ds:[8C56h],6h     ; 144F  F606568C06
        jne L14D2                       ; 1454  757C
        call L102A                      ; 1456  E8D1FB
        jb L14C6                        ; 1459  726B
        cmp byte ptr [si-63B4h],2Ch     ; 145B  80BC4C9C2C
        je L1485                        ; 1460  7423
        call L1C95                      ; 1462  E83008
        jb L14E2                        ; 1465  727B
        cmp di,0h                       ; 1467  83FF00
        jne L1470                       ; 146A  7504
        mov dx,word ptr ds:[9F70h]      ; 146C  8B16709F
L1470:
        mov ds:[9F84h],ax               ; 1470  A3849F
        mov word ptr ds:[9F70h],dx      ; 1473  8916709F
        call L102A                      ; 1477  E8B0FB
        jb L14D2                        ; 147A  7256
        cmp byte ptr [si-63B4h],2Ch     ; 147C  80BC4C9C2C
        je L1491                        ; 1481  740E
        jne L149F                       ; 1483  751A
L1485:
        push si                         ; 1485  56
        mov si,500h                     ; 1486  BE0005
        call L1252                      ; 1489  E8C6FD
        mov word ptr ds:[9F84h],bx      ; 148C  891E849F
        pop si                          ; 1490  5E
L1491:
        inc si                          ; 1491  46
        dec cx                          ; 1492  49
        call L102A                      ; 1493  E894FB
        jae L149F                       ; 1496  7307
        mov byte ptr ds:[9CA1h],0C2h    ; 1498  C606A19CC2
        jmp short L14E2                 ; 149D  EB43
L149F:
        call L1C95                      ; 149F  E8F307
        jb L14E2                        ; 14A2  723E
        cmp di,0h                       ; 14A4  83FF00
        je L14B2                        ; 14A7  7409
        cmp di,2h                       ; 14A9  83FF02
        je L14B2                        ; 14AC  7404
        mov word ptr ds:[9FCAh],dx      ; 14AE  8916CA9F
L14B2:
        mov ds:[9FC8h],ax               ; 14B2  A3C89F
        mov byte ptr ds:[9FCDh],1h      ; 14B5  C606CD9F01
        call L102A                      ; 14BA  E86DFB
        jb L14D2                        ; 14BD  7213
        mov byte ptr ds:[9CA1h],82h     ; 14BF  C606A19C82
        jmp short L14E2                 ; 14C4  EB1C
L14C6:
        push si                         ; 14C6  56
        mov si,500h                     ; 14C7  BE0005
        call L1252                      ; 14CA  E885FD
        mov word ptr ds:[9F84h],bx      ; 14CD  891E849F
        pop si                          ; 14D1  5E
L14D2:
        call L20A9                      ; 14D2  E8D40B
        call L4524                      ; 14D5  E84C30
        mov byte ptr ds:[9EF9h],4h      ; 14D8  C606F99E04
        call L3EC2                      ; 14DD  E8E229
        jmp short L14E7                 ; 14E0  EB05
L14E2:
        mov word ptr ds:[9CA4h],si      ; 14E2  8936A49C
        stc                             ; 14E6  F9
L14E7:
        ret                             ; 14E7  C3
L14E8:
        inc si                          ; 14E8  46
        dec cx                          ; 14E9  49
        call L102A                      ; 14EA  E83DFB
        jae L14F7                       ; 14ED  7308
        mov byte ptr ds:[9CA1h],0C0h    ; 14EF  C606A19CC0
        jmp short L1533                 ; 14F4  EB3D

        db      90h                ; 14F6
L14F7:
        call L1C95                      ; 14F7  E89B07
        jb L1533                        ; 14FA  7237
        cmp di,0h                       ; 14FC  83FF00
        je L1514                        ; 14FF  7413
        cmp di,2h                       ; 1501  83FF02
        je L150C                        ; 1504  7406
        mov word ptr ds:[9F70h],dx      ; 1506  8916709F
        jmp short L1514                 ; 150A  EB08
L150C:
        mov dx,word ptr ds:[9F5Eh]      ; 150C  8B165E9F
        mov word ptr ds:[9F70h],dx      ; 1510  8916709F
L1514:
        call L102A                      ; 1514  E813FB
        jb L1520                        ; 1517  7207
        mov byte ptr ds:[9CA1h],86h     ; 1519  C606A19C86
        jmp short L1533                 ; 151E  EB13
L1520:
        mov ds:[9ED5h],ax               ; 1520  A3D59E
        call L20A9                      ; 1523  E8830B
        call L4241                      ; 1526  E8182D
        call L44BF                      ; 1529  E8932F
        call L1113                      ; 152C  E8E4FB
        xor ax,ax                       ; 152F  33C0
        jmp short L1538                 ; 1531  EB05
L1533:
        mov word ptr ds:[9CA4h],si      ; 1533  8936A49C
        stc                             ; 1537  F9
L1538:
        ret                             ; 1538  C3
L1539:
        push bx                         ; 1539  53
        call L155C                      ; 153A  E81F00
        jb L155A                        ; 153D  721B
        mov si,500h                     ; 153F  BE0005
        call L1252                      ; 1542  E80DFD
        mov word ptr ds:[9ED5h],bx      ; 1545  891ED59E
        call L20A9                      ; 1549  E85D0B
        call L44BF                      ; 154C  E8702F
        call L4241                      ; 154F  E8EF2C
        call L4308                      ; 1552  E8B32D
        call L1113                      ; 1555  E8BBFB
        xor ax,ax                       ; 1558  33C0
L155A:
        pop bx                          ; 155A  5B
        ret                             ; 155B  C3
L155C:
        push es                         ; 155C  06
        push cs                         ; 155D  0E
        pop es                          ; 155E  07
        cmp byte ptr [si-63B4h],52h     ; 155F  80BC4C9C52
        jne L1568                       ; 1564  7502
        inc si                          ; 1566  46
        dec cx                          ; 1567  49
L1568:
        call L102A                      ; 1568  E8BFFA
        jae L1575                       ; 156B  7308
        mov byte ptr ds:[9CA1h],0F2h    ; 156D  C606A19CF2
        jmp short L15DE                 ; 1572  EB6A

        db      90h                ; 1574
L1575:
        call L15E5                      ; 1575  E86D00
        jb L1585                        ; 1578  720B
        or al,al                        ; 157A  0AC0
        je L15E3                        ; 157C  7465
        mov ds:[9CA1h],al               ; 157E  A2A19C
        stc                             ; 1581  F9
        jmp short L15E3                 ; 1582  EB5F

        db      90h                ; 1584
L1585:
        call L1E1A                      ; 1585  E89208
        jb L15DE                        ; 1588  7254
        mov bp,bx                       ; 158A  8BEB
        mov ds:[9EFEh],al               ; 158C  A2FE9E
        call L102A                      ; 158F  E898FA
        jb L159B                        ; 1592  7207
        cmp byte ptr [si-63B4h],3Dh     ; 1594  80BC4C9C3D
        je L15A3                        ; 1599  7408
L159B:
        mov byte ptr ds:[9CA1h],0F1h    ; 159B  C606A19CF1
        jmp short L15DE                 ; 15A0  EB3C

        db      90h                ; 15A2
L15A3:
        inc si                          ; 15A3  46
        dec cx                          ; 15A4  49
        call L1D22                      ; 15A5  E87A07
        jb L15DE                        ; 15A8  7234
        call L102A                      ; 15AA  E87DFA
        jae L15D9                       ; 15AD  732A
        cmp byte ptr ds:[9EFEh],dl      ; 15AF  3816FE9E
        jae L15BD                       ; 15B3  7308
        mov byte ptr ds:[9CA1h],0F0h    ; 15B5  C606A19CF0
        jmp short L15DE                 ; 15BA  EB22

        db      90h                ; 15BC
L15BD:
        cmp byte ptr ds:[9EFEh],1h      ; 15BD  803EFE9E01
        jne L15D2                       ; 15C2  750E
        cmp dl,1h                       ; 15C4  80FA01
        je L15CB                        ; 15C7  7402
        mov ah,0h                       ; 15C9  B400
L15CB:
        mov word ptr cs:[bp+0h],ax      ; 15CB  2E894600
        clc                             ; 15CF  F8
        jmp short L15E3                 ; 15D0  EB11
L15D2:
        mov byte ptr cs:[bp+0h],al      ; 15D2  2E884600
        clc                             ; 15D6  F8
        jmp short L15E3                 ; 15D7  EB0A
L15D9:
        mov byte ptr ds:[9CA1h],86h     ; 15D9  C606A19C86
L15DE:
        mov word ptr ds:[9CA4h],si      ; 15DE  8936A49C
        stc                             ; 15E2  F9
L15E3:
        pop es                          ; 15E3  07
        ret                             ; 15E4  C3
L15E5:
        push bx                         ; 15E5  53
        push dx                         ; 15E6  52
        cmp byte ptr [si-63B3h],46h     ; 15E7  80BC4D9C46
        je L15F1                        ; 15EC  7403
        stc                             ; 15EE  F9
        jb L1656                        ; 15EF  7265
L15F1:
        mov al,byte ptr [si-63B4h]      ; 15F1  8A844C9C
        lea dx,ds:[1659h]               ; 15F5  8D165916
        call L0FB5                      ; 15F9  E8B9F9
        jb L1656                        ; 15FC  7258
        add si,2h                       ; 15FE  83C602
        dec cx                          ; 1601  49
        call L102A                      ; 1602  E825FA
        jb L160E                        ; 1605  7207
        cmp byte ptr [si-63B4h],3Dh     ; 1607  80BC4C9C3D
        je L1612                        ; 160C  7404
L160E:
        mov al,0F1h                     ; 160E  B0F1
        jmp short L1651                 ; 1610  EB3F
L1612:
        inc si                          ; 1612  46
        dec cx                          ; 1613  49
        call L102A                      ; 1614  E813FA
        jae L161D                       ; 1617  7304
        mov al,0F4h                     ; 1619  B0F4
        jmp short L1651                 ; 161B  EB34
L161D:
        mov bl,byte ptr [si-63B4h]      ; 161D  8A9C4C9C
        mov al,bl                       ; 1621  8AC3
        and al,0FEh                     ; 1623  24FE
        cmp al,30h                      ; 1625  3C30
        jne L1634                       ; 1627  750B
        inc si                          ; 1629  46
        dec cx                          ; 162A  49
        call L102A                      ; 162B  E8FCF9
        jb L1638                        ; 162E  7208
        mov al,86h                      ; 1630  B086
        jmp short L1651                 ; 1632  EB1D
L1634:
        mov al,0EDh                     ; 1634  B0ED
        jmp short L1651                 ; 1636  EB19
L1638:
        mov ax,ds:[9F8Eh]               ; 1638  A18E9F
        cmp bl,30h                      ; 163B  80FB30
        je L1644                        ; 163E  7404
        or ax,dx                        ; 1640  0BC2
        jmp short L164A                 ; 1642  EB06
L1644:
        db      81h,0F2h,0FFh,0FFh                      ; 1644  xor    dx,0xffff
        and ax,dx                       ; 1648  23C2
L164A:
        mov ds:[9F8Eh],ax               ; 164A  A38E9F
        xor ax,ax                       ; 164D  33C0
        jmp short L1656                 ; 164F  EB05
L1651:
        mov word ptr ds:[9CA4h],si      ; 1651  8936A49C
        clc                             ; 1655  F8
L1656:
        pop dx                          ; 1656  5A
        pop bx                          ; 1657  5B
        ret                             ; 1658  C3

T1659:
        dw      4Fh                ; 1659
        dw      L0800                ; 165B
        dw      44h                ; 165D
        dw      L0400                ; 165F
        dw      49h                ; 1661
        dw      L0200                ; 1663
        dw      53h                ; 1665
        dw      80h                ; 1667
        dw      5Ah                ; 1669
        dw      40h                ; 166B
        dw      41h                ; 166D
        dw      10h                ; 166F
        dw      50h                ; 1671
        dw      4h                ; 1673
        dw      43h                ; 1675
        dw      1h                ; 1677
        dw      0h                ; 1679
L167B:
        cmp byte ptr [si-63B3h],44h     ; 167B  80BC4D9C44
        jne L1687                       ; 1680  7505
        call L239E                      ; 1682  E8190D
        jmp short L16A2                 ; 1685  EB1B
L1687:
        cmp byte ptr [si-63B3h],48h     ; 1687  80BC4D9C48
        jne L1693                       ; 168C  7505
        call L235E                      ; 168E  E8CD0C
        jmp short L16A2                 ; 1691  EB0F
L1693:
        cmp byte ptr [si-63B3h],54h     ; 1693  80BC4D9C54
        jne L169F                       ; 1698  7505
        call L23D1                      ; 169A  E8340D
        jmp short L16A2                 ; 169D  EB03
L169F:
        call L16A3                      ; 169F  E80100
L16A2:
        ret                             ; 16A2  C3
L16A3:
        push di                         ; 16A3  57
        push es                         ; 16A4  06
        mov ax,ds                       ; 16A5  8CD8
        mov es,ax                       ; 16A7  8EC0
        mov byte ptr ds:[9F04h],0h      ; 16A9  C606049F00
        inc si                          ; 16AE  46
        dec cx                          ; 16AF  49
        call L102A                      ; 16B0  E877F9
        jb L16BC                        ; 16B3  7207
        cmp byte ptr [si-63B4h],2Ch     ; 16B5  80BC4C9C2C
        jne L16C4                       ; 16BA  7508
L16BC:
        mov byte ptr ds:[9CA1h],0C0h    ; 16BC  C606A19CC0
        jmp short L173B                 ; 16C1  EB78

        db      90h                ; 16C3
L16C4:
        call L1C95                      ; 16C4  E8CE05
        jb L173B                        ; 16C7  7272
        cmp di,0h                       ; 16C9  83FF00
        jne L16D2                       ; 16CC  7504
        mov dx,word ptr ds:[9F70h]      ; 16CE  8B16709F
L16D2:
        mov word ptr ds:[9F05h],dx      ; 16D2  8916059F
        mov ds:[9F07h],ax               ; 16D6  A3079F
        call L102A                      ; 16D9  E84EF9
        jb L16E5                        ; 16DC  7207
        cmp byte ptr [si-63B4h],2Ch     ; 16DE  80BC4C9C2C
        je L16ED                        ; 16E3  7408
L16E5:
        mov byte ptr ds:[9CA1h],0EEh    ; 16E5  C606A19CEE
        jmp short L173B                 ; 16EA  EB4F

        db      90h                ; 16EC
L16ED:
        inc si                          ; 16ED  46
        dec cx                          ; 16EE  49
        call L102A                      ; 16EF  E838F9
        jae L16FB                       ; 16F2  7307
        mov byte ptr ds:[9CA1h],0F4h    ; 16F4  C606A19CF4
        jmp short L173B                 ; 16F9  EB40
L16FB:
        call L1E95                      ; 16FB  E89707
        jb L173B                        ; 16FE  723B
        lea di,ds:[9C75h]               ; 1700  8D3E759C
L1704:
        xor dl,dl                       ; 1704  32D2
        mov al,byte ptr [di]            ; 1706  8A05
        inc di                          ; 1708  47
        call L1F0A                      ; 1709  E8FE07
        jb L1736                        ; 170C  7228
        dec byte ptr ds:[9C74h]         ; 170E  FE0E749C
        jne L1704                       ; 1712  75F0
        mov ax,ds:[8C65h]               ; 1714  A1658C
        mov es,ax                       ; 1717  8EC0
        call L4241                      ; 1719  E8252B
        call L4308                      ; 171C  E8E92B
        call L20A9                      ; 171F  E88709
        mov si,500h                     ; 1722  BE0005
        call L1252                      ; 1725  E82AFB
        mov word ptr ds:[9ED5h],bx      ; 1728  891ED59E
        call L44BF                      ; 172C  E8902D
        call L1113                      ; 172F  E8E1F9
        xor ax,ax                       ; 1732  33C0
        jmp short L1740                 ; 1734  EB0A
L1736:
        mov byte ptr ds:[9CA1h],0FFh    ; 1736  C606A19CFF
L173B:
        mov word ptr ds:[9CA4h],si      ; 173B  8936A49C
        stc                             ; 173F  F9
L1740:
        pop es                          ; 1740  07
        pop di                          ; 1741  5F
        ret                             ; 1742  C3
L1743:
        inc si                          ; 1743  46
        dec cx                          ; 1744  49
        call L102A                      ; 1745  E8E2F8
        jb L1758                        ; 1748  720E
        cmp byte ptr [si-63B4h],42h     ; 174A  80BC4C9C42
        je L175F                        ; 174F  740E
        mov byte ptr ds:[9CA1h],0FEh    ; 1751  C606A19CFE
        jmp short L1776                 ; 1756  EB1E
L1758:
        dec si                          ; 1758  4E
        inc cx                          ; 1759  41
        call L8736                      ; 175A  E8D96F
        jmp short L1782                 ; 175D  EB23
L175F:
        mov word ptr ds:[9CA4h],si      ; 175F  8936A49C
        inc si                          ; 1763  46
        dec cx                          ; 1764  49
        call L102A                      ; 1765  E8C2F8
        jae L1776                       ; 1768  730C
        call L833B                      ; 176A  E8CE6B
        jb L1782                        ; 176D  7213
        call L1113                      ; 176F  E8A1F9
        xor ax,ax                       ; 1772  33C0
        jmp short L1782                 ; 1774  EB0C
L1776:
        mov byte ptr ds:[9CA1h],82h     ; 1776  C606A19C82
        mov word ptr ds:[9CA4h],si      ; 177B  8936A49C
        stc                             ; 177F  F9
        jmp short L1782                 ; 1780  EB00
L1782:
        ret                             ; 1782  C3
L1783:
        push bx                         ; 1783  53
        push cx                         ; 1784  51
        push dx                         ; 1785  52
        push si                         ; 1786  56
        push di                         ; 1787  57
        push es                         ; 1788  06
        call L0E4F                      ; 1789  E8C3F6
        call L1305                      ; 178C  E876FB
        call L5CED                      ; 178F  E85B45
        call L5CCB                      ; 1792  E83645
        mov es,word ptr ds:[8C65h]      ; 1795  8E06658C
        cld                             ; 1799  FC
        lea si,ds:[0B85Ch]              ; 179A  8D365CB8
        mov di,3Ch                      ; 179E  BF3C00
        mov ah,0Eh                      ; 17A1  B40E
        call L110A                      ; 17A3  E864F9
        lea si,ds:[0B873h]              ; 17A6  8D3673B8
        mov di,0E8Eh                    ; 17AA  BF8E0E
        call L110A                      ; 17AD  E85AF9
        mov di,0F3Ah                    ; 17B0  BF3A0F
        call L110A                      ; 17B3  E854F9
        mov bl,0h                       ; 17B6  B300
L17B8:
        call L17F6                      ; 17B8  E83B00
L17BB:
        call L0EF7                      ; 17BB  E839F7
        cmp al,0Dh                      ; 17BE  3C0D
        je L17E7                        ; 17C0  7425
        cmp ax,3E00h                    ; 17C2  3D003E
        je L17E7                        ; 17C5  7420
        cmp al,20h                      ; 17C7  3C20
        je L17D7                        ; 17C9  740C
        sub al,31h                      ; 17CB  2C31
        jb L17E2                        ; 17CD  7213
        cmp al,3h                       ; 17CF  3C03
        ja L17E2                        ; 17D1  770F
        mov bl,al                       ; 17D3  8AD8
        jmp short L17B8                 ; 17D5  EBE1
L17D7:
        inc bl                          ; 17D7  FEC3
        cmp bl,3h                       ; 17D9  80FB03
        jbe L17B8                       ; 17DC  76DA
        mov bl,0h                       ; 17DE  B300
        jmp short L17B8                 ; 17E0  EBD6
L17E2:
        call L126F                      ; 17E2  E88AFA
        jmp short L17BB                 ; 17E5  EBD4
L17E7:
        call L5CB2                      ; 17E7  E8C844
        call L1113                      ; 17EA  E826F9
        xor ax,ax                       ; 17ED  33C0
        pop es                          ; 17EF  07
        pop di                          ; 17F0  5F
        pop si                          ; 17F1  5E
        pop dx                          ; 17F2  5A
        pop cx                          ; 17F3  59
        pop bx                          ; 17F4  5B
        ret                             ; 17F5  C3
L17F6:
        push bx                         ; 17F6  53
        push cx                         ; 17F7  51
        call L1305                      ; 17F8  E80AFB
        mov di,66h                      ; 17FB  BF6600
        mov al,bl                       ; 17FE  8AC3
        add al,31h                      ; 1800  0431
        stosb                           ; 1802  AA
        mov di,140h                     ; 1803  BF4001
        mov ax,720h                     ; 1806  B82007
        mov cx,6A4h                     ; 1809  B9A406
        rep stosw                       ; 180C  F3AB
        mov bh,0h                       ; 180E  B700
        shl bl,1                        ; 1810  D0E3
        shl bl,1                        ; 1812  D0E3
        mov si,word ptr [bx+1844h]      ; 1814  8BB74418
        mov di,140h                     ; 1818  BF4001
        mov ah,0Eh                      ; 181B  B40E
        mov cx,16h                      ; 181D  B91600
        call L1838                      ; 1820  E81500
        mov si,word ptr [bx+1846h]      ; 1823  8BB74618
        mov di,172h                     ; 1827  BF7201
        mov ah,6h                       ; 182A  B406
        mov cx,15h                      ; 182C  B91500
        call L1838                      ; 182F  E80600
        call L1322                      ; 1832  E8EDFA
        pop cx                          ; 1835  59
        pop bx                          ; 1836  5B
        ret                             ; 1837  C3
L1838:
        push di                         ; 1838  57
        call L110A                      ; 1839  E8CEF8
        pop di                          ; 183C  5F
        add di,0A0h                     ; 183D  81C7A000
        loop L1838                      ; 1841  E2F5
        ret                             ; 1843  C3

        db      0C0h,0B8h,0A0h,0BBh,4Fh,0B9h,0FEh,0BFh,0DCh,0B9h,1Eh,0C4h,0ACh,0BAh,36h,0C8h                ; 1844
L1854:
        push di                         ; 1854  57
        push es                         ; 1855  06
        cmp byte ptr [si-63B3h],4Fh     ; 1856  80BC4D9C4F
        je L1862                        ; 185B  7405
        call L1A9A                      ; 185D  E83A02
        jmp short L1865                 ; 1860  EB03
L1862:
        call L57C5                      ; 1862  E8603F
L1865:
        pop es                          ; 1865  07
        pop di                          ; 1866  5F
        ret                             ; 1867  C3
L1868:
        push dx                         ; 1868  52
        push di                         ; 1869  57
        inc si                          ; 186A  46
        dec cx                          ; 186B  49
        call L102A                      ; 186C  E8BBF7
        jae L188A                       ; 186F  7319
        cmp byte ptr ds:[9F04h],1h      ; 1871  803E049F01
        jne L1885                       ; 1876  750D
        cmp byte ptr ds:[9C74h],0h      ; 1878  803E749C00
        je L1885                        ; 187D  7406
        inc word ptr ds:[9EFCh]         ; 187F  FF06FC9E
        jmp short L18D8                 ; 1883  EB53
L1885:
        mov al,0F7h                     ; 1885  B0F7
        jmp near ptr L192B              ; 1887  E9A100
L188A:
        cmp byte ptr [si-63B4h],2Ch     ; 188A  80BC4C9C2C
        jne L189A                       ; 188F  7509
        mov dx,word ptr ds:[9F70h]      ; 1891  8B16709F
        mov ax,0h                       ; 1895  B80000
        jmp short L18AD                 ; 1898  EB13
L189A:
        call L1C95                      ; 189A  E8F803
        jae L18A4                       ; 189D  7305
        mov al,0C1h                     ; 189F  B0C1
        jmp near ptr L192B              ; 18A1  E98700
L18A4:
        cmp di,0h                       ; 18A4  83FF00
        jne L18AD                       ; 18A7  7504
        mov dx,word ptr ds:[9F70h]      ; 18A9  8B16709F
L18AD:
        mov word ptr ds:[9EFAh],dx      ; 18AD  8916FA9E
        mov ds:[9EFCh],ax               ; 18B1  A3FC9E
        call L102A                      ; 18B4  E873F7
        jb L18C0                        ; 18B7  7207
        cmp byte ptr [si-63B4h],2Ch     ; 18B9  80BC4C9C2C
        je L18C4                        ; 18BE  7404
L18C0:
        mov al,0EEh                     ; 18C0  B0EE
        jmp short L192B                 ; 18C2  EB67
L18C4:
        inc si                          ; 18C4  46
        dec cx                          ; 18C5  49
        call L102A                      ; 18C6  E861F7
        jae L18CF                       ; 18C9  7304
        mov al,0F4h                     ; 18CB  B0F4
        jmp short L192B                 ; 18CD  EB5C
L18CF:
        mov word ptr ds:[9CA4h],si      ; 18CF  8936A49C
        call L1E95                      ; 18D3  E8BF05
        jb L192E                        ; 18D6  7256
L18D8:
        call L20C1                      ; 18D8  E8E607
        mov byte ptr ds:[9CA1h],0E9h    ; 18DB  C606A19CE9
        call L10C6                      ; 18E0  E8E3F7
        mov byte ptr ds:[9F04h],1h      ; 18E3  C606049F01
        call L193A                      ; 18E8  E84F00
        jae L18F4                       ; 18EB  7307
        mov byte ptr ds:[9CA1h],0EAh    ; 18ED  C606A19CEA
        jmp short L1937                 ; 18F2  EB43
L18F4:
        mov ax,ds:[9EFAh]               ; 18F4  A1FA9E
        mov ds:[9F6Ah],ax               ; 18F7  A36A9F
        lea di,ds:[0CC4Ah]              ; 18FA  8D3E4ACC
        add di,0B40h                    ; 18FE  81C7400B
        mov byte ptr [di],48h           ; 1902  C60548
        add di,6h                       ; 1905  83C706
        mov ax,ds:[9EFCh]               ; 1908  A1FC9E
        push ax                         ; 190B  50
        db      86h,0C4h                                ; 190C  xchg   ah,al
        call L11BB                      ; 190E  E8AAF8
        mov byte ptr [di],ah            ; 1911  8825
        mov byte ptr [di+2h],al         ; 1913  884502
        pop ax                          ; 1916  58
        call L11BB                      ; 1917  E8A1F8
        mov byte ptr [di+4h],ah         ; 191A  886504
        mov byte ptr [di+6h],al         ; 191D  884506
        call L4241                      ; 1920  E81E29
        call L4308                      ; 1923  E8E229
        call L1113                      ; 1926  E8EAF7
        jmp short L1935                 ; 1929  EB0A
L192B:
        mov ds:[9CA1h],al               ; 192B  A2A19C
L192E:
        mov word ptr ds:[9CA4h],si      ; 192E  8936A49C
        stc                             ; 1932  F9
        jmp short L1937                 ; 1933  EB02
L1935:
        xor ax,ax                       ; 1935  33C0
L1937:
        pop di                          ; 1937  5F
        pop dx                          ; 1938  5A
        ret                             ; 1939  C3
L193A:
        push ax                         ; 193A  50
        push bx                         ; 193B  53
        push cx                         ; 193C  51
        push di                         ; 193D  57
        push si                         ; 193E  56
        push es                         ; 193F  06
        call L5CCB                      ; 1940  E88843
        cld                             ; 1943  FC
        mov es,word ptr ds:[9EFAh]      ; 1944  8E06FA9E
        mov di,word ptr ds:[9EFCh]      ; 1948  8B3EFC9E
        mov cx,0FFFFh                   ; 194C  B9FFFF
        sub cx,di                       ; 194F  2BCF
L1951:
        lea si,ds:[9C75h]               ; 1951  8D36759C
        lodsb                           ; 1955  AC
        repne scasb                     ; 1956  F2AE
        jcxz L1979                      ; 1958  E31F
        push cx                         ; 195A  51
        push di                         ; 195B  57
        mov cl,byte ptr ds:[9C74h]      ; 195C  8A0E749C
        xor ch,ch                       ; 1960  32ED
        repe cmpsb                      ; 1962  F3A6
        jcxz L196A                      ; 1964  E304
        pop di                          ; 1966  5F
        pop cx                          ; 1967  59
        jmp short L1951                 ; 1968  EBE7
L196A:
        pop di                          ; 196A  5F
        pop cx                          ; 196B  59
        dec di                          ; 196C  4F
        mov word ptr ds:[9EFAh],es      ; 196D  8C06FA9E
        mov word ptr ds:[9EFCh],di      ; 1971  893EFC9E
        xor ax,ax                       ; 1975  33C0
        jmp short L1996                 ; 1977  EB1D
L1979:
        mov ah,1h                       ; 1979  B401
        int 16h                         ; 197B  CD16
        je L1986                        ; 197D  7407
        mov ah,0h                       ; 197F  B400
        int 16h                         ; 1981  CD16
        stc                             ; 1983  F9
        jmp short L1996                 ; 1984  EB10
L1986:
        mov cx,0FFFFh                   ; 1986  B9FFFF
        xor di,di                       ; 1989  33FF
        mov ax,es                       ; 198B  8CC0
        add ax,1000h                    ; 198D  050010
        jb L1996                        ; 1990  7204
        mov es,ax                       ; 1992  8EC0
        jmp short L1951                 ; 1994  EBBB
L1996:
        pop es                          ; 1996  07
        pop si                          ; 1997  5E
        pop di                          ; 1998  5F
        pop cx                          ; 1999  59
        pop bx                          ; 199A  5B
        pop ax                          ; 199B  58
        ret                             ; 199C  C3
L199D:
        push di                         ; 199D  57
        push es                         ; 199E  06
        mov ax,ds                       ; 199F  8CD8
        mov es,ax                       ; 19A1  8EC0
        mov byte ptr ds:[9F04h],0h      ; 19A3  C606049F00
        inc si                          ; 19A8  46
        dec cx                          ; 19A9  49
        call L102A                      ; 19AA  E87DF6
        jb L19B6                        ; 19AD  7207
        cmp byte ptr [si-63B4h],2Ch     ; 19AF  80BC4C9C2C
        jne L19BE                       ; 19B4  7508
L19B6:
        mov byte ptr ds:[9CA1h],0C0h    ; 19B6  C606A19CC0
        jmp near ptr L1A8F              ; 19BB  E9D100
L19BE:
        call L1C95                      ; 19BE  E8D402
        jae L19C6                       ; 19C1  7303
        jmp near ptr L1A8F              ; 19C3  E9C900
L19C6:
        cmp di,0h                       ; 19C6  83FF00
        jne L19CF                       ; 19C9  7504
        mov dx,word ptr ds:[9F76h]      ; 19CB  8B16769F
L19CF:
        mov word ptr ds:[9F05h],dx      ; 19CF  8916059F
        mov ds:[9F07h],ax               ; 19D3  A3079F
        call L102A                      ; 19D6  E851F6
        jb L19E2                        ; 19D9  7207
        cmp byte ptr [si-63B4h],2Ch     ; 19DB  80BC4C9C2C
        je L19EA                        ; 19E0  7408
L19E2:
        mov byte ptr ds:[9CA1h],0EEh    ; 19E2  C606A19CEE
        jmp near ptr L1A8F              ; 19E7  E9A500
L19EA:
        inc si                          ; 19EA  46
        dec cx                          ; 19EB  49
        call L102A                      ; 19EC  E83BF6
        jae L19F9                       ; 19EF  7308
        mov byte ptr ds:[9CA1h],94h     ; 19F1  C606A19C94
        jmp near ptr L1A8F              ; 19F6  E99600
L19F9:
        call L1D22                      ; 19F9  E82603
        jae L1A01                       ; 19FC  7303
        jmp near ptr L1A8F              ; 19FE  E98E00
L1A01:
        or ax,ax                        ; 1A01  0BC0
        jne L1A08                       ; 1A03  7503
        jmp near ptr L1A96              ; 1A05  E98E00
L1A08:
        mov ds:[9F02h],ax               ; 1A08  A3029F
        call L102A                      ; 1A0B  E81CF6
        jb L1A17                        ; 1A0E  7207
        cmp byte ptr [si-63B4h],2Ch     ; 1A10  80BC4C9C2C
        je L1A1F                        ; 1A15  7408
L1A17:
        mov byte ptr ds:[9CA1h],0EEh    ; 1A17  C606A19CEE
        jmp short L1A8F                 ; 1A1C  EB71

        db      90h                ; 1A1E
L1A1F:
        inc si                          ; 1A1F  46
        dec cx                          ; 1A20  49
        call L102A                      ; 1A21  E806F6
        jae L1A2D                       ; 1A24  7307
        mov byte ptr ds:[9CA1h],0F4h    ; 1A26  C606A19CF4
        jmp short L1A8F                 ; 1A2B  EB62
L1A2D:
        call L1E95                      ; 1A2D  E86504
        jb L1A8F                        ; 1A30  725D
        call L5CCB                      ; 1A32  E89642
        call L20C1                      ; 1A35  E88906
        mov byte ptr ds:[9CA1h],0E8h    ; 1A38  C606A19CE8
        call L10C6                      ; 1A3D  E886F6
L1A40:
        mov ah,1h                       ; 1A40  B401
        int 16h                         ; 1A42  CD16
        je L1A4C                        ; 1A44  7406
        mov ah,0h                       ; 1A46  B400
        int 16h                         ; 1A48  CD16
        jmp short L1A68                 ; 1A4A  EB1C
L1A4C:
        mov cl,byte ptr ds:[9C74h]      ; 1A4C  8A0E749C
        xor ch,ch                       ; 1A50  32ED
        lea di,ds:[9C75h]               ; 1A52  8D3E759C
L1A56:
        xor dl,dl                       ; 1A56  32D2
        mov al,byte ptr [di]            ; 1A58  8A05
        inc di                          ; 1A5A  47
        call L1F0A                      ; 1A5B  E8AC04
        jb L1A8A                        ; 1A5E  722A
        loop L1A56                      ; 1A60  E2F4
        dec word ptr ds:[9F02h]         ; 1A62  FF0E029F
        jne L1A40                       ; 1A66  75D8
L1A68:
        mov ax,ds:[8C65h]               ; 1A68  A1658C
        mov es,ax                       ; 1A6B  8EC0
        call L4241                      ; 1A6D  E8D127
        call L4308                      ; 1A70  E89528
        call L20A9                      ; 1A73  E83306
        mov si,500h                     ; 1A76  BE0005
        call L1252                      ; 1A79  E8D6F7
        mov word ptr ds:[9ED5h],bx      ; 1A7C  891ED59E
        call L44BF                      ; 1A80  E83C2A
        call L1113                      ; 1A83  E88DF6
        xor ax,ax                       ; 1A86  33C0
        jmp short L1A96                 ; 1A88  EB0C
L1A8A:
        mov byte ptr ds:[9CA1h],0FFh    ; 1A8A  C606A19CFF
L1A8F:
        mov word ptr ds:[9CA4h],si      ; 1A8F  8936A49C
        stc                             ; 1A93  F9
        jmp short L1A97                 ; 1A94  EB01
L1A96:
        clc                             ; 1A96  F8
L1A97:
        pop es                          ; 1A97  07
        pop di                          ; 1A98  5F
        ret                             ; 1A99  C3
L1A9A:
        push bx                         ; 1A9A  53
        push cx                         ; 1A9B  51
        push dx                         ; 1A9C  52
        push di                         ; 1A9D  57
        push bp                         ; 1A9E  55
        push es                         ; 1A9F  06
        call L0E4F                      ; 1AA0  E8ACF3
        push ds                         ; 1AA3  1E
        pop es                          ; 1AA4  07
        inc si                          ; 1AA5  46
        dec cx                          ; 1AA6  49
        call L102A                      ; 1AA7  E880F5
        jae L1AB1                       ; 1AAA  7305
        mov al,0F5h                     ; 1AAC  B0F5
        jmp near ptr L1BB4              ; 1AAE  E90301
L1AB1:
        mov al,byte ptr [si-63B4h]      ; 1AB1  8A844C9C
        mov di,41Ch                     ; 1AB5  BF1C04
        cmp al,31h                      ; 1AB8  3C31
        je L1AC8                        ; 1ABA  740C
        mov di,0B40h                    ; 1ABC  BF400B
        cmp al,32h                      ; 1ABF  3C32
        je L1AC8                        ; 1AC1  7405
        mov al,0F6h                     ; 1AC3  B0F6
        jmp near ptr L1BB4              ; 1AC5  E9EC00
L1AC8:
        inc si                          ; 1AC8  46
        dec cx                          ; 1AC9  49
        call L102A                      ; 1ACA  E85DF5
        jae L1AD4                       ; 1ACD  7305
        mov al,0C0h                     ; 1ACF  B0C0
        jmp near ptr L1BB4              ; 1AD1  E9E000
L1AD4:
        cmp byte ptr [si-63B4h],5Bh     ; 1AD4  80BC4C9C5B
        je L1B54                        ; 1AD9  7479
        cmp byte ptr [si-63B3h],53h     ; 1ADB  80BC4D9C53
        jne L1B01                       ; 1AE0  751F
        call L1E1A                      ; 1AE2  E83503
        jae L1AEC                       ; 1AE5  7305
        mov al,8Ch                      ; 1AE7  B08C
        jmp near ptr L1BB4              ; 1AE9  E9C800
L1AEC:
        mov al,byte ptr [si-63B6h]      ; 1AEC  8A844A9C
        call L102A                      ; 1AF0  E837F5
        jb L1AFC                        ; 1AF3  7207
        cmp byte ptr [si-63B4h],3Ah     ; 1AF5  80BC4C9C3A
        je L1B18                        ; 1AFA  741C
L1AFC:
        mov al,0ECh                     ; 1AFC  B0EC
        jmp near ptr L1BB4              ; 1AFE  E9B300
L1B01:
        call L1D22                      ; 1B01  E81E02
        jae L1B09                       ; 1B04  7303
        jmp near ptr L1BB7              ; 1B06  E9AE00
L1B09:
        call L102A                      ; 1B09  E81EF5
        cmp byte ptr [si-63B4h],3Ah     ; 1B0C  80BC4C9C3A
        jne L1B35                       ; 1B11  7522
        mov ds:[9F6Ah],ax               ; 1B13  A36A9F
        mov al,48h                      ; 1B16  B048
L1B18:
        mov byte ptr [di-33B6h],al      ; 1B18  88854ACC
        inc si                          ; 1B1C  46
        dec cx                          ; 1B1D  49
        call L102A                      ; 1B1E  E809F5
        jae L1B26                       ; 1B21  7303
        jmp near ptr L1BA7              ; 1B23  E98100
L1B26:
        cmp byte ptr [si-63B4h],5Bh     ; 1B26  80BC4C9C5B
        je L1B54                        ; 1B2B  7427
        call L1D22                      ; 1B2D  E8F201
        jae L1B35                       ; 1B30  7303
        jmp near ptr L1BB7              ; 1B32  E98200
L1B35:
        add di,6h                       ; 1B35  83C706
        push ax                         ; 1B38  50
        db      86h,0C4h                                ; 1B39  xchg   ah,al
        call L11BB                      ; 1B3B  E87DF6
        mov byte ptr [di-33B6h],ah      ; 1B3E  88A54ACC
        mov byte ptr [di-33B4h],al      ; 1B42  88854CCC
        pop ax                          ; 1B46  58
        call L11BB                      ; 1B47  E871F6
        mov byte ptr [di-33B2h],ah      ; 1B4A  88A54ECC
        mov byte ptr [di-33B0h],al      ; 1B4E  888550CC
        jmp short L1BA7                 ; 1B52  EB53
L1B54:
        inc si                          ; 1B54  46
        dec cx                          ; 1B55  49
        call L102A                      ; 1B56  E8D1F4
        jae L1B5F                       ; 1B59  7304
        mov al,0F2h                     ; 1B5B  B0F2
        jmp short L1BB4                 ; 1B5D  EB55
L1B5F:
        mov bp,si                       ; 1B5F  8BEE
        call L1E1A                      ; 1B61  E8B602
        jb L1BB7                        ; 1B64  7251
        or al,al                        ; 1B66  0AC0
        jne L1B74                       ; 1B68  750A
        sub si,2h                       ; 1B6A  83EE02
        add cx,2h                       ; 1B6D  83C102
        mov al,0EBh                     ; 1B70  B0EB
        jmp short L1BB4                 ; 1B72  EB40
L1B74:
        call L102A                      ; 1B74  E8B3F4
        jb L1B86                        ; 1B77  720D
        cmp byte ptr [si-63B4h],5Dh     ; 1B79  80BC4C9C5D
        je L1B84                        ; 1B7E  7404
        mov al,9Ch                      ; 1B80  B09C
        jmp short L1BB4                 ; 1B82  EB30
L1B84:
        inc si                          ; 1B84  46
        dec cx                          ; 1B85  49
L1B86:
        push si                         ; 1B86  56
        mov si,bp                       ; 1B87  8BF5
        add di,6h                       ; 1B89  83C706
        mov byte ptr [di-33B6h],5Bh     ; 1B8C  C6854ACC5B
        mov al,byte ptr [si-63B4h]      ; 1B91  8A844C9C
        mov byte ptr [di-33B4h],al      ; 1B95  88854CCC
        mov al,byte ptr [si-63B3h]      ; 1B99  8A844D9C
        mov byte ptr [di-33B2h],al      ; 1B9D  88854ECC
        mov byte ptr [di-33B0h],5Dh     ; 1BA1  C68550CC5D
        pop si                          ; 1BA6  5E
L1BA7:
        call L102A                      ; 1BA7  E880F4
        jb L1BB0                        ; 1BAA  7204
        mov al,86h                      ; 1BAC  B086
        jmp short L1BB4                 ; 1BAE  EB04
L1BB0:
        xor ax,ax                       ; 1BB0  33C0
        jmp short L1BBC                 ; 1BB2  EB08
L1BB4:
        mov ds:[9CA1h],al               ; 1BB4  A2A19C
L1BB7:
        mov word ptr ds:[9CA4h],si      ; 1BB7  8936A49C
        stc                             ; 1BBB  F9
L1BBC:
        pushf                           ; 1BBC  9C
        call L4241                      ; 1BBD  E88126
        call L4308                      ; 1BC0  E84527
        call L1113                      ; 1BC3  E84DF5
        popf                            ; 1BC6  9D
        pop es                          ; 1BC7  07
        pop bp                          ; 1BC8  5D
        pop di                          ; 1BC9  5F
        pop dx                          ; 1BCA  5A
        pop cx                          ; 1BCB  59
        pop bx                          ; 1BCC  5B
        ret                             ; 1BCD  C3
L1BCE:
        inc si                          ; 1BCE  46
        dec cx                          ; 1BCF  49
        call L1D22                      ; 1BD0  E84F01
        jae L1BD9                       ; 1BD3  7304
        mov al,0FAh                     ; 1BD5  B0FA
        jmp short L1C1E                 ; 1BD7  EB45
L1BD9:
        cmp dl,1h                       ; 1BD9  80FA01
        je L1BE0                        ; 1BDC  7402
        xor ah,ah                       ; 1BDE  32E4
L1BE0:
        mov dx,ax                       ; 1BE0  8BD0
        call L102A                      ; 1BE2  E845F4
        jae L1C1C                       ; 1BE5  7335
        in al,dx                        ; 1BE7  EC
        call L11BB                      ; 1BE8  E8D0F5
        push es                         ; 1BEB  06
        push di                         ; 1BEC  57
        mov di,word ptr ds:[8C65h]      ; 1BED  8B3E658C
        mov es,di                       ; 1BF1  8EC7
        mov di,330h                     ; 1BF3  BF3003
        shl si,1                        ; 1BF6  D1E6
        add di,si                       ; 1BF8  03FE
        mov byte ptr es:[di],3Dh        ; 1BFA  26C6053D
        add di,4h                       ; 1BFE  83C704
        mov byte ptr es:[di],ah         ; 1C01  268825
        add di,2h                       ; 1C04  83C702
        mov byte ptr es:[di],al         ; 1C07  268805
        pop di                          ; 1C0A  5F
        pop es                          ; 1C0B  07
        call L5CCB                      ; 1C0C  E8BC40
        mov al,0F9h                     ; 1C0F  B0F9
        call L109E                      ; 1C11  E88AF4
        mov ah,0h                       ; 1C14  B400
        int 16h                         ; 1C16  CD16
        xor ax,ax                       ; 1C18  33C0
        jmp short L1C26                 ; 1C1A  EB0A
L1C1C:
        mov al,86h                      ; 1C1C  B086
L1C1E:
        mov ds:[9CA1h],al               ; 1C1E  A2A19C
        mov word ptr ds:[9CA4h],si      ; 1C21  8936A49C
        stc                             ; 1C25  F9
L1C26:
        ret                             ; 1C26  C3
L1C27:
        inc si                          ; 1C27  46
        dec cx                          ; 1C28  49
        call L102A                      ; 1C29  E8FEF3
        jb L1C35                        ; 1C2C  7207
        cmp byte ptr [si-63B4h],2Ch     ; 1C2E  80BC4C9C2C
        jne L1C39                       ; 1C33  7504
L1C35:
        mov al,0C0h                     ; 1C35  B0C0
        jmp short L1C8C                 ; 1C37  EB53
L1C39:
        call L1D22                      ; 1C39  E8E600
        jae L1C42                       ; 1C3C  7304
        mov al,0FAh                     ; 1C3E  B0FA
        jmp short L1C8C                 ; 1C40  EB4A
L1C42:
        cmp dl,1h                       ; 1C42  80FA01
        je L1C49                        ; 1C45  7402
        xor ah,ah                       ; 1C47  32E4
L1C49:
        mov ds:[9EFCh],ax               ; 1C49  A3FC9E
        call L102A                      ; 1C4C  E8DBF3
        jb L1C58                        ; 1C4F  7207
        cmp byte ptr [si-63B4h],2Ch     ; 1C51  80BC4C9C2C
        je L1C5C                        ; 1C56  7404
L1C58:
        mov al,0EEh                     ; 1C58  B0EE
        jmp short L1C8C                 ; 1C5A  EB30
L1C5C:
        inc si                          ; 1C5C  46
        dec cx                          ; 1C5D  49
        call L102A                      ; 1C5E  E8C9F3
        jae L1C67                       ; 1C61  7304
        mov al,0F8h                     ; 1C63  B0F8
        jmp short L1C8C                 ; 1C65  EB25
L1C67:
        call L1D22                      ; 1C67  E8B800
        jb L1C8C                        ; 1C6A  7220
        call L102A                      ; 1C6C  E8BBF3
        jb L1C75                        ; 1C6F  7204
        mov al,86h                      ; 1C71  B086
        jmp short L1C8C                 ; 1C73  EB17
L1C75:
        cmp dl,1h                       ; 1C75  80FA01
        je L1C83                        ; 1C78  7409
        mov dx,word ptr ds:[9EFCh]      ; 1C7A  8B16FC9E
        out dx,al                       ; 1C7E  EE
        xor ax,ax                       ; 1C7F  33C0
        jmp short L1C94                 ; 1C81  EB11
L1C83:
        mov dx,word ptr ds:[9EFCh]      ; 1C83  8B16FC9E
        out dx,ax                       ; 1C87  EF
        xor ax,ax                       ; 1C88  33C0
        jmp short L1C94                 ; 1C8A  EB08
L1C8C:
        mov ds:[9CA1h],al               ; 1C8C  A2A19C
        mov word ptr ds:[9CA4h],si      ; 1C8F  8936A49C
        stc                             ; 1C93  F9
L1C94:
        ret                             ; 1C94  C3
L1C95:
        push bx                         ; 1C95  53
        mov di,0h                       ; 1C96  BF0000
        mov dx,word ptr ds:[9F70h]      ; 1C99  8B16709F
        call L102A                      ; 1C9D  E88AF3
        jae L1CA9                       ; 1CA0  7307
        mov byte ptr ds:[9CA1h],0F7h    ; 1CA2  C606A19CF7
        jmp short L1D18                 ; 1CA7  EB6F
L1CA9:
        cmp byte ptr [si-63B4h],2Ah     ; 1CA9  80BC4C9C2A
        jne L1CBF                       ; 1CAE  750F
        mov ax,ds:[9F60h]               ; 1CB0  A1609F
        mov dx,word ptr ds:[9F5Eh]      ; 1CB3  8B165E9F
        mov di,1h                       ; 1CB7  BF0100
        inc si                          ; 1CBA  46
        dec cx                          ; 1CBB  49
        jmp short L1D1F                 ; 1CBC  EB61

        db      90h                ; 1CBE
L1CBF:
        cmp byte ptr [si-63B3h],53h     ; 1CBF  80BC4D9C53
        jne L1CF7                       ; 1CC4  7531
        cmp byte ptr [si-63B4h],43h     ; 1CC6  80BC4C9C43
        jne L1CDC                       ; 1CCB  750F
        mov dx,word ptr ds:[9F70h]      ; 1CCD  8B16709F
        mov di,2h                       ; 1CD1  BF0200
        add si,2h                       ; 1CD4  83C602
        sub cx,2h                       ; 1CD7  83E902
        jmp short L1CE6                 ; 1CDA  EB0A
L1CDC:
        call L1E1A                      ; 1CDC  E83B01
        jb L1D18                        ; 1CDF  7237
        mov dx,word ptr [bx]            ; 1CE1  8B17
        mov di,1h                       ; 1CE3  BF0100
L1CE6:
        call L102A                      ; 1CE6  E841F3
        cmp byte ptr [si-63B4h],3Ah     ; 1CE9  80BC4C9C3A
        je L1D0D                        ; 1CEE  741D
        mov byte ptr ds:[9CA1h],0ECh    ; 1CF0  C606A19CEC
        jmp short L1D18                 ; 1CF5  EB21
L1CF7:
        call L1D22                      ; 1CF7  E82800
        jb L1D18                        ; 1CFA  721C
        call L102A                      ; 1CFC  E82BF3
        jb L1D1F                        ; 1CFF  721E
        cmp byte ptr [si-63B4h],3Ah     ; 1D01  80BC4C9C3A
        jne L1D1F                       ; 1D06  7517
        mov dx,ax                       ; 1D08  8BD0
        mov di,1h                       ; 1D0A  BF0100
L1D0D:
        inc si                          ; 1D0D  46
        dec cx                          ; 1D0E  49
        push di                         ; 1D0F  57
        push dx                         ; 1D10  52
        call L1D22                      ; 1D11  E80E00
        pop dx                          ; 1D14  5A
        pop di                          ; 1D15  5F
        jae L1D1F                       ; 1D16  7307
L1D18:
        mov word ptr ds:[9CA4h],si      ; 1D18  8936A49C
        stc                             ; 1D1C  F9
        jmp short L1D20                 ; 1D1D  EB01
L1D1F:
        clc                             ; 1D1F  F8
L1D20:
        pop bx                          ; 1D20  5B
        ret                             ; 1D21  C3
L1D22:
        call L1DD7                      ; 1D22  E8B200
        jae L1D2A                       ; 1D25  7303
        jmp near ptr L1DD6              ; 1D27  E9AC00
L1D2A:
        mov ds:[9EFFh],ax               ; 1D2A  A3FF9E
        mov byte ptr ds:[9F01h],dl      ; 1D2D  8816019F
        cmp byte ptr [si-63B4h],2Bh     ; 1D31  80BC4C9C2B
        je L1D50                        ; 1D36  7418
        cmp byte ptr [si-63B4h],2Dh     ; 1D38  80BC4C9C2D
        je L1D61                        ; 1D3D  7422
        cmp byte ptr [si-63B4h],2Ah     ; 1D3F  80BC4C9C2A
        je L1D75                        ; 1D44  742F
        cmp byte ptr [si-63B4h],2Fh     ; 1D46  80BC4C9C2F
        je L1D9D                        ; 1D4B  7450
        jmp near ptr L1DD5              ; 1D4D  E98500
L1D50:
        inc si                          ; 1D50  46
        dec cx                          ; 1D51  49
        call L1DD7                      ; 1D52  E88200
        jb L1DD6                        ; 1D55  727F
        or dl,byte ptr ds:[9F01h]       ; 1D57  0A16019F
        add ax,word ptr ds:[9EFFh]      ; 1D5B  0306FF9E
        jmp short L1D2A                 ; 1D5F  EBC9
L1D61:
        inc si                          ; 1D61  46
        dec cx                          ; 1D62  49
        call L1DD7                      ; 1D63  E87100
        jb L1DD6                        ; 1D66  726E
        or dl,byte ptr ds:[9F01h]       ; 1D68  0A16019F
        sub word ptr ds:[9EFFh],ax      ; 1D6C  2906FF9E
        mov ax,ds:[9EFFh]               ; 1D70  A1FF9E
        jmp short L1D2A                 ; 1D73  EBB5
L1D75:
        inc si                          ; 1D75  46
        dec cx                          ; 1D76  49
        call L1DD7                      ; 1D77  E85D00
        jb L1DD6                        ; 1D7A  725A
        or dl,byte ptr ds:[9F01h]       ; 1D7C  0A16019F
        or dl,dl                        ; 1D80  0AD2
        je L1D8C                        ; 1D82  7408
        push dx                         ; 1D84  52
        mul word ptr ds:[9EFFh]         ; 1D85  F726FF9E
        pop dx                          ; 1D89  5A
        jmp short L1D2A                 ; 1D8A  EB9E
L1D8C:
        push dx                         ; 1D8C  52
        mov dx,word ptr ds:[9EFFh]      ; 1D8D  8B16FF9E
        mul dl                          ; 1D91  F6E2
        pop dx                          ; 1D93  5A
        or ah,ah                        ; 1D94  0AE4
        je L1D9B                        ; 1D96  7403
        or dl,1h                        ; 1D98  80CA01
L1D9B:
        jmp short L1D2A                 ; 1D9B  EB8D
L1D9D:
        inc si                          ; 1D9D  46
        dec cx                          ; 1D9E  49
        call L1DD7                      ; 1D9F  E83500
        jb L1DD6                        ; 1DA2  7232
        or ax,ax                        ; 1DA4  0BC0
        je L1DCD                        ; 1DA6  7425
        or dl,byte ptr ds:[9F01h]       ; 1DA8  0A16019F
        je L1DBD                        ; 1DAC  740F
        push dx                         ; 1DAE  52
        push bx                         ; 1DAF  53
        mov bx,ax                       ; 1DB0  8BD8
        mov ax,ds:[9EFFh]               ; 1DB2  A1FF9E
        cwd                             ; 1DB5  99
        div bx                          ; 1DB6  F7F3
        pop dx                          ; 1DB8  5A
        pop dx                          ; 1DB9  5A
        jmp near ptr L1D2A              ; 1DBA  E96DFF
L1DBD:
        push dx                         ; 1DBD  52
        push bx                         ; 1DBE  53
        mov bl,al                       ; 1DBF  8AD8
        mov ax,ds:[9EFFh]               ; 1DC1  A1FF9E
        div bl                          ; 1DC4  F6F3
        xor ah,ah                       ; 1DC6  32E4
        pop bx                          ; 1DC8  5B
        pop dx                          ; 1DC9  5A
        jmp near ptr L1D2A              ; 1DCA  E95DFF
L1DCD:
        mov byte ptr ds:[9CA1h],93h     ; 1DCD  C606A19C93
        stc                             ; 1DD2  F9
        jmp short L1DD6                 ; 1DD3  EB01
L1DD5:
        clc                             ; 1DD5  F8
L1DD6:
        ret                             ; 1DD6  C3
L1DD7:
        call L102A                      ; 1DD7  E850F2
        jae L1DE3                       ; 1DDA  7307
        mov byte ptr ds:[9CA1h],0F4h    ; 1DDC  C606A19CF4
        jmp short L1E0B                 ; 1DE1  EB28
L1DE3:
        cmp byte ptr [si-63B4h],2Ah     ; 1DE3  80BC4C9C2A
        jne L1DF3                       ; 1DE8  7509
        mov ax,ds:[9F60h]               ; 1DEA  A1609F
        mov dl,1h                       ; 1DED  B201
        inc si                          ; 1DEF  46
        dec cx                          ; 1DF0  49
        jmp short L1E12                 ; 1DF1  EB1F
L1DF3:
        call L1E1A                      ; 1DF3  E82400
        jb L1DFE                        ; 1DF6  7206
        mov dl,al                       ; 1DF8  8AD0
        mov ax,word ptr [bx]            ; 1DFA  8B07
        jmp short L1E12                 ; 1DFC  EB14
L1DFE:
        call L1F4E                      ; 1DFE  E84D01
        jb L1E0B                        ; 1E01  7208
        inc dl                          ; 1E03  FEC2
        shr dx,1                        ; 1E05  D1EA
        shr dx,1                        ; 1E07  D1EA
        jmp short L1E12                 ; 1E09  EB07
L1E0B:
        mov word ptr ds:[9CA4h],si      ; 1E0B  8936A49C
        stc                             ; 1E0F  F9
        jmp short L1E19                 ; 1E10  EB07
L1E12:
        or dl,dl                        ; 1E12  0AD2
        jne L1E18                       ; 1E14  7502
        xor ah,ah                       ; 1E16  32E4
L1E18:
        clc                             ; 1E18  F8
L1E19:
        ret                             ; 1E19  C3
L1E1A:
        push cx                         ; 1E1A  51
        push di                         ; 1E1B  57
        push si                         ; 1E1C  56
        push es                         ; 1E1D  06
        push cs                         ; 1E1E  0E
        pop es                          ; 1E1F  07
        mov al,byte ptr [si-63B4h]      ; 1E20  8A844C9C
        mov ah,byte ptr [si-63B3h]      ; 1E24  8AA44D9C
        cld                             ; 1E28  FC
        mov di,0E0D4h                   ; 1E29  BFD4E0
        mov cx,9h                       ; 1E2C  B90900
        repne scasw                     ; 1E2F  F2AF
        jcxz L1E44                      ; 1E31  E311
        sub di,2h                       ; 1E33  83EF02
        sub di,0E0D4h                   ; 1E36  81EFD4E0
        add di,2104h                    ; 1E3A  81C70421
        mov bx,word ptr [di]            ; 1E3E  8B1D
        mov al,0h                       ; 1E40  B000
        jmp short L1E5D                 ; 1E42  EB19
L1E44:
        mov cx,11h                      ; 1E44  B91100
        mov di,0E0E4h                   ; 1E47  BFE4E0
        repne scasw                     ; 1E4A  F2AF
        jcxz L1E69                      ; 1E4C  E31B
        sub di,2h                       ; 1E4E  83EF02
        sub di,0E0E4h                   ; 1E51  81EFE4E0
        add di,2114h                    ; 1E55  81C71421
        mov bx,word ptr [di]            ; 1E59  8B1D
        mov al,1h                       ; 1E5B  B001
L1E5D:
        pop es                          ; 1E5D  07
        pop si                          ; 1E5E  5E
        pop di                          ; 1E5F  5F
        pop cx                          ; 1E60  59
        sub cx,2h                       ; 1E61  83E902
        add si,2h                       ; 1E64  83C602
        clc                             ; 1E67  F8
        ret                             ; 1E68  C3
L1E69:
        pop es                          ; 1E69  07
        pop si                          ; 1E6A  5E
        pop di                          ; 1E6B  5F
        pop cx                          ; 1E6C  59
        mov byte ptr ds:[9CA1h],0A6h    ; 1E6D  C606A19CA6
        stc                             ; 1E72  F9
        ret                             ; 1E73  C3
L1E74:
        push di                         ; 1E74  57
        push es                         ; 1E75  06
        push ds                         ; 1E76  1E
        pop es                          ; 1E77  07
        push si                         ; 1E78  56
        push cx                         ; 1E79  51
        lea di,ds:[9C4Ch]               ; 1E7A  8D3E4C9C
        add di,si                       ; 1E7E  03FE
        repne scasb                     ; 1E80  F2AE
        jcxz L1E8F                      ; 1E82  E30B
        sub di,9C4Ch                    ; 1E84  81EF4C9C
        mov si,di                       ; 1E88  8BF7
        pop di                          ; 1E8A  5F
        pop di                          ; 1E8B  5F
        clc                             ; 1E8C  F8
        jmp short L1E92                 ; 1E8D  EB03
L1E8F:
        stc                             ; 1E8F  F9
        pop cx                          ; 1E90  59
        pop si                          ; 1E91  5E
L1E92:
        pop es                          ; 1E92  07
        pop di                          ; 1E93  5F
        ret                             ; 1E94  C3
L1E95:
        push dx                         ; 1E95  52
        push di                         ; 1E96  57
        mov byte ptr ds:[9C74h],0h      ; 1E97  C606749C00
        lea di,ds:[9C75h]               ; 1E9C  8D3E759C
L1EA0:
        cmp byte ptr [si-63B4h],27h     ; 1EA0  80BC4C9C27
        je L1EC0                        ; 1EA5  7419
        call L1D22                      ; 1EA7  E878FE
        jb L1F07                        ; 1EAA  725B
        mov byte ptr [di],al            ; 1EAC  8805
        inc di                          ; 1EAE  47
        inc byte ptr ds:[9C74h]         ; 1EAF  FE06749C
        or dl,dl                        ; 1EB3  0AD2
        je L1EDC                        ; 1EB5  7425
        mov byte ptr [di],ah            ; 1EB7  8825
        inc di                          ; 1EB9  47
        inc byte ptr ds:[9C74h]         ; 1EBA  FE06749C
        jmp short L1EDC                 ; 1EBE  EB1C
L1EC0:
        inc si                          ; 1EC0  46
        dec cx                          ; 1EC1  49
        je L1F05                        ; 1EC2  7441
        cmp byte ptr [si-63B4h],27h     ; 1EC4  80BC4C9C27
        je L1ED8                        ; 1EC9  740D
        mov al,byte ptr [si-63B4h]      ; 1ECB  8A844C9C
        mov byte ptr [di],al            ; 1ECF  8805
        inc di                          ; 1ED1  47
        inc byte ptr ds:[9C74h]         ; 1ED2  FE06749C
        jmp short L1EC0                 ; 1ED6  EBE8
L1ED8:
        inc si                          ; 1ED8  46
        dec cx                          ; 1ED9  49
        je L1F05                        ; 1EDA  7429
L1EDC:
        cmp byte ptr [si-63B4h],20h     ; 1EDC  80BC4C9C20
        jne L1EEF                       ; 1EE1  750C
        call L102A                      ; 1EE3  E844F1
        jb L1F05                        ; 1EE6  721D
        cmp byte ptr [si-63B4h],2Ch     ; 1EE8  80BC4C9C2C
        jne L1EA0                       ; 1EED  75B1
L1EEF:
        cmp byte ptr [si-63B4h],2Ch     ; 1EEF  80BC4C9C2C
        je L1EFE                        ; 1EF4  7408
        mov al,0EEh                     ; 1EF6  B0EE
        mov ds:[9CA1h],al               ; 1EF8  A2A19C
        stc                             ; 1EFB  F9
        jmp short L1F07                 ; 1EFC  EB09
L1EFE:
        inc si                          ; 1EFE  46
        dec cx                          ; 1EFF  49
        call L102A                      ; 1F00  E827F1
        jae L1EA0                       ; 1F03  739B
L1F05:
        xor ax,ax                       ; 1F05  33C0
L1F07:
        pop di                          ; 1F07  5F
        pop dx                          ; 1F08  5A
        ret                             ; 1F09  C3
L1F0A:
        push bx                         ; 1F0A  53
        push es                         ; 1F0B  06
        mov es,word ptr ds:[9F05h]      ; 1F0C  8E06059F
        mov bx,word ptr ds:[9F07h]      ; 1F10  8B1E079F
        mov byte ptr es:[bx],al         ; 1F14  268807
        cmp byte ptr es:[bx],al         ; 1F17  263807
        jne L1F37                       ; 1F1A  751B
        call L1F40                      ; 1F1C  E82100
        cmp dl,1h                       ; 1F1F  80FA01
        jne L1F2F                       ; 1F22  750B
        mov byte ptr es:[bx],ah         ; 1F24  268827
        cmp ah,byte ptr es:[bx]         ; 1F27  263A27
        jne L1F37                       ; 1F2A  750B
        call L1F40                      ; 1F2C  E81100
L1F2F:
        mov word ptr ds:[9F07h],bx      ; 1F2F  891E079F
        xor ax,ax                       ; 1F33  33C0
        jmp short L1F3D                 ; 1F35  EB06
L1F37:
        mov al,0EFh                     ; 1F37  B0EF
        call L109E                      ; 1F39  E862F1
        stc                             ; 1F3C  F9
L1F3D:
        pop es                          ; 1F3D  07
        pop bx                          ; 1F3E  5B
        ret                             ; 1F3F  C3
L1F40:
        inc bx                          ; 1F40  43
        jne L1F4D                       ; 1F41  750A
        add word ptr ds:[9F05h],1000h   ; 1F43  8106059F0010
        mov es,word ptr ds:[9F05h]      ; 1F49  8E06059F
L1F4D:
        ret                             ; 1F4D  C3
L1F4E:
        push di                         ; 1F4E  57
        cmp byte ptr [si-63B4h],25h     ; 1F4F  80BC4C9C25
        jne L1F5B                       ; 1F54  7505
        call L1F63                      ; 1F56  E80A00
        jmp short L1F61                 ; 1F59  EB06
L1F5B:
        call L1FC3                      ; 1F5B  E86500
        call L1FED                      ; 1F5E  E88C00
L1F61:
        pop di                          ; 1F61  5F
        ret                             ; 1F62  C3
L1F63:
        push bx                         ; 1F63  53
        mov bx,0Ah                      ; 1F64  BB0A00
        inc si                          ; 1F67  46
        dec cx                          ; 1F68  49
        jb L1FB0                        ; 1F69  7245
        call L102A                      ; 1F6B  E8BCF0
        jb L1FAB                        ; 1F6E  723B
        call L1FB2                      ; 1F70  E83F00
        jb L1FAB                        ; 1F73  7236
        mov ax,dx                       ; 1F75  8BC2
L1F77:
        inc si                          ; 1F77  46
        dec cx                          ; 1F78  49
        jb L1F91                        ; 1F79  7216
        call L1FB2                      ; 1F7B  E83400
        jb L1F91                        ; 1F7E  7211
        push dx                         ; 1F80  52
        mul bx                          ; 1F81  F7E3
        pop dx                          ; 1F83  5A
        pushf                           ; 1F84  9C
        add ax,dx                       ; 1F85  03C2
        popf                            ; 1F87  9D
        jae L1F77                       ; 1F88  73ED
        mov byte ptr ds:[9CA1h],92h     ; 1F8A  C606A19C92
        jmp short L1FB0                 ; 1F8F  EB1F
L1F91:
        mov dl,4h                       ; 1F91  B204
        mov bx,0F000h                   ; 1F93  BB00F0
L1F96:
        db      85h,0C3h                                ; 1F96  test   bx,ax
        jne L1FB0                       ; 1F98  7516
        shr bx,1                        ; 1F9A  D1EB
        shr bx,1                        ; 1F9C  D1EB
        shr bx,1                        ; 1F9E  D1EB
        shr bx,1                        ; 1FA0  D1EB
        dec dl                          ; 1FA2  FECA
        jne L1F96                       ; 1FA4  75F0
        inc dl                          ; 1FA6  FEC2
        clc                             ; 1FA8  F8
        jmp short L1FB0                 ; 1FA9  EB05
L1FAB:
        mov byte ptr ds:[9CA1h],90h     ; 1FAB  C606A19C90
L1FB0:
        pop bx                          ; 1FB0  5B
        ret                             ; 1FB1  C3
L1FB2:
        xor dx,dx                       ; 1FB2  33D2
        mov dl,byte ptr [si-63B4h]      ; 1FB4  8A944C9C
        cmp dl,3Ah                      ; 1FB8  80FA3A
        jb L1FBF                        ; 1FBB  7202
        xor dx,dx                       ; 1FBD  33D2
L1FBF:
        sub dl,30h                      ; 1FBF  80EA30
        ret                             ; 1FC2  C3
L1FC3:
        push ax                         ; 1FC3  50
        push cx                         ; 1FC4  51
        mov di,si                       ; 1FC5  8BFE
        mov dx,0h                       ; 1FC7  BA0000
        cmp cx,4h                       ; 1FCA  83F904
        jbe L1FD2                       ; 1FCD  7603
        mov cx,4h                       ; 1FCF  B90400
L1FD2:
        mov al,byte ptr [di-63B4h]      ; 1FD2  8A854C9C
        cmp al,30h                      ; 1FD6  3C30
        jb L1FEA                        ; 1FD8  7210
        cmp al,39h                      ; 1FDA  3C39
        jbe L1FE6                       ; 1FDC  7608
        cmp al,40h                      ; 1FDE  3C40
        jbe L1FEA                       ; 1FE0  7608
        cmp al,5Ah                      ; 1FE2  3C5A
        ja L1FEA                        ; 1FE4  7704
L1FE6:
        inc di                          ; 1FE6  47
        inc dx                          ; 1FE7  42
        loop L1FD2                      ; 1FE8  E2E8
L1FEA:
        pop cx                          ; 1FEA  59
        pop ax                          ; 1FEB  58
        ret                             ; 1FEC  C3
L1FED:
        push dx                         ; 1FED  52
        push bx                         ; 1FEE  53
        xor dx,dx                       ; 1FEF  33D2
        mov bx,di                       ; 1FF1  8BDF
        sub bx,si                       ; 1FF3  2BDE
        cmp bx,1h                       ; 1FF5  83FB01
        jae L1FFD                       ; 1FF8  7303
        jmp near ptr L2087              ; 1FFA  E98A00
L1FFD:
        jne L2011                       ; 1FFD  7512
        mov ah,30h                      ; 1FFF  B430
        mov al,byte ptr [si-63B4h]      ; 2001  8A844C9C
        call L208C                      ; 2005  E88400
        call L121B                      ; 2008  E810F2
        mov dl,al                       ; 200B  8AD0
        mov dh,0h                       ; 200D  B600
        jmp short L2087                 ; 200F  EB76
L2011:
        cmp bx,2h                       ; 2011  83FB02
        jne L202D                       ; 2014  7517
        mov ah,byte ptr [si-63B4h]      ; 2016  8AA44C9C
        call L208C                      ; 201A  E86F00
        mov al,byte ptr [si-63B4h]      ; 201D  8A844C9C
        call L208C                      ; 2021  E86800
        call L121B                      ; 2024  E8F4F1
        mov dl,al                       ; 2027  8AD0
        mov dh,0h                       ; 2029  B600
        jmp short L2087                 ; 202B  EB5A
L202D:
        cmp bx,3h                       ; 202D  83FB03
        jne L2057                       ; 2030  7525
        mov ah,30h                      ; 2032  B430
        mov al,byte ptr [si-63B4h]      ; 2034  8A844C9C
        call L208C                      ; 2038  E85100
        call L121B                      ; 203B  E8DDF1
        jb L2087                        ; 203E  7247
        mov dh,al                       ; 2040  8AF0
        mov ah,byte ptr [si-63B4h]      ; 2042  8AA44C9C
        call L208C                      ; 2046  E84300
        mov al,byte ptr [si-63B4h]      ; 2049  8A844C9C
        call L208C                      ; 204D  E83C00
        call L121B                      ; 2050  E8C8F1
        mov dl,al                       ; 2053  8AD0
        jmp short L2087                 ; 2055  EB30
L2057:
        cmp bx,4h                       ; 2057  83FB04
        jne L2086                       ; 205A  752A
        mov ah,byte ptr [si-63B4h]      ; 205C  8AA44C9C
        call L208C                      ; 2060  E82900
        mov al,byte ptr [si-63B4h]      ; 2063  8A844C9C
        call L208C                      ; 2067  E82200
        call L121B                      ; 206A  E8AEF1
        jb L2087                        ; 206D  7218
        mov dh,al                       ; 206F  8AF0
        mov ah,byte ptr [si-63B4h]      ; 2071  8AA44C9C
        call L208C                      ; 2075  E81400
        mov al,byte ptr [si-63B4h]      ; 2078  8A844C9C
        call L208C                      ; 207C  E80D00
        call L121B                      ; 207F  E899F1
        mov dl,al                       ; 2082  8AD0
        jmp short L2087                 ; 2084  EB01
L2086:
        stc                             ; 2086  F9
L2087:
        mov ax,dx                       ; 2087  8BC2
        pop bx                          ; 2089  5B
        pop dx                          ; 208A  5A
        ret                             ; 208B  C3
L208C:
        push ax                         ; 208C  50
        mov ah,30h                      ; 208D  B430
        mov al,byte ptr [si-63B4h]      ; 208F  8A844C9C
        call L121B                      ; 2093  E885F1
        jb L209D                        ; 2096  7205
        inc si                          ; 2098  46
        dec cx                          ; 2099  49
        clc                             ; 209A  F8
        jmp short L20A7                 ; 209B  EB0A
L209D:
        mov byte ptr ds:[9CA1h],0F3h    ; 209D  C606A19CF3
        mov word ptr ds:[9CA4h],si      ; 20A2  8936A49C
        stc                             ; 20A6  F9
L20A7:
        pop ax                          ; 20A7  58
        ret                             ; 20A8  C3
L20A9:
        push di                         ; 20A9  57
        push cx                         ; 20AA  51
        mov di,460h                     ; 20AB  BF6004
        mov cx,2Ch                      ; 20AE  B92C00
L20B1:
        mov byte ptr [di-33B6h],20h     ; 20B1  C6854ACC20
        add di,2h                       ; 20B6  83C702
        loop L20B1                      ; 20B9  E2F6
        call L20C1                      ; 20BB  E80300
        pop cx                          ; 20BE  59
        pop di                          ; 20BF  5F
        ret                             ; 20C0  C3
L20C1:
        push ax                         ; 20C1  50
        push cx                         ; 20C2  51
        push di                         ; 20C3  57
        push es                         ; 20C4  06
        mov es,word ptr ds:[8C65h]      ; 20C5  8E06658C
        mov di,460h                     ; 20C9  BF6004
        mov cx,2Ch                      ; 20CC  B92C00
        mov al,20h                      ; 20CF  B020
        call L12C5                      ; 20D1  E8F1F1
L20D4:
        mov byte ptr es:[di],al         ; 20D4  268805
        add di,2h                       ; 20D7  83C702
        loop L20D4                      ; 20DA  E2F8
        sti                             ; 20DC  FB
        pop es                          ; 20DD  07
        pop di                          ; 20DE  5F
        pop cx                          ; 20DF  59
        pop ax                          ; 20E0  58
        ret                             ; 20E1  C3
L20E2:
        push ax                         ; 20E2  50
        push cx                         ; 20E3  51
        push di                         ; 20E4  57
        push si                         ; 20E5  56
        mov si,500h                     ; 20E6  BE0005
        mov di,460h                     ; 20E9  BF6004
        mov cx,2Ch                      ; 20EC  B92C00
L20EF:
        mov al,byte ptr [si-33B6h]      ; 20EF  8A844ACC
        mov byte ptr [di-33B6h],al      ; 20F3  88854ACC
        add si,2h                       ; 20F7  83C602
        add di,2h                       ; 20FA  83C702
        loop L20EF                      ; 20FD  E2F0
        pop si                          ; 20FF  5E
        pop di                          ; 2100  5F
        pop cx                          ; 2101  59
        pop ax                          ; 2102  58
        ret                             ; 2103  C3

        db      6Ch,9Fh,78h,9Fh,7Eh,9Fh,72h,9Fh,6Dh,9Fh,79h,9Fh,7Fh,9Fh,73h,9Fh                ; 2104
        db      6Ch,9Fh,78h,9Fh,7Eh,9Fh,72h,9Fh,80h,9Fh,7Ah,9Fh,6Eh,9Fh,74h,9Fh                ; 2114
        db      7Ch,9Fh,70h,9Fh,82h,9Fh,76h,9Fh,8Eh,9Fh,84h,9Fh,68h,9Fh,6Ah,9Fh                ; 2124
L2134:
        cmp byte ptr [si-63B3h],4Fh     ; 2134  80BC4D9C4F
        je L2140                        ; 2139  7405
        call L2144                      ; 213B  E80600
        jmp short L2143                 ; 213E  EB03
L2140:
        call L21C9                      ; 2140  E88600
L2143:
        ret                             ; 2143  C3
L2144:
        push di                         ; 2144  57
        push es                         ; 2145  06
        push ds                         ; 2146  1E
        call L5CCB                      ; 2147  E8813B
        call L221F                      ; 214A  E8D200
        jb L21C5                        ; 214D  7276
        cld                             ; 214F  FC
L2150:
        cmpsb                           ; 2150  A6
        jne L217A                       ; 2151  7527
        call L22B5                      ; 2153  E85F01
        loop L2150                      ; 2156  E2F8
        pop ds                          ; 2158  1F
        push ds                         ; 2159  1E
        mov byte ptr ds:[9CA1h],0BAh    ; 215A  C606A19CBA
        call L20C1                      ; 215F  E85FFF
        call L08B5                      ; 2162  E850E7
        call L10C6                      ; 2165  E85EEF
        call L126F                      ; 2168  E804F1
L216B:
        mov ah,1h                       ; 216B  B401
        int 16h                         ; 216D  CD16
        je L216B                        ; 216F  74FA
        call L5CDE                      ; 2171  E86A3B
        call L2A32                      ; 2174  E8BB08
        clc                             ; 2177  F8
        jmp short L21C5                 ; 2178  EB4B
L217A:
        mov ax,ds                       ; 217A  8CD8
        pop ds                          ; 217C  1F
        push ds                         ; 217D  1E
        dec si                          ; 217E  4E
        dec di                          ; 217F  4F
        mov word ptr ds:[8BF6h],es      ; 2180  8C06F68B
        call L22CE                      ; 2184  E84701
        jae L218E                       ; 2187  7305
        mov ds:[9F6Ah],ax               ; 2189  A36A9F
        mov al,48h                      ; 218C  B048
L218E:
        mov ds:[0D066h],al              ; 218E  A266D0
        mov ax,ds:[8BF6h]               ; 2191  A1F68B
        call L22CE                      ; 2194  E83701
        jae L219E                       ; 2197  7305
        mov ds:[9F68h],ax               ; 2199  A3689F
        mov al,46h                      ; 219C  B046
L219E:
        mov ds:[0D78Ah],al              ; 219E  A28AD7
        mov word ptr ds:[8BF4h],di      ; 21A1  893EF48B
        mov ax,si                       ; 21A5  8BC6
        mov di,422h                     ; 21A7  BF2204
        call L4474                      ; 21AA  E8C722
        mov di,0B46h                    ; 21AD  BF460B
        mov ax,ds:[8BF4h]               ; 21B0  A1F48B
        call L4474                      ; 21B3  E8BE22
        call L4241                      ; 21B6  E88820
        call L4308                      ; 21B9  E84C21
        call L1113                      ; 21BC  E854EF
        mov byte ptr ds:[9CA1h],0BBh    ; 21BF  C606A19CBB
        stc                             ; 21C4  F9
L21C5:
        pop ds                          ; 21C5  1F
        pop es                          ; 21C6  07
        pop di                          ; 21C7  5F
        ret                             ; 21C8  C3
L21C9:
        push di                         ; 21C9  57
        push es                         ; 21CA  06
        push ds                         ; 21CB  1E
        call L100A                      ; 21CC  E83BEE
        call L5CCB                      ; 21CF  E8F93A
        call L221F                      ; 21D2  E84A00
        jb L221B                        ; 21D5  7244
        cld                             ; 21D7  FC
L21D8:
        lodsb                           ; 21D8  AC
        stosb                           ; 21D9  AA
        cmp al,byte ptr es:[di-1h]      ; 21DA  263A45FF
        jne L2213                       ; 21DE  7533
        call L22B5                      ; 21E0  E8D200
        loop L21D8                      ; 21E3  E2F3
        pop ds                          ; 21E5  1F
        push ds                         ; 21E6  1E
        call L20A9                      ; 21E7  E8BFFE
        call L44BF                      ; 21EA  E8D222
        call L4308                      ; 21ED  E81821
        call L1113                      ; 21F0  E820EF
        mov byte ptr ds:[9CA1h],0BCh    ; 21F3  C606A19CBC
        call L20C1                      ; 21F8  E8C6FE
        call L08B5                      ; 21FB  E8B7E6
        call L10C6                      ; 21FE  E8C5EE
        call L126F                      ; 2201  E86BF0
L2204:
        mov ah,1h                       ; 2204  B401
        int 16h                         ; 2206  CD16
        je L2204                        ; 2208  74FA
        call L5CDE                      ; 220A  E8D13A
        call L2A32                      ; 220D  E82208
        clc                             ; 2210  F8
        jmp short L221B                 ; 2211  EB08
L2213:
        pop ds                          ; 2213  1F
        push ds                         ; 2214  1E
        mov byte ptr ds:[9CA1h],0BDh    ; 2215  C606A19CBD
        stc                             ; 221A  F9
L221B:
        pop ds                          ; 221B  1F
        pop es                          ; 221C  07
        pop di                          ; 221D  5F
        ret                             ; 221E  C3
L221F:
        call L1001                      ; 221F  E8DFED
        jae L2227                       ; 2222  7303
        jmp near ptr L22AA              ; 2224  E98300
L2227:
        call L1C95                      ; 2227  E86BFA
        jae L222F                       ; 222A  7303
        jmp near ptr L22B4              ; 222C  E98500
L222F:
        cmp di,0h                       ; 222F  83FF00
        jne L2238                       ; 2232  7504
        mov dx,word ptr ds:[9F76h]      ; 2234  8B16769F
L2238:
        mov word ptr ds:[8BF2h],dx      ; 2238  8916F28B
        mov ds:[8BF0h],ax               ; 223C  A3F08B
        call L102A                      ; 223F  E8E8ED
        jb L22A2                        ; 2242  725E
        cmp byte ptr [si-63B4h],2Ch     ; 2244  80BC4C9C2C
        jne L22A2                       ; 2249  7557
        call L1001                      ; 224B  E8B3ED
        jb L22AA                        ; 224E  725A
        mov word ptr ds:[9CA4h],si      ; 2250  8936A49C
        call L1C95                      ; 2254  E83EFA
        jb L22B4                        ; 2257  725B
        cmp di,0h                       ; 2259  83FF00
        jne L2262                       ; 225C  7504
        mov dx,word ptr ds:[9F76h]      ; 225E  8B16769F
L2262:
        mov word ptr ds:[8BF6h],dx      ; 2262  8916F68B
        mov ds:[8BF4h],ax               ; 2266  A3F48B
        call L102A                      ; 2269  E8BEED
        jb L22A2                        ; 226C  7234
        cmp byte ptr [si-63B4h],2Ch     ; 226E  80BC4C9C2C
        jne L22A2                       ; 2273  752D
        call L1001                      ; 2275  E889ED
        jb L22A6                        ; 2278  722C
        call L1D22                      ; 227A  E8A5FA
        jb L22AF                        ; 227D  7230
        mov ds:[8BF8h],ax               ; 227F  A3F88B
        call L102A                      ; 2282  E8A5ED
        jae L229E                       ; 2285  7317
        mov cx,word ptr ds:[8BF8h]      ; 2287  8B0EF88B
        mov di,word ptr ds:[8BF4h]      ; 228B  8B3EF48B
        mov es,word ptr ds:[8BF6h]      ; 228F  8E06F68B
        mov si,word ptr ds:[8BF0h]      ; 2293  8B36F08B
        mov ds,word ptr ds:[8BF2h]      ; 2297  8E1EF28B
        clc                             ; 229B  F8
        jmp short L22B4                 ; 229C  EB16
L229E:
        mov al,86h                      ; 229E  B086
        jmp short L22AC                 ; 22A0  EB0A
L22A2:
        mov al,0EEh                     ; 22A2  B0EE
        jmp short L22AC                 ; 22A4  EB06
L22A6:
        mov al,0C4h                     ; 22A6  B0C4
        jmp short L22AC                 ; 22A8  EB02
L22AA:
        mov al,0C0h                     ; 22AA  B0C0
L22AC:
        mov ds:[9CA1h],al               ; 22AC  A2A19C
L22AF:
        mov word ptr ds:[9CA4h],si      ; 22AF  8936A49C
        stc                             ; 22B3  F9
L22B4:
        ret                             ; 22B4  C3
L22B5:
        cmp si,0h                       ; 22B5  83FE00
        jne L22C1                       ; 22B8  7507
        mov ax,ds                       ; 22BA  8CD8
        add ax,1000h                    ; 22BC  050010
        mov ds,ax                       ; 22BF  8ED8
L22C1:
        cmp di,0h                       ; 22C1  83FF00
        jne L22CD                       ; 22C4  7507
        mov ax,es                       ; 22C6  8CC0
        add ax,1000h                    ; 22C8  050010
        mov es,ax                       ; 22CB  8EC0
L22CD:
        ret                             ; 22CD  C3
L22CE:
        cmp ax,word ptr ds:[9F76h]      ; 22CE  3B06769F
        jne L22D8                       ; 22D2  7504
        mov al,44h                      ; 22D4  B044
        jmp short L2303                 ; 22D6  EB2B
L22D8:
        cmp ax,word ptr ds:[9F70h]      ; 22D8  3B06709F
        jne L22E2                       ; 22DC  7504
        mov al,43h                      ; 22DE  B043
        jmp short L2303                 ; 22E0  EB21
L22E2:
        cmp ax,word ptr ds:[9F7Ch]      ; 22E2  3B067C9F
        jne L22EC                       ; 22E6  7504
        mov al,45h                      ; 22E8  B045
        jmp short L2303                 ; 22EA  EB17
L22EC:
        cmp ax,word ptr ds:[9F82h]      ; 22EC  3B06829F
        jne L22F6                       ; 22F0  7504
        mov al,53h                      ; 22F2  B053
        jmp short L2303                 ; 22F4  EB0D
L22F6:
        cmp ax,word ptr ds:[9F6Ah]      ; 22F6  3B066A9F
        jne L2300                       ; 22FA  7504
        mov al,48h                      ; 22FC  B048
        jmp short L2303                 ; 22FE  EB03
L2300:
        stc                             ; 2300  F9
        jmp short L2304                 ; 2301  EB01
L2303:
        clc                             ; 2303  F8
L2304:
        ret                             ; 2304  C3
L2305:
        cmp word ptr [si-63B3h],3638h   ; 2305  81BC4D9C3836
        je L2319                        ; 230B  740C
        mov byte ptr ds:[9CA1h],0FEh    ; 230D  C606A19CFE
        mov word ptr ds:[9CA4h],si      ; 2312  8936A49C
        stc                             ; 2316  F9
        jmp short L235D                 ; 2317  EB44
L2319:
        add si,3h                       ; 2319  83C603
        sub cx,3h                       ; 231C  83E903
        call L102A                      ; 231F  E808ED
        jae L2331                       ; 2322  730D
        inc si                          ; 2324  46
        mov al,ds:[8BFAh]               ; 2325  A0FA8B
        and al,3h                       ; 2328  2403
        cmp al,3h                       ; 232A  3C03
        call L13E3                      ; 232C  E8B4F0
        jmp short L235D                 ; 232F  EB2C
L2331:
        call L2809                      ; 2331  E8D504
        jb L235D                        ; 2334  7227
        or al,al                        ; 2336  0AC0
        je L2341                        ; 2338  7407
        or byte ptr ds:[8BFAh],3h       ; 233A  800EFA8B03
        jmp short L2346                 ; 233F  EB05
L2341:
        and byte ptr ds:[8BFAh],0FCh    ; 2341  8026FA8BFC
L2346:
        call L20A9                      ; 2346  E860FD
        mov si,500h                     ; 2349  BE0005
        call L1252                      ; 234C  E803EF
        mov word ptr ds:[9ED5h],bx      ; 234F  891ED59E
        call L44BF                      ; 2353  E86921
        call L1113                      ; 2356  E8BAED
        xor ax,ax                       ; 2359  33C0
        jmp short L235D                 ; 235B  EB00
L235D:
        ret                             ; 235D  C3
L235E:
        mov ax,ds:[9F76h]               ; 235E  A1769F
        mov ds:[8C20h],ax               ; 2361  A3208C
        call L2477                      ; 2364  E81001
        jb L2398                        ; 2367  722F
        call L259A                      ; 2369  E82E02
        jb L2390                        ; 236C  7222
        jne L2390                       ; 236E  7520
        mov ax,ds:[8C24h]               ; 2370  A1248C
        mov cl,4h                       ; 2373  B104
        mov ch,al                       ; 2375  8AE8
        shr ax,cl                       ; 2377  D3E8
        and ch,0Fh                      ; 2379  80E50F
        je L237F                        ; 237C  7401
        inc ax                          ; 237E  40
L237F:
        mov cx,ax                       ; 237F  8BC8
L2381:
        call L264B                      ; 2381  E8C702
        call L2736                      ; 2384  E8AF03
        jb L2390                        ; 2387  7207
        jne L238D                       ; 2389  7502
        loop L2381                      ; 238B  E2F4
L238D:
        call L27A5                      ; 238D  E81504
L2390:
        pushf                           ; 2390  9C
        call L27FA                      ; 2391  E86604
        call L20C1                      ; 2394  E82AFD
        popf                            ; 2397  9D
L2398:
        pushf                           ; 2398  9C
        call L5CDE                      ; 2399  E84239
        popf                            ; 239C  9D
        ret                             ; 239D  C3
L239E:
        mov ax,ds:[9F70h]               ; 239E  A1709F
        mov ds:[8C20h],ax               ; 23A1  A3208C
        call L2477                      ; 23A4  E8D000
        jb L23CB                        ; 23A7  7222
        call L259A                      ; 23A9  E8EE01
        jb L23C3                        ; 23AC  7215
        jne L23C3                       ; 23AE  7513
        mov cx,word ptr ds:[8C24h]      ; 23B0  8B0E248C
L23B4:
        call L2612                      ; 23B4  E85B02
        call L2736                      ; 23B7  E87C03
        jb L23C3                        ; 23BA  7207
        jne L23C0                       ; 23BC  7502
        loop L23B4                      ; 23BE  E2F4
L23C0:
        call L27A5                      ; 23C0  E8E203
L23C3:
        pushf                           ; 23C3  9C
        call L27FA                      ; 23C4  E83304
        call L20C1                      ; 23C7  E8F7FC
        popf                            ; 23CA  9D
L23CB:
        pushf                           ; 23CB  9C
        call L5CDE                      ; 23CC  E80F39
        popf                            ; 23CF  9D
        ret                             ; 23D0  C3
L23D1:
        push word ptr ds:[0E125h]       ; 23D1  FF3625E1
        push word ptr ds:[0E11Ch]       ; 23D5  FF361CE1
        mov al,ds:[0E127h]              ; 23D9  A027E1
        push ax                         ; 23DC  50
        cmp word ptr ds:[0E116h],0h     ; 23DD  833E16E100
        jne L23F8                       ; 23E2  7514
        cmp byte ptr ds:[0E115h],0h     ; 23E4  803E15E100
        jne L23F8                       ; 23E9  750D
        inc si                          ; 23EB  46
        mov word ptr ds:[9CA4h],si      ; 23EC  8936A49C
        mov byte ptr ds:[9CA1h],0BEh    ; 23F0  C606A19CBE
        stc                             ; 23F5  F9
        jmp short L2465                 ; 23F6  EB6D
L23F8:
        mov word ptr ds:[8C24h],64h     ; 23F8  C706248C6400
        mov word ptr ds:[8C26h],4h      ; 23FE  C706268C0400
        call L854C                      ; 2404  E84561
        add si,2h                       ; 2407  83C602
        sub cx,2h                       ; 240A  83E902
        call L102A                      ; 240D  E81AEC
        jb L2438                        ; 2410  7226
        mov word ptr ds:[9CA4h],si      ; 2412  8936A49C
        call L1D22                      ; 2416  E809F9
        jb L2465                        ; 2419  724A
        push cx                         ; 241B  51
        mov cx,ax                       ; 241C  8BC8
        jcxz L2427                      ; 241E  E307
L2420:
        call L8B37                      ; 2420  E81467
        jb L242A                        ; 2423  7205
        loop L2420                      ; 2425  E2F9
L2427:
        pop cx                          ; 2427  59
        jmp short L2433                 ; 2428  EB09
L242A:
        pop cx                          ; 242A  59
        mov byte ptr ds:[9CA1h],95h     ; 242B  C606A19C95
        stc                             ; 2430  F9
        jmp short L2465                 ; 2431  EB32
L2433:
        call L24A3                      ; 2433  E86D00
        jb L2465                        ; 2436  722D
L2438:
        call L256E                      ; 2438  E83301
        call L259A                      ; 243B  E85C01
        jb L245A                        ; 243E  721A
        jne L245A                       ; 2440  7518
        mov cx,word ptr ds:[8C24h]      ; 2442  8B0E248C
L2446:
        call L269A                      ; 2446  E85102
        jb L245A                        ; 2449  720F
        jne L2457                       ; 244B  750A
        call L8B37                      ; 244D  E8E766
        jb L2457                        ; 2450  7205
        call L845A                      ; 2452  E80560
        loop L2446                      ; 2455  E2EF
L2457:
        call L27A5                      ; 2457  E84B03
L245A:
        pushf                           ; 245A  9C
        call L27FA                      ; 245B  E89C03
        call L1113                      ; 245E  E8B2EC
        call L20C1                      ; 2461  E85DFC
        popf                            ; 2464  9D
L2465:
        pushf                           ; 2465  9C
        call L5CDE                      ; 2466  E87538
        popf                            ; 2469  9D
        pop ax                          ; 246A  58
        mov ds:[0E127h],al              ; 246B  A227E1
        pop word ptr ds:[0E11Ch]        ; 246E  8F061CE1
        pop word ptr ds:[0E125h]        ; 2472  8F0625E1
        ret                             ; 2476  C3
L2477:
        add si,2h                       ; 2477  83C602
        sub cx,2h                       ; 247A  83E902
        call L102A                      ; 247D  E8AAEB
        jb L2498                        ; 2480  7216
        call L1C95                      ; 2482  E810F8
        jb L249D                        ; 2485  7216
        cmp di,0h                       ; 2487  83FF00
        je L2490                        ; 248A  7404
        mov word ptr ds:[8C20h],dx      ; 248C  8916208C
L2490:
        mov ds:[8C22h],ax               ; 2490  A3228C
        call L24A3                      ; 2493  E80D00
        jmp short L24A2                 ; 2496  EB0A
L2498:
        mov byte ptr ds:[9CA1h],0C0h    ; 2498  C606A19CC0
L249D:
        mov word ptr ds:[9CA4h],si      ; 249D  8936A49C
        stc                             ; 24A1  F9
L24A2:
        ret                             ; 24A2  C3
L24A3:
        call L102A                      ; 24A3  E884EB
        jb L24EB                        ; 24A6  7243
        cmp byte ptr [si-63B4h],2Ch     ; 24A8  80BC4C9C2C
        jne L24EB                       ; 24AD  753C
        call L100A                      ; 24AF  E858EB
        mov word ptr ds:[9CA4h],si      ; 24B2  8936A49C
        call L1D22                      ; 24B6  E869F8
        jb L24F5                        ; 24B9  723A
        cmp ax,0h                       ; 24BB  3D0000
        jne L24C4                       ; 24BE  7504
        mov al,0C4h                     ; 24C0  B0C4
        jmp short L24F1                 ; 24C2  EB2D
L24C4:
        mov ds:[8C24h],ax               ; 24C4  A3248C
        call L255F                      ; 24C7  E89500
        mov word ptr ds:[8C26h],4h      ; 24CA  C706268C0400
        mov word ptr ds:[9CA4h],si      ; 24D0  8936A49C
        call L102A                      ; 24D4  E853EB
        jb L24E8                        ; 24D7  720F
        cmp byte ptr [si-63B4h],2Ch     ; 24D9  80BC4C9C2C
        jne L24EB                       ; 24DE  750B
        call L100A                      ; 24E0  E827EB
        call L24F6                      ; 24E3  E81000
        jb L24ED                        ; 24E6  7205
L24E8:
        clc                             ; 24E8  F8
        jmp short L24F5                 ; 24E9  EB0A
L24EB:
        mov al,0EEh                     ; 24EB  B0EE
L24ED:
        mov word ptr ds:[9CA4h],si      ; 24ED  8936A49C
L24F1:
        mov ds:[9CA1h],al               ; 24F1  A2A19C
        stc                             ; 24F4  F9
L24F5:
        ret                             ; 24F5  C3
L24F6:
        push di                         ; 24F6  57
        push es                         ; 24F7  06
        call L102A                      ; 24F8  E82FEB
        jae L2501                       ; 24FB  7304
        mov al,0DBh                     ; 24FD  B0DB
        jmp short L255C                 ; 24FF  EB5B
L2501:
        push ds                         ; 2501  1E
        pop es                          ; 2502  07
        lea di,ds:[8C28h]               ; 2503  8D3E288C
L2507:
        mov al,byte ptr [si-63B4h]      ; 2507  8A844C9C
        cmp al,20h                      ; 250B  3C20
        je L2513                        ; 250D  7404
        stosb                           ; 250F  AA
        inc si                          ; 2510  46
        loop L2507                      ; 2511  E2F4
L2513:
        mov al,0h                       ; 2513  B000
        stosb                           ; 2515  AA
        stosb                           ; 2516  AA
        call L102A                      ; 2517  E810EB
        jae L2559                       ; 251A  733D
        mov ax,3C01h                    ; 251C  B8013C
        mov cx,20h                      ; 251F  B92000
        lea dx,ds:[8C28h]               ; 2522  8D16288C
        int 21h                         ; 2526  CD21
        pushf                           ; 2528  9C
        cmp byte ptr ds:[9C4Bh],0h      ; 2529  803E4B9C00
        je L253B                        ; 252E  740B
        popf                            ; 2530  9D
        mov al,ds:[9C4Bh]               ; 2531  A04B9C
        mov byte ptr ds:[9C4Bh],0h      ; 2534  C6064B9C00
        jmp short L255B                 ; 2539  EB20
L253B:
        popf                            ; 253B  9D
        jb L2543                        ; 253C  7205
        mov ds:[8C26h],ax               ; 253E  A3268C
        jmp short L255C                 ; 2541  EB19
L2543:
        cmp al,3h                       ; 2543  3C03
        jb L2555                        ; 2545  720E
        cmp al,6h                       ; 2547  3C06
        jb L2551                        ; 2549  7206
        cmp al,0Fh                      ; 254B  3C0F
        jne L2555                       ; 254D  7506
        dec al                          ; 254F  FEC8
L2551:
        add al,0C8h                     ; 2551  04C8
        jmp short L255B                 ; 2553  EB06
L2555:
        mov al,0DCh                     ; 2555  B0DC
        jmp short L255B                 ; 2557  EB02
L2559:
        mov al,86h                      ; 2559  B086
L255B:
        stc                             ; 255B  F9
L255C:
        pop es                          ; 255C  07
        pop di                          ; 255D  5F
        ret                             ; 255E  C3
L255F:
        call L5CCB                      ; 255F  E86937
        call L20C1                      ; 2562  E85CFB
        mov byte ptr ds:[9CA1h],0E7h    ; 2565  C606A19CE7
        call L10C6                      ; 256A  E859EB
        ret                             ; 256D  C3
L256E:
        push es                         ; 256E  06
        call L5CCB                      ; 256F  E85937
        call L1305                      ; 2572  E890ED
        call L851D                      ; 2575  E8A55F
        mov es,word ptr ds:[8C65h]      ; 2578  8E06658C
        mov di,0F00h                    ; 257C  BF000F
        mov ax,720h                     ; 257F  B82007
        mov cx,50h                      ; 2582  B95000
        cld                             ; 2585  FC
        rep stosw                       ; 2586  F3AB
        mov di,0F0Ah                    ; 2588  BF0A0F
        mov ah,8Ch                      ; 258B  B48C
        lea si,ds:[0B5FCh]              ; 258D  8D36FCB5
        inc si                          ; 2591  46
        call L110A                      ; 2592  E875EB
        call L845A                      ; 2595  E8C25E
        pop es                          ; 2598  07
        ret                             ; 2599  C3
L259A:
        push cx                         ; 259A  51
        push di                         ; 259B  57
        push si                         ; 259C  56
        push es                         ; 259D  06
        call L2722                      ; 259E  E88101
        mov di,80h                      ; 25A1  BF8000
        lea si,ds:[0A892h]              ; 25A4  8D3692A8
        mov cx,28h                      ; 25A8  B92800
L25AB:
        lodsb                           ; 25AB  AC
        cmp al,0h                       ; 25AC  3C00
        je L25B3                        ; 25AE  7403
        stosb                           ; 25B0  AA
        loop L25AB                      ; 25B1  E2F8
L25B3:
        add di,4h                       ; 25B3  83C704
        mov ah,2Ah                      ; 25B6  B42A
        int 21h                         ; 25B8  CD21
        mov ah,0h                       ; 25BA  B400
        mov al,dh                       ; 25BC  8AC6
        call L25FB                      ; 25BE  E83A00
        mov al,2Dh                      ; 25C1  B02D
        stosb                           ; 25C3  AA
        mov al,dl                       ; 25C4  8AC2
        call L25FB                      ; 25C6  E83200
        mov al,2Dh                      ; 25C9  B02D
        stosb                           ; 25CB  AA
        mov ax,cx                       ; 25CC  8BC1
        call L25FB                      ; 25CE  E82A00
        add di,4h                       ; 25D1  83C704
        mov ah,2Ch                      ; 25D4  B42C
        int 21h                         ; 25D6  CD21
        mov ah,0h                       ; 25D8  B400
        mov al,ch                       ; 25DA  8AC5
        call L25FB                      ; 25DC  E81C00
        mov al,3Ah                      ; 25DF  B03A
        stosb                           ; 25E1  AA
        cmp cl,0Ah                      ; 25E2  80F90A
        jae L25EA                       ; 25E5  7303
        mov al,30h                      ; 25E7  B030
        stosb                           ; 25E9  AA
L25EA:
        mov al,cl                       ; 25EA  8AC1
        call L25FB                      ; 25EC  E80C00
        mov ax,0A0Dh                    ; 25EF  B80D0A
        stosw                           ; 25F2  AB
        call L2736                      ; 25F3  E84001
        pop es                          ; 25F6  07
        pop si                          ; 25F7  5E
        pop di                          ; 25F8  5F
        pop cx                          ; 25F9  59
        ret                             ; 25FA  C3
L25FB:
        push cx                         ; 25FB  51
        push si                         ; 25FC  56
        lea si,ds:[8C51h]               ; 25FD  8D36518C
        call L11DB                      ; 2601  E8D7EB
        mov cx,5h                       ; 2604  B90500
L2607:
        lodsb                           ; 2607  AC
        cmp al,20h                      ; 2608  3C20
        je L260D                        ; 260A  7401
        stosb                           ; 260C  AA
L260D:
        loop L2607                      ; 260D  E2F8
        pop si                          ; 260F  5E
        pop cx                          ; 2610  59
        ret                             ; 2611  C3
L2612:
        push cx                         ; 2612  51
        push di                         ; 2613  57
        push si                         ; 2614  56
        push es                         ; 2615  06
        call L26F4                      ; 2616  E8DB00
        mov bx,word ptr ds:[8C22h]      ; 2619  8B1E228C
        mov es,word ptr ds:[8C20h]      ; 261D  8E06208C
        call L658C                      ; 2621  E8683F
        add word ptr ds:[8C22h],cx      ; 2624  010E228C
        mov es,word ptr ds:[9EAAh]      ; 2628  8E06AA9E
        push ds                         ; 262C  1E
        mov ds,word ptr ds:[8C20h]      ; 262D  8E1E208C
L2631:
        mov al,byte ptr [bx]            ; 2631  8A07
        call L2718                      ; 2633  E8E200
        inc bx                          ; 2636  43
        loop L2631                      ; 2637  E2F8
        pop ds                          ; 2639  1F
        mov di,9Ah                      ; 263A  BF9A00
        lea si,ds:[9EB8h]               ; 263D  8D36B89E
        mov cx,18h                      ; 2641  B91800
        rep movsb                       ; 2644  F3A4
        pop es                          ; 2646  07
        pop si                          ; 2647  5E
        pop di                          ; 2648  5F
        pop cx                          ; 2649  59
        ret                             ; 264A  C3
L264B:
        push bx                         ; 264B  53
        push cx                         ; 264C  51
        push di                         ; 264D  57
        push si                         ; 264E  56
        push es                         ; 264F  06
        call L26F4                      ; 2650  E8A100
        inc di                          ; 2653  47
        mov bx,0BEh                     ; 2654  BBBE00
        mov cx,word ptr ds:[8C24h]      ; 2657  8B0E248C
        jcxz L2694                      ; 265B  E337
        cmp cx,10h                      ; 265D  83F910
        jbe L2665                       ; 2660  7603
        mov cx,10h                      ; 2662  B91000
L2665:
        sub word ptr ds:[8C24h],cx      ; 2665  290E248C
        mov es,word ptr ds:[9EAAh]      ; 2669  8E06AA9E
        mov si,word ptr ds:[8C22h]      ; 266D  8B36228C
        push ds                         ; 2671  1E
        mov ds,word ptr ds:[8C20h]      ; 2672  8E1E208C
L2676:
        lodsb                           ; 2676  AC
        cmp al,20h                      ; 2677  3C20
        jb L2684                        ; 2679  7209
        test al,80h                     ; 267B  A880
        jne L2684                       ; 267D  7505
        mov byte ptr es:[bx],al         ; 267F  268807
        jmp short L2688                 ; 2682  EB04
L2684:
        mov byte ptr es:[bx],2Eh        ; 2684  26C6072E
L2688:
        call L2718                      ; 2688  E88D00
        inc di                          ; 268B  47
        inc bx                          ; 268C  43
        loop L2676                      ; 268D  E2E7
        pop ds                          ; 268F  1F
        mov word ptr ds:[8C22h],si      ; 2690  8936228C
L2694:
        pop es                          ; 2694  07
        pop si                          ; 2695  5E
        pop di                          ; 2696  5F
        pop cx                          ; 2697  59
        pop bx                          ; 2698  5B
        ret                             ; 2699  C3
L269A:
        push cx                         ; 269A  51
        push di                         ; 269B  57
        push si                         ; 269C  56
        push es                         ; 269D  06
        mov si,140h                     ; 269E  BE4001
        mov cx,4h                       ; 26A1  B90400
L26A4:
        push cx                         ; 26A4  51
        push si                         ; 26A5  56
        call L26D9                      ; 26A6  E83000
        call L2736                      ; 26A9  E88A00
        pop si                          ; 26AC  5E
        pop cx                          ; 26AD  59
        jb L26D4                        ; 26AE  7224
        jne L26D4                       ; 26B0  7522
        add si,0A0h                     ; 26B2  81C6A000
        cmp byte ptr es:[80h],2Ah       ; 26B6  26803E80002A
        je L26A4                        ; 26BC  74E6
        loop L26A4                      ; 26BE  E2E4
        call L26D9                      ; 26C0  E81600
        cmp byte ptr es:[80h],2Ah       ; 26C3  26803E80002A
        jne L26D2                       ; 26C9  7507
        call L2736                      ; 26CB  E86800
        jb L26D4                        ; 26CE  7204
        jne L26D4                       ; 26D0  7502
L26D2:
        xor ax,ax                       ; 26D2  33C0
L26D4:
        pop es                          ; 26D4  07
        pop si                          ; 26D5  5E
        pop di                          ; 26D6  5F
        pop cx                          ; 26D7  59
        ret                             ; 26D8  C3
L26D9:
        push ds                         ; 26D9  1E
        call L2722                      ; 26DA  E84500
        mov di,80h                      ; 26DD  BF8000
        call L1305                      ; 26E0  E822EC
        mov ds,word ptr ds:[8C65h]      ; 26E3  8E1E658C
        mov cx,50h                      ; 26E7  B95000
        cld                             ; 26EA  FC
L26EB:
        lodsw                           ; 26EB  AD
        stosb                           ; 26EC  AA
        loop L26EB                      ; 26ED  E2FC
        pop ds                          ; 26EF  1F
        call L1322                      ; 26F0  E82FEC
        ret                             ; 26F3  C3
L26F4:
        call L2722                      ; 26F4  E82B00
        mov di,80h                      ; 26F7  BF8000
        mov ax,ds:[8C20h]               ; 26FA  A1208C
        call L270D                      ; 26FD  E80D00
        mov al,3Ah                      ; 2700  B03A
        stosb                           ; 2702  AA
        mov ax,ds:[8C22h]               ; 2703  A1228C
        call L270D                      ; 2706  E80400
        add di,2h                       ; 2709  83C702
        ret                             ; 270C  C3
L270D:
        push ax                         ; 270D  50
        db      86h,0C4h                                ; 270E  xchg   ah,al
        call L2718                      ; 2710  E80500
        pop ax                          ; 2713  58
        call L2718                      ; 2714  E80100
        ret                             ; 2717  C3
L2718:
        call L11BB                      ; 2718  E8A0EA
        db      86h,0C4h                                ; 271B  xchg   ah,al
        stosb                           ; 271D  AA
        db      86h,0E0h                                ; 271E  xchg   al,ah
        stosb                           ; 2720  AA
        ret                             ; 2721  C3
L2722:
        push cx                         ; 2722  51
        push di                         ; 2723  57
        mov es,word ptr ds:[9EAAh]      ; 2724  8E06AA9E
        mov di,80h                      ; 2728  BF8000
        mov cx,52h                      ; 272B  B95200
        mov al,20h                      ; 272E  B020
        cld                             ; 2730  FC
        rep stosb                       ; 2731  F3AA
        pop di                          ; 2733  5F
        pop cx                          ; 2734  59
        ret                             ; 2735  C3
L2736:
        push bx                         ; 2736  53
        push cx                         ; 2737  51
        push dx                         ; 2738  52
        push di                         ; 2739  57
        push es                         ; 273A  06
        push ds                         ; 273B  1E
L273C:
        mov ah,1h                       ; 273C  B401
        int 16h                         ; 273E  CD16
        je L274E                        ; 2740  740C
        mov ah,0h                       ; 2742  B400
        int 16h                         ; 2744  CD16
        cmp al,1Bh                      ; 2746  3C1B
        jne L273C                       ; 2748  75F2
        or al,al                        ; 274A  0AC0
        jmp short L279E                 ; 274C  EB50
L274E:
        mov es,word ptr ds:[9EAAh]      ; 274E  8E06AA9E
        mov al,20h                      ; 2752  B020
        mov di,0D0h                     ; 2754  BFD000
        std                             ; 2757  FD
        mov cx,50h                      ; 2758  B95000
        repe scasb                      ; 275B  F3AE
        cld                             ; 275D  FC
        add cx,4h                       ; 275E  83C104
        mov word ptr es:[di+2h],0A0Dh   ; 2761  26C745020D0A
        mov bx,word ptr ds:[8C26h]      ; 2767  8B1E268C
        cmp bl,4h                       ; 276B  80FB04
        jne L2775                       ; 276E  7505
        call L27B7                      ; 2770  E84400
        jmp short L279E                 ; 2773  EB29
L2775:
        mov ds,word ptr ds:[9EAAh]      ; 2775  8E1EAA9E
        mov dx,80h                      ; 2779  BA8000
        mov ax,4000h                    ; 277C  B80040
        int 21h                         ; 277F  CD21
        pop ds                          ; 2781  1F
        push ds                         ; 2782  1E
        cmp byte ptr ds:[9C4Bh],0h      ; 2783  803E4B9C00
        je L2794                        ; 2788  740A
        mov al,ds:[9C4Bh]               ; 278A  A04B9C
        mov byte ptr ds:[9C4Bh],0h      ; 278D  C6064B9C00
        jmp short L279A                 ; 2792  EB06
L2794:
        cmp al,cl                       ; 2794  3AC1
        je L279E                        ; 2796  7406
        mov al,0E1h                     ; 2798  B0E1
L279A:
        mov ds:[9CA1h],al               ; 279A  A2A19C
        stc                             ; 279D  F9
L279E:
        pop ds                          ; 279E  1F
        pop es                          ; 279F  07
        pop di                          ; 27A0  5F
        pop dx                          ; 27A1  5A
        pop cx                          ; 27A2  59
        pop bx                          ; 27A3  5B
        ret                             ; 27A4  C3
L27A5:
        call L2722                      ; 27A5  E87AFF
        mov es,word ptr ds:[9EAAh]      ; 27A8  8E06AA9E
        mov word ptr es:[50h],0D0Ah     ; 27AC  26C70650000A0D
        call L2736                      ; 27B3  E880FF
        ret                             ; 27B6  C3
L27B7:
        mov si,80h                      ; 27B7  BE8000
L27BA:
        call L27CF                      ; 27BA  E81200
        jb L27CE                        ; 27BD  720F
        mov al,byte ptr es:[si]         ; 27BF  268A04
        mov ah,0h                       ; 27C2  B400
        mov dx,0h                       ; 27C4  BA0000
        int 17h                         ; 27C7  CD17
        inc si                          ; 27C9  46
        loop L27BA                      ; 27CA  E2EE
        xor ax,ax                       ; 27CC  33C0
L27CE:
        ret                             ; 27CE  C3
L27CF:
        push ax                         ; 27CF  50
        push dx                         ; 27D0  52
        push cx                         ; 27D1  51
        mov cx,3000h                    ; 27D2  B90030
        cmp byte ptr ds:[8C59h],0FCh    ; 27D5  803E598CFC
        jne L27DF                       ; 27DA  7503
        mov cx,9000h                    ; 27DC  B90090
L27DF:
        mov ah,2h                       ; 27DF  B402
        mov dx,0h                       ; 27E1  BA0000
        int 17h                         ; 27E4  CD17
        and ah,98h                      ; 27E6  80E498
        cmp ah,90h                      ; 27E9  80FC90
        je L27F6                        ; 27EC  7408
        loop L27DF                      ; 27EE  E2EF
        mov byte ptr ds:[9CA1h],0D9h    ; 27F0  C606A19CD9
        stc                             ; 27F5  F9
L27F6:
        pop cx                          ; 27F6  59
        pop dx                          ; 27F7  5A
        pop ax                          ; 27F8  58
        ret                             ; 27F9  C3
L27FA:
        mov bx,word ptr ds:[8C26h]      ; 27FA  8B1E268C
        cmp bl,4h                       ; 27FE  80FB04
        je L2808                        ; 2801  7405
        mov ax,3E00h                    ; 2803  B8003E
        int 21h                         ; 2806  CD21
L2808:
        ret                             ; 2808  C3
L2809:
        call L102A                      ; 2809  E81EE8
        jb L284D                        ; 280C  723F
        cmp byte ptr [si-63B4h],4Fh     ; 280E  80BC4C9C4F
        jne L284D                       ; 2813  7538
        call L100A                      ; 2815  E8F2E7
        jb L284D                        ; 2818  7233
        cmp byte ptr [si-63B4h],4Eh     ; 281A  80BC4C9C4E
        jne L2825                       ; 281F  7504
        mov al,1h                       ; 2821  B001
        jmp short L2841                 ; 2823  EB1C
L2825:
        cmp byte ptr [si-63B4h],46h     ; 2825  80BC4C9C46
        jne L284D                       ; 282A  7521
        call L100A                      ; 282C  E8DBE7
        jb L283F                        ; 282F  720E
        cmp byte ptr [si-63B4h],46h     ; 2831  80BC4C9C46
        je L283F                        ; 2836  7407
        cmp byte ptr [si-63B4h],20h     ; 2838  80BC4C9C20
        jne L284D                       ; 283D  750E
L283F:
        mov al,0h                       ; 283F  B000
L2841:
        inc si                          ; 2841  46
        dec cx                          ; 2842  49
        jcxz L284A                      ; 2843  E305
        call L102A                      ; 2845  E8E2E7
        jae L2851                       ; 2848  7307
L284A:
        clc                             ; 284A  F8
        jmp short L285B                 ; 284B  EB0E
L284D:
        mov al,0B8h                     ; 284D  B0B8
        jmp short L2853                 ; 284F  EB02
L2851:
        mov al,86h                      ; 2851  B086
L2853:
        mov ds:[9CA1h],al               ; 2853  A2A19C
        mov word ptr ds:[9CA4h],si      ; 2856  8936A49C
        stc                             ; 285A  F9
L285B:
        ret                             ; 285B  C3
L285C:
        push cx                         ; 285C  51
        push si                         ; 285D  56
        inc si                          ; 285E  46
        dec cx                          ; 285F  49
        call L102A                      ; 2860  E8C7E7
        mov word ptr ds:[9CA4h],si      ; 2863  8936A49C
        pop si                          ; 2867  5E
        pop cx                          ; 2868  59
        jb L2870                        ; 2869  7205
        call L14E8                      ; 286B  E87AEC
        jb L288A                        ; 286E  721A
L2870:
        push es                         ; 2870  06
        push di                         ; 2871  57
        mov es,word ptr ds:[9F70h]      ; 2872  8E06709F
        mov di,word ptr ds:[9ED5h]      ; 2876  8B3ED59E
        call L2A14                      ; 287A  E89701
        pop di                          ; 287D  5F
        pop es                          ; 287E  07
        jb L288A                        ; 287F  7209
        call L288B                      ; 2881  E80700
        call L28E0                      ; 2884  E85900
        call L2992                      ; 2887  E80801
L288A:
        ret                             ; 288A  C3
L288B:
        call L08B5                      ; 288B  E827E0
        push ds                         ; 288E  1E
        pop es                          ; 288F  07
        lea di,ds:[0CC4Ah]              ; 2890  8D3E4ACC
        add di,32Ch                     ; 2894  81C72C03
        lea si,ds:[0A814h]              ; 2898  8D3614A8
        mov ah,0Fh                      ; 289C  B40F
        call L110A                      ; 289E  E869E8
        mov al,0Ah                      ; 28A1  B00A
        call L29A0                      ; 28A3  E8FA00
        mov es,word ptr ds:[8C65h]      ; 28A6  8E06658C
        mov byte ptr ds:[8C5Ch],14h     ; 28AA  C6065C8C14
        mov byte ptr ds:[8C5Dh],8h      ; 28AF  C6065D8C08
        mov di,528h                     ; 28B4  BF2805
        call L5CB2                      ; 28B7  E8F833
        call L1113                      ; 28BA  E856E8
        mov word ptr ds:[8BFBh],6Eh     ; 28BD  C706FB8B6E00
        mov word ptr ds:[8BFDh],7h      ; 28C3  C706FD8B0700
        mov byte ptr ds:[8C1Fh],0h      ; 28C9  C6061F8C00
        test byte ptr ds:[8BFAh],2h     ; 28CE  F606FA8B02
        je L28DF                        ; 28D3  740A
        add word ptr ds:[8BFBh],14h     ; 28D5  8306FB8B14
        add word ptr ds:[8BFDh],4h      ; 28DA  8306FD8B04
L28DF:
        ret                             ; 28DF  C3
L28E0:
        push bx                         ; 28E0  53
        push cx                         ; 28E1  51
        push dx                         ; 28E2  52
        push di                         ; 28E3  57
        push si                         ; 28E4  56
        push es                         ; 28E5  06
L28E6:
        mov ah,1h                       ; 28E6  B401
        int 16h                         ; 28E8  CD16
        je L28E6                        ; 28EA  74FA
        cmp al,20h                      ; 28EC  3C20
        jb L2901                        ; 28EE  7211
        mov ah,0h                       ; 28F0  B400
        int 16h                         ; 28F2  CD16
        call L0FAA                      ; 28F4  E8B3E6
        call L552D                      ; 28F7  E8332C
        jae L28E6                       ; 28FA  73EA
        call L29B2                      ; 28FC  E8B300
        jmp short L28E6                 ; 28FF  EBE5
L2901:
        lea dx,ds:[2AABh]               ; 2901  8D16AB2A
        call L0FB5                      ; 2905  E8ADE6
        jb L291B                        ; 2908  7211
        mov ah,0h                       ; 290A  B400
        int 16h                         ; 290C  CD16
        call dx                         ; 290E  FFD2
        jae L28E6                       ; 2910  73D4
        cmp al,0Dh                      ; 2912  3C0D
        je L292D                        ; 2914  7417
        call L29B2                      ; 2916  E89900
        jmp short L28E6                 ; 2919  EBCB
L291B:
        lea dx,ds:[0E99h]               ; 291B  8D16990E
        call L0FB5                      ; 291F  E893E6
        jae L292D                       ; 2922  7309
        mov ah,0h                       ; 2924  B400
        int 16h                         ; 2926  CD16
        call L126F                      ; 2928  E844E9
        jmp short L28E6                 ; 292B  EBB9
L292D:
        call L55F4                      ; 292D  E8C42C
        pop es                          ; 2930  07
        pop si                          ; 2931  5E
        pop di                          ; 2932  5F
        pop dx                          ; 2933  5A
        pop cx                          ; 2934  59
        pop bx                          ; 2935  5B
        ret                             ; 2936  C3
L2937:
        mov si,500h                     ; 2937  BE0005
        call L1252                      ; 293A  E815E9
        mov word ptr ds:[9ED5h],bx      ; 293D  891ED59E
        call L29BF                      ; 2941  E87B00
        mov si,0h                       ; 2944  BE0000
        mov cx,18h                      ; 2947  B91800
        call L102A                      ; 294A  E8DDE6
        jb L2965                        ; 294D  7216
        call L2AED                      ; 294F  E89B01
        jb L2970                        ; 2952  721C
        mov word ptr ds:[9CA4h],0h      ; 2954  C706A49C0000
        call L29E1                      ; 295A  E88400
        jb L2970                        ; 295D  7211
        call L44BF                      ; 295F  E85D1B
        call L4308                      ; 2962  E8A319
L2965:
        call L0C39                      ; 2965  E8D1E2
        call L55F4                      ; 2968  E8892C
        call L7A8E                      ; 296B  E82051
        jmp short L298C                 ; 296E  EB1C
L2970:
        mov ax,ds:[9CA4h]               ; 2970  A1A49C
        add ax,14h                      ; 2973  051400
        mov ds:[8C5Ch],al               ; 2976  A25C8C
        shl ax,1                        ; 2979  D1E0
        add ax,500h                     ; 297B  050005
        mov di,ax                       ; 297E  8BF8
        call L5CB2                      ; 2980  E82F33
        call L20C1                      ; 2983  E83BF7
        call L106B                      ; 2986  E8E2E6
        call L2A32                      ; 2989  E8A600
L298C:
        clc                             ; 298C  F8
        ret                             ; 298D  C3
L298E:
        mov al,0Dh                      ; 298E  B00D
        stc                             ; 2990  F9
        ret                             ; 2991  C3
L2992:
        mov al,70h                      ; 2992  B070
        call L29A0                      ; 2994  E80900
        mov es,word ptr ds:[8C65h]      ; 2997  8E06658C
        call L1113                      ; 299B  E875E7
        clc                             ; 299E  F8
        ret                             ; 299F  C3
L29A0:
        push ds                         ; 29A0  1E
        pop es                          ; 29A1  07
        lea di,ds:[0CC4Ah]              ; 29A2  8D3E4ACC
        add di,528h                     ; 29A6  81C72805
        mov cx,18h                      ; 29AA  B91800
L29AD:
        inc di                          ; 29AD  47
        stosb                           ; 29AE  AA
        loop L29AD                      ; 29AF  E2FC
        ret                             ; 29B1  C3
L29B2:
        mov ds:[9CA1h],al               ; 29B2  A2A19C
        call L20C1                      ; 29B5  E809F7
        call L106B                      ; 29B8  E8B0E6
        call L2A32                      ; 29BB  E87400
        ret                             ; 29BE  C3
L29BF:
        push di                         ; 29BF  57
        push si                         ; 29C0  56
        push es                         ; 29C1  06
        push ds                         ; 29C2  1E
        push ds                         ; 29C3  1E
        pop es                          ; 29C4  07
        lea di,ds:[9C4Ch]               ; 29C5  8D3E4C9C
        mov cx,18h                      ; 29C9  B91800
        mov si,528h                     ; 29CC  BE2805
        cld                             ; 29CF  FC
        call L12C5                      ; 29D0  E8F2E8
        mov ds,word ptr ds:[8C65h]      ; 29D3  8E1E658C
L29D7:
        lodsw                           ; 29D7  AD
        stosb                           ; 29D8  AA
        loop L29D7                      ; 29D9  E2FC
        sti                             ; 29DB  FB
        pop ds                          ; 29DC  1F
        pop es                          ; 29DD  07
        pop si                          ; 29DE  5E
        pop di                          ; 29DF  5F
        ret                             ; 29E0  C3
L29E1:
        push cx                         ; 29E1  51
        push di                         ; 29E2  57
        push si                         ; 29E3  56
        push es                         ; 29E4  06
        mov es,word ptr ds:[9F70h]      ; 29E5  8E06709F
        mov di,word ptr ds:[9ED5h]      ; 29E9  8B3ED59E
        call L2A14                      ; 29ED  E82400
        jb L2A0F                        ; 29F0  721D
        cld                             ; 29F2  FC
        mov al,ds:[8C1Fh]               ; 29F3  A01F8C
        cmp al,0h                       ; 29F6  3C00
        je L2A00                        ; 29F8  7406
        stosb                           ; 29FA  AA
        mov byte ptr ds:[8C1Fh],0h      ; 29FB  C6061F8C00
L2A00:
        lea si,ds:[8C02h]               ; 2A00  8D36028C
        mov cl,byte ptr ds:[8C01h]      ; 2A04  8A0E018C
        mov ch,0h                       ; 2A08  B500
        jcxz L2A0E                      ; 2A0A  E302
        rep movsb                       ; 2A0C  F3A4
L2A0E:
        clc                             ; 2A0E  F8
L2A0F:
        pop es                          ; 2A0F  07
        pop si                          ; 2A10  5E
        pop di                          ; 2A11  5F
        pop cx                          ; 2A12  59
        ret                             ; 2A13  C3
L2A14:
        push ax                         ; 2A14  50
        mov al,byte ptr es:[di]         ; 2A15  268A05
        neg al                          ; 2A18  F6D8
        mov byte ptr es:[di],al         ; 2A1A  268805
        cmp al,byte ptr es:[di]         ; 2A1D  263A05
        je L2A2A                        ; 2A20  7408
        mov byte ptr ds:[9CA1h],0EFh    ; 2A22  C606A19CEF
        stc                             ; 2A27  F9
        jmp short L2A30                 ; 2A28  EB06
L2A2A:
        neg al                          ; 2A2A  F6D8
        mov byte ptr es:[di],al         ; 2A2C  268805
        clc                             ; 2A2F  F8
L2A30:
        pop ax                          ; 2A30  58
        ret                             ; 2A31  C3
L2A32:
        push cx                         ; 2A32  51
        push di                         ; 2A33  57
        push si                         ; 2A34  56
        push es                         ; 2A35  06
        mov es,word ptr ds:[8C65h]      ; 2A36  8E06658C
        mov di,460h                     ; 2A3A  BF6004
        mov cx,2Ch                      ; 2A3D  B92C00
        lea si,ds:[0CC4Ah]              ; 2A40  8D364ACC
        add si,460h                     ; 2A44  81C66004
        cld                             ; 2A48  FC
        call L12C5                      ; 2A49  E879E8
        rep movsw                       ; 2A4C  F3A5
        sti                             ; 2A4E  FB
        pop es                          ; 2A4F  07
        pop si                          ; 2A50  5E
        pop di                          ; 2A51  5F
        pop cx                          ; 2A52  59
        ret                             ; 2A53  C3
L2A54:
        push ax                         ; 2A54  50
        push dx                         ; 2A55  52
        mov dx,di                       ; 2A56  8BD7
        mov ax,0A20h                    ; 2A58  B8200A
        cld                             ; 2A5B  FC
        call L12C5                      ; 2A5C  E866E8
L2A5F:
        test byte ptr es:[di+3h],8h     ; 2A5F  26F6450308
        je L2A78                        ; 2A64  7412
        scasw                           ; 2A66  AF
        jne L2A5F                       ; 2A67  75F6
L2A69:
        test byte ptr es:[di+1h],8h     ; 2A69  26F6450108
        je L2A78                        ; 2A6E  7408
        scasw                           ; 2A70  AF
        je L2A69                        ; 2A71  74F6
        sub di,2h                       ; 2A73  83EF02
        jmp short L2A90                 ; 2A76  EB18
L2A78:
        test byte ptr es:[di-1h],8h     ; 2A78  26F645FF08
        je L2A84                        ; 2A7D  7405
        sub di,2h                       ; 2A7F  83EF02
        jne L2A78                       ; 2A82  75F4
L2A84:
        mov ax,dx                       ; 2A84  8BC2
        sub ax,di                       ; 2A86  2BC7
        cmp ax,0Eh                      ; 2A88  3D0E00
        jae L2A90                       ; 2A8B  7303
        add di,0Eh                      ; 2A8D  83C70E
L2A90:
        sti                             ; 2A90  FB
        mov ax,di                       ; 2A91  8BC7
        shr ax,1                        ; 2A93  D1E8
        shr dx,1                        ; 2A95  D1EA
        sub ax,dx                       ; 2A97  2BC2
        add byte ptr ds:[8C5Ch],al      ; 2A99  00065C8C
        call L5CB2                      ; 2A9D  E81232
        pop dx                          ; 2AA0  5A
        pop ax                          ; 2AA1  58
        ret                             ; 2AA2  C3
L2AA3:
        mov al,20h                      ; 2AA3  B020
        call L548D                      ; 2AA5  E8E529
        xor ax,ax                       ; 2AA8  33C0
        ret                             ; 2AAA  C3

T2AAB:
        dw      0Dh                ; 2AAB
        dw      L2937                ; 2AAD
        dw      8h                ; 2AAF
        dw      L54A9                ; 2AB1
        dw      9h                ; 2AB3
        dw      L2A54                ; 2AB5
        dw      1Bh                ; 2AB7
        dw      L7A43                ; 2AB9
        dw      L4D00                ; 2ABB
        dw      L5506                ; 2ABD
        dw      L6300                ; 2ABF
        dw      L2AA3                ; 2AC1
        dw      L4B00                ; 2AC3
        dw      L54DF                ; 2AC5
        dw      4700h                ; 2AC7
        dw      L7A8E                ; 2AC9
        dw      4F00h                ; 2ACB
        dw      L7A59                ; 2ACD
        dw      5200h                ; 2ACF
        dw      L55CA                ; 2AD1
        dw      L5300                ; 2AD3
        dw      L563F                ; 2AD5
        dw      L4800                ; 2AD7
        dw      L0CEE                ; 2AD9
        dw      L5000                ; 2ADB
        dw      L0C39                ; 2ADD
        dw      L4900                ; 2ADF
        dw      L0CA3                ; 2AE1
        dw      5100h                ; 2AE3
        dw      L0C5E                ; 2AE5
        dw      L7700                ; 2AE7
        dw      L298E                ; 2AE9
        dw      0h                ; 2AEB
L2AED:
        push ax                         ; 2AED  50
        push bx                         ; 2AEE  53
        push cx                         ; 2AEF  51
        push dx                         ; 2AF0  52
        push di                         ; 2AF1  57
        push si                         ; 2AF2  56
        push es                         ; 2AF3  06
        mov byte ptr ds:[8BFFh],0h      ; 2AF4  C606FF8B00
        mov byte ptr ds:[8C01h],0h      ; 2AF9  C606018C00
        mov si,0h                       ; 2AFE  BE0000
        mov cx,18h                      ; 2B01  B91800
        call L3631                      ; 2B04  E82A0B
        jb L2B7F                        ; 2B07  7276
        lea di,ds:[8C02h]               ; 2B09  8D3E028C
        mov bx,3h                       ; 2B0D  BB0300
        mul bx                          ; 2B10  F7E3
        lea bx,ds:[348Ah]               ; 2B12  8D1E8A34
        add bx,ax                       ; 2B16  03D8
        mov al,byte ptr [bx]            ; 2B18  8A07
        or al,al                        ; 2B1A  0AC0
        jne L2B22                       ; 2B1C  7504
        mov al,0B1h                     ; 2B1E  B0B1
        jmp short L2B7F                 ; 2B20  EB5D
L2B22:
        cmp al,1h                       ; 2B22  3C01
        jne L2B2D                       ; 2B24  7507
        call L36CC                      ; 2B26  E8A30B
        jb L2B7F                        ; 2B29  7254
        jmp short L2B89                 ; 2B2B  EB5C
L2B2D:
        cmp al,2h                       ; 2B2D  3C02
        jne L2B42                       ; 2B2F  7511
        call L36CC                      ; 2B31  E8980B
        jb L2B7F                        ; 2B34  7249
        inc byte ptr ds:[8C01h]         ; 2B36  FE06018C
        mov al,byte ptr [bx+2h]         ; 2B3A  8A4702
        mov ds:[8C03h],al               ; 2B3D  A2038C
        jmp short L2B89                 ; 2B40  EB47
L2B42:
        cmp al,4h                       ; 2B42  3C04
        jne L2B4F                       ; 2B44  7509
        mov dx,word ptr [bx+1h]         ; 2B46  8B5701
        call dx                         ; 2B49  FFD2
        jb L2B7F                        ; 2B4B  7232
        jmp short L2B89                 ; 2B4D  EB3A
L2B4F:
        cmp al,8h                       ; 2B4F  3C08
        jne L2B60                       ; 2B51  750D
        mov ax,word ptr [bx+1h]         ; 2B53  8B4701
        mov bx,ax                       ; 2B56  8BD8
        mov dx,word ptr [bx]            ; 2B58  8B17
        call dx                         ; 2B5A  FFD2
        jb L2B7F                        ; 2B5C  7221
        jmp short L2B89                 ; 2B5E  EB29
L2B60:
        cmp al,0Ah                      ; 2B60  3C0A
        jne L2B7D                       ; 2B62  7519
        mov al,byte ptr [bx+1h]         ; 2B64  8A4701
        mov ds:[8C02h],al               ; 2B67  A2028C
        mov al,byte ptr [bx+2h]         ; 2B6A  8A4702
        lea bx,ds:[3476h]               ; 2B6D  8D1E7634
        xor ah,ah                       ; 2B71  32E4
        add bx,ax                       ; 2B73  03D8
        mov dx,word ptr [bx]            ; 2B75  8B17
        call dx                         ; 2B77  FFD2
        jb L2B7F                        ; 2B79  7204
        jmp short L2B89                 ; 2B7B  EB0C
L2B7D:
        mov al,82h                      ; 2B7D  B082
L2B7F:
        mov ds:[9CA1h],al               ; 2B7F  A2A19C
        mov word ptr ds:[9CA4h],si      ; 2B82  8936A49C
        stc                             ; 2B86  F9
        jmp short L2B8A                 ; 2B87  EB01
L2B89:
        clc                             ; 2B89  F8
L2B8A:
        pop es                          ; 2B8A  07
        pop si                          ; 2B8B  5E
        pop di                          ; 2B8C  5F
        pop dx                          ; 2B8D  5A
        pop cx                          ; 2B8E  59
        pop bx                          ; 2B8F  5B
        pop ax                          ; 2B90  58
        ret                             ; 2B91  C3
        mov al,2h                       ; 2B92  B002
        mov dl,8h                       ; 2B94  B208
        mov dh,31h                      ; 2B96  B631
        call L36E3                      ; 2B98  E8480B
        jb L2BD6                        ; 2B9B  7239
        mov al,ds:[8C0Eh]               ; 2B9D  A00E8C
        and al,0C0h                     ; 2BA0  24C0
        jne L2BD0                       ; 2BA2  752C
        mov al,ds:[8C0Eh]               ; 2BA4  A00E8C
        mov cl,3h                       ; 2BA7  B103
        shr al,cl                       ; 2BA9  D2E8
        and al,7h                       ; 2BAB  2407
        or al,0D8h                      ; 2BAD  0CD8
        mov byte ptr [di],al            ; 2BAF  8805
        inc di                          ; 2BB1  47
        mov al,ds:[8C0Eh]               ; 2BB2  A00E8C
        and al,7h                       ; 2BB5  2407
        shl al,cl                       ; 2BB7  D2E0
        mov byte ptr [di],al            ; 2BB9  8805
        mov byte ptr ds:[8C01h],1h      ; 2BBB  C606018C01
        mov al,ds:[8C10h]               ; 2BC0  A0108C
        mov ah,byte ptr ds:[8C13h]      ; 2BC3  8A26138C
        mov dx,word ptr ds:[8C14h]      ; 2BC7  8B16148C
        call L3A52                      ; 2BCB  E8840E
        jmp short L2BD7                 ; 2BCE  EB07
L2BD0:
        mov si,word ptr ds:[8C19h]      ; 2BD0  8B36198C
        mov al,0B2h                     ; 2BD4  B0B2
L2BD6:
        stc                             ; 2BD6  F9
L2BD7:
        ret                             ; 2BD7  C3
        mov al,1h                       ; 2BD8  B001
        mov dl,8h                       ; 2BDA  B208
        call L36E3                      ; 2BDC  E8040B
        jb L2C13                        ; 2BDF  7232
        cmp byte ptr ds:[8C0Bh],1h      ; 2BE1  803E0B8C01
        je L2BF1                        ; 2BE6  7409
        mov si,word ptr ds:[8C19h]      ; 2BE8  8B36198C
        mov al,0B2h                     ; 2BEC  B0B2
        stc                             ; 2BEE  F9
        jmp short L2C13                 ; 2BEF  EB22
L2BF1:
        cmp byte ptr ds:[8C0Eh],3h      ; 2BF1  803E0E8C03
        je L2C08                        ; 2BF6  7410
        mov byte ptr [di],0CDh          ; 2BF8  C605CD
        mov al,ds:[8C0Eh]               ; 2BFB  A00E8C
        mov byte ptr [di+1h],al         ; 2BFE  884501
        mov byte ptr ds:[8C01h],2h      ; 2C01  C606018C02
        jmp short L2C12                 ; 2C06  EB0A
L2C08:
        mov byte ptr ds:[8C02h],0CCh    ; 2C08  C606028CCC
        mov byte ptr ds:[8C01h],1h      ; 2C0D  C606018C01
L2C12:
        clc                             ; 2C12  F8
L2C13:
        ret                             ; 2C13  C3
        mov byte ptr ds:[8C01h],1h      ; 2C14  C606018C01
        call L102A                      ; 2C19  E80EE4
        jae L2C25                       ; 2C1C  7307
        mov byte ptr ds:[8C02h],0C3h    ; 2C1E  C606028CC3
        jmp short L2C5D                 ; 2C23  EB38
L2C25:
        call L3D76                      ; 2C25  E84E11
        jb L2C3A                        ; 2C28  7210
        mov byte ptr [di],0CBh          ; 2C2A  C605CB
        add si,3h                       ; 2C2D  83C603
        sub cx,3h                       ; 2C30  83E903
        call L102A                      ; 2C33  E8F4E3
        jb L2C5D                        ; 2C36  7225
        jmp short L2C3D                 ; 2C38  EB03
L2C3A:
        mov byte ptr [di],0C2h          ; 2C3A  C605C2
L2C3D:
        push di                         ; 2C3D  57
        call L1F4E                      ; 2C3E  E80DF3
        pop di                          ; 2C41  5F
        jae L2C48                       ; 2C42  7304
        mov al,0B2h                     ; 2C44  B0B2
        jb L2C5E                        ; 2C46  7216
L2C48:
        and byte ptr [di],0FEh          ; 2C48  8025FE
        inc di                          ; 2C4B  47
        mov word ptr [di],ax            ; 2C4C  8905
        add byte ptr ds:[8C01h],2h      ; 2C4E  8006018C02
        call L102A                      ; 2C53  E8D4E3
        jb L2C5D                        ; 2C56  7205
        mov al,86h                      ; 2C58  B086
        stc                             ; 2C5A  F9
        jmp short L2C5E                 ; 2C5B  EB01
L2C5D:
        clc                             ; 2C5D  F8
L2C5E:
        ret                             ; 2C5E  C3
        lea bx,ds:[33E4h]               ; 2C5F  8D1EE433
        call L2C9C                      ; 2C63  E83600
        ret                             ; 2C66  C3
        lea bx,ds:[33EAh]               ; 2C67  8D1EEA33
        call L102A                      ; 2C6B  E8BCE3
        jb L2C98                        ; 2C6E  7228
        push cx                         ; 2C70  51
        push si                         ; 2C71  56
        call L1F4E                      ; 2C72  E8D9F2
        jb L2C91                        ; 2C75  721A
        call L102A                      ; 2C77  E8B0E3
        jae L2C91                       ; 2C7A  7315
        call L3AAF                      ; 2C7C  E8300E
        jb L2C91                        ; 2C7F  7210
        pop si                          ; 2C81  5E
        pop cx                          ; 2C82  59
        mov byte ptr [di],0EBh          ; 2C83  C605EB
        mov byte ptr [di+1h],al         ; 2C86  884501
        mov byte ptr ds:[8C01h],2h      ; 2C89  C606018C02
        clc                             ; 2C8E  F8
        jmp short L2C9B                 ; 2C8F  EB0A
L2C91:
        pop si                          ; 2C91  5E
        pop cx                          ; 2C92  59
        call L2C9C                      ; 2C93  E80600
        jmp short L2C9B                 ; 2C96  EB03
L2C98:
        mov al,0B3h                     ; 2C98  B0B3
        stc                             ; 2C9A  F9
L2C9B:
        ret                             ; 2C9B  C3
L2C9C:
        call L102A                      ; 2C9C  E88BE3
        jae L2CA4                       ; 2C9F  7303
        jmp near ptr L2D3B              ; 2CA1  E99700
L2CA4:
        call L3D76                      ; 2CA4  E8CF10
        jae L2D0B                       ; 2CA7  7362
        mov al,3Ah                      ; 2CA9  B03A
        push cx                         ; 2CAB  51
        push si                         ; 2CAC  56
        call L1E74                      ; 2CAD  E8C4F1
        jb L2CC9                        ; 2CB0  7217
        cmp byte ptr [si-63B6h],53h     ; 2CB2  80BC4A9C53
        je L2CC9                        ; 2CB7  7410
        pop si                          ; 2CB9  5E
        pop cx                          ; 2CBA  59
        call L3B45                      ; 2CBB  E8870E
        jb L2D3D                        ; 2CBE  727D
        call L102A                      ; 2CC0  E867E3
        jb L2D40                        ; 2CC3  727B
        mov al,86h                      ; 2CC5  B086
        jmp short L2D3D                 ; 2CC7  EB74
L2CC9:
        pop si                          ; 2CC9  5E
        pop cx                          ; 2CCA  59
        mov al,1h                       ; 2CCB  B001
        mov dl,3Bh                      ; 2CCD  B23B
        call L36E3                      ; 2CCF  E8110A
        jb L2D3D                        ; 2CD2  7269
        test al,1h                      ; 2CD4  A801
        je L2CEA                        ; 2CD6  7412
        mov ax,word ptr [bx+1h]         ; 2CD8  8B4701
        cmp byte ptr ds:[8C0Bh],2h      ; 2CDB  803E0B8C02
        je L2D22                        ; 2CE0  7440
        mov si,word ptr ds:[8C19h]      ; 2CE2  8B36198C
        mov al,0B2h                     ; 2CE6  B0B2
        jmp short L2D3D                 ; 2CE8  EB53
L2CEA:
        cmp al,8h                       ; 2CEA  3C08
        jne L2D06                       ; 2CEC  7518
        mov al,byte ptr [bx]            ; 2CEE  8A07
        mov byte ptr [di],al            ; 2CF0  8805
        inc di                          ; 2CF2  47
        mov ax,ds:[8C0Eh]               ; 2CF3  A10E8C
        sub ax,word ptr ds:[9ED5h]      ; 2CF6  2B06D59E
        sub ax,3h                       ; 2CFA  2D0300
        mov word ptr [di],ax            ; 2CFD  8905
        mov byte ptr ds:[8C01h],3h      ; 2CFF  C606018C03
        jmp short L2D40                 ; 2D04  EB3A
L2D06:
        mov ax,word ptr [bx+1h]         ; 2D06  8B4701
        jmp short L2D22                 ; 2D09  EB17
L2D0B:
        add si,3h                       ; 2D0B  83C603
        sub cx,3h                       ; 2D0E  83E903
        call L102A                      ; 2D11  E816E3
        jb L2D3B                        ; 2D14  7225
        mov al,1h                       ; 2D16  B001
        mov dl,31h                      ; 2D18  B231
        call L36E3                      ; 2D1A  E8C609
        jb L2D3D                        ; 2D1D  721E
        mov ax,word ptr [bx+4h]         ; 2D1F  8B4704
L2D22:
        mov word ptr [di],ax            ; 2D22  8905
        inc byte ptr ds:[8C01h]         ; 2D24  FE06018C
        inc di                          ; 2D28  47
        mov al,ds:[8C0Ah]               ; 2D29  A00A8C
        mov ah,byte ptr ds:[8C0Dh]      ; 2D2C  8A260D8C
        mov dx,word ptr ds:[8C0Eh]      ; 2D30  8B160E8C
        call L3A52                      ; 2D34  E81B0D
        jb L2D3D                        ; 2D37  7204
        jmp short L2D40                 ; 2D39  EB05
L2D3B:
        mov al,0B3h                     ; 2D3B  B0B3
L2D3D:
        stc                             ; 2D3D  F9
        jmp short L2D41                 ; 2D3E  EB01
L2D40:
        clc                             ; 2D40  F8
L2D41:
        ret                             ; 2D41  C3
        mov al,2h                       ; 2D42  B002
        mov dl,33h                      ; 2D44  B233
        mov dh,dl                       ; 2D46  8AF2
        call L36E3                      ; 2D48  E89809
        jb L2D90                        ; 2D4B  7243
        je L2D58                        ; 2D4D  7409
        stc                             ; 2D4F  F9
        mov si,word ptr ds:[8C1Bh]      ; 2D50  8B361B8C
        mov al,0B2h                     ; 2D54  B0B2
        jne L2D90                       ; 2D56  7538
L2D58:
        cmp byte ptr ds:[8C0Bh],2h      ; 2D58  803E0B8C02
        jne L2D83                       ; 2D5D  7524
        test al,2h                      ; 2D5F  A802
        jne L2D71                       ; 2D61  750E
        test ah,2h                      ; 2D63  F6C402
        je L2D83                        ; 2D66  741B
        test al,1h                      ; 2D68  A801
        je L2D83                        ; 2D6A  7417
        mov al,ds:[8C0Ch]               ; 2D6C  A00C8C
        jmp short L2D79                 ; 2D6F  EB08
L2D71:
        test ah,1h                      ; 2D71  F6C401
        je L2D83                        ; 2D74  740D
        mov al,ds:[8C12h]               ; 2D76  A0128C
L2D79:
        or al,90h                       ; 2D79  0C90
        mov byte ptr [di],al            ; 2D7B  8805
        inc byte ptr ds:[8C01h]         ; 2D7D  FE06018C
        jmp short L2D8F                 ; 2D81  EB0C
L2D83:
        mov byte ptr [di],86h           ; 2D83  C60586
        inc byte ptr ds:[8C01h]         ; 2D86  FE06018C
        call L3AD7                      ; 2D8A  E84A0D
        jb L2D90                        ; 2D8D  7201
L2D8F:
        clc                             ; 2D8F  F8
L2D90:
        ret                             ; 2D90  C3
        mov al,2h                       ; 2D91  B002
        mov dl,37h                      ; 2D93  B237
        mov dh,3Fh                      ; 2D95  B63F
        call L36E3                      ; 2D97  E84909
        jb L2DCD                        ; 2D9A  7231
        call L3D53                      ; 2D9C  E8B40F
        jb L2DC3                        ; 2D9F  7222
        push ax                         ; 2DA1  50
        shl al,1                        ; 2DA2  D0E0
        cmp al,ah                       ; 2DA4  3AC4
        pop ax                          ; 2DA6  58
        je L2DC3                        ; 2DA7  741A
        lea bx,ds:[33F0h]               ; 2DA9  8D1EF033
        call L3B7B                      ; 2DAD  E8CB0D
        jae L2DCC                       ; 2DB0  731A
        call L3BB4                      ; 2DB2  E8FF0D
        jae L2DCC                       ; 2DB5  7315
        call L3BF1                      ; 2DB7  E8370E
        jb L2DC3                        ; 2DBA  7207
        jne L2DCC                       ; 2DBC  750E
        call L3C3C                      ; 2DBE  E87B0E
        jmp short L2DCD                 ; 2DC1  EB0A
L2DC3:
        mov si,word ptr ds:[8C1Bh]      ; 2DC3  8B361B8C
        mov al,0B2h                     ; 2DC7  B0B2
        stc                             ; 2DC9  F9
        jmp short L2DCD                 ; 2DCA  EB01
L2DCC:
        clc                             ; 2DCC  F8
L2DCD:
        ret                             ; 2DCD  C3
        mov al,1h                       ; 2DCE  B001
        mov dl,8h                       ; 2DD0  B208
        call L36E3                      ; 2DD2  E80E09
        jb L2DF2                        ; 2DD5  721B
        cmp byte ptr ds:[8C0Bh],1h      ; 2DD7  803E0B8C01
        jne L2DEB                       ; 2DDC  750D
        mov al,ds:[8C0Eh]               ; 2DDE  A00E8C
        mov byte ptr [di],al            ; 2DE1  8805
        mov byte ptr ds:[8C01h],1h      ; 2DE3  C606018C01
        clc                             ; 2DE8  F8
        jmp short L2DF2                 ; 2DE9  EB07
L2DEB:
        mov si,word ptr ds:[8C19h]      ; 2DEB  8B36198C
        mov al,0B2h                     ; 2DEF  B0B2
        stc                             ; 2DF1  F9
L2DF2:
        ret                             ; 2DF2  C3
        mov al,2h                       ; 2DF3  B002
        mov dl,2h                       ; 2DF5  B202
        mov dh,11h                      ; 2DF7  B611
        call L36E3                      ; 2DF9  E8E708
        jb L2E53                        ; 2DFC  7255
        cmp byte ptr ds:[8C1Fh],0h      ; 2DFE  803E1F8C00
        jne L2E4C                       ; 2E03  7547
        test ah,10h                     ; 2E05  F6C410
        je L2E20                        ; 2E08  7416
        cmp byte ptr ds:[8C15h],0h      ; 2E0A  803E158C00
        jne L2E4C                       ; 2E0F  753B
        mov al,0E4h                     ; 2E11  B0E4
        mov ah,byte ptr ds:[8C14h]      ; 2E13  8A26148C
        mov word ptr [di],ax            ; 2E17  8905
        mov byte ptr ds:[8C01h],2h      ; 2E19  C606018C02
        jmp short L2E38                 ; 2E1E  EB18
L2E20:
        cmp byte ptr ds:[8C11h],2h      ; 2E20  803E118C02
        jne L2E4C                       ; 2E25  7525
        cmp byte ptr ds:[8C12h],2h      ; 2E27  803E128C02
        jne L2E4C                       ; 2E2C  751E
        mov byte ptr ds:[8C02h],0ECh    ; 2E2E  C606028CEC
        mov byte ptr ds:[8C01h],1h      ; 2E33  C606018C01
L2E38:
        cmp byte ptr ds:[8C0Bh],1h      ; 2E38  803E0B8C01
        je L2E53                        ; 2E3D  7414
        or byte ptr ds:[8C02h],1h       ; 2E3F  800E028C01
        jmp short L2E53                 ; 2E44  EB0D
        mov si,word ptr ds:[8C19h]      ; 2E46  8B36198C
        jmp short L2E50                 ; 2E4A  EB04
L2E4C:
        mov si,word ptr ds:[8C1Bh]      ; 2E4C  8B361B8C
L2E50:
        mov al,0B2h                     ; 2E50  B0B2
        stc                             ; 2E52  F9
L2E53:
        ret                             ; 2E53  C3
        mov al,2h                       ; 2E54  B002
        mov dh,2h                       ; 2E56  B602
        mov dl,11h                      ; 2E58  B211
        call L36E3                      ; 2E5A  E88608
        jb L2EAD                        ; 2E5D  724E
        cmp byte ptr ds:[8C1Fh],0h      ; 2E5F  803E1F8C00
        jne L2EA6                       ; 2E64  7540
        test al,10h                     ; 2E66  A810
        je L2E80                        ; 2E68  7416
        cmp byte ptr ds:[8C0Fh],0h      ; 2E6A  803E0F8C00
        jne L2EA6                       ; 2E6F  7535
        mov al,0E6h                     ; 2E71  B0E6
        mov ah,byte ptr ds:[8C0Eh]      ; 2E73  8A260E8C
        mov word ptr [di],ax            ; 2E77  8905
        mov byte ptr ds:[8C01h],2h      ; 2E79  C606018C02
        jmp short L2E98                 ; 2E7E  EB18
L2E80:
        cmp byte ptr ds:[8C0Bh],2h      ; 2E80  803E0B8C02
        jne L2EA6                       ; 2E85  751F
        cmp byte ptr ds:[8C0Ch],2h      ; 2E87  803E0C8C02
        jne L2EA6                       ; 2E8C  7518
        mov byte ptr ds:[8C02h],0EEh    ; 2E8E  C606028CEE
        mov byte ptr ds:[8C01h],1h      ; 2E93  C606018C01
L2E98:
        cmp byte ptr ds:[8C11h],1h      ; 2E98  803E118C01
        je L2EAD                        ; 2E9D  740E
        or byte ptr ds:[8C02h],1h       ; 2E9F  800E028C01
        jmp short L2EAD                 ; 2EA4  EB07
L2EA6:
        mov si,word ptr ds:[8C19h]      ; 2EA6  8B36198C
        mov al,0B2h                     ; 2EAA  B0B2
        stc                             ; 2EAC  F9
L2EAD:
        ret                             ; 2EAD  C3
        mov al,2h                       ; 2EAE  B002
        mov dl,33h                      ; 2EB0  B233
        mov dh,3h                       ; 2EB2  B603
        call L36E3                      ; 2EB4  E82C08
        jb L2EF6                        ; 2EB7  723D
        test byte ptr ds:[8C11h],2h     ; 2EB9  F606118C02
        je L2EEF                        ; 2EBE  742F
        mov si,word ptr ds:[8C19h]      ; 2EC0  8B36198C
        test byte ptr ds:[8C0Bh],2h     ; 2EC4  F6060B8C02
        je L2EF3                        ; 2EC9  7428
        mov byte ptr ds:[8C01h],1h      ; 2ECB  C606018C01
        mov byte ptr [di],63h           ; 2ED0  C60563
        inc di                          ; 2ED3  47
        mov al,ds:[8C12h]               ; 2ED4  A0128C
        shl al,1                        ; 2ED7  D0E0
        shl al,1                        ; 2ED9  D0E0
        shl al,1                        ; 2EDB  D0E0
        mov byte ptr [di],al            ; 2EDD  8805
        mov al,ds:[8C0Ah]               ; 2EDF  A00A8C
        mov ah,byte ptr ds:[8C0Dh]      ; 2EE2  8A260D8C
        mov dx,word ptr ds:[8C0Eh]      ; 2EE6  8B160E8C
        call L3A52                      ; 2EEA  E8650B
        jmp short L2EF6                 ; 2EED  EB07
L2EEF:
        mov si,word ptr ds:[8C1Bh]      ; 2EEF  8B361B8C
L2EF3:
        mov al,0B2h                     ; 2EF3  B0B2
        stc                             ; 2EF5  F9
L2EF6:
        ret                             ; 2EF6  C3
        mov al,2h                       ; 2EF7  B002
        mov dl,3h                       ; 2EF9  B203
        mov dh,30h                      ; 2EFB  B630
        call L36E3                      ; 2EFD  E8E307
        jb L2F34                        ; 2F00  7232
        test byte ptr ds:[8C0Bh],2h     ; 2F02  F6060B8C02
        je L2F2D                        ; 2F07  7424
        mov byte ptr ds:[8C01h],1h      ; 2F09  C606018C01
        mov byte ptr [di],62h           ; 2F0E  C60562
        inc di                          ; 2F11  47
        mov al,ds:[8C0Ch]               ; 2F12  A00C8C
        shl al,1                        ; 2F15  D0E0
        shl al,1                        ; 2F17  D0E0
        shl al,1                        ; 2F19  D0E0
        mov byte ptr [di],al            ; 2F1B  8805
        mov al,ds:[8C10h]               ; 2F1D  A0108C
        mov ah,byte ptr ds:[8C13h]      ; 2F20  8A26138C
        mov dx,word ptr ds:[8C14h]      ; 2F24  8B16148C
        call L3A52                      ; 2F28  E8270B
        jmp short L2F34                 ; 2F2B  EB07
L2F2D:
        mov si,word ptr ds:[8C19h]      ; 2F2D  8B36198C
        mov al,0B2h                     ; 2F31  B0B2
        stc                             ; 2F33  F9
L2F34:
        ret                             ; 2F34  C3
        mov byte ptr ds:[8C02h],0C8h    ; 2F35  C606028CC8
        inc di                          ; 2F3A  47
        mov al,2h                       ; 2F3B  B002
        mov dl,8h                       ; 2F3D  B208
        mov dh,8h                       ; 2F3F  B608
        call L36E3                      ; 2F41  E89F07
        jb L2F67                        ; 2F44  7221
        cmp byte ptr ds:[8C11h],1h      ; 2F46  803E118C01
        je L2F56                        ; 2F4B  7409
        mov si,word ptr ds:[8C1Bh]      ; 2F4D  8B361B8C
        mov al,0B2h                     ; 2F51  B0B2
        stc                             ; 2F53  F9
        jmp short L2F67                 ; 2F54  EB11
L2F56:
        mov ax,ds:[8C0Eh]               ; 2F56  A10E8C
        mov word ptr [di],ax            ; 2F59  8905
        mov al,ds:[8C14h]               ; 2F5B  A0148C
        mov byte ptr [di+2h],al         ; 2F5E  884502
        mov byte ptr ds:[8C01h],4h      ; 2F61  C606018C04
        clc                             ; 2F66  F8
L2F67:
        ret                             ; 2F67  C3
        add bx,2h                       ; 2F68  83C302
        mov al,2h                       ; 2F6B  B002
        mov dl,33h                      ; 2F6D  B233
        mov dh,3Bh                      ; 2F6F  B63B
        call L36E3                      ; 2F71  E86F07
        jb L2F9D                        ; 2F74  7227
        call L3D53                      ; 2F76  E8DA0D
        jb L2F96                        ; 2F79  721B
        call L3CFB                      ; 2F7B  E87D0D
        jae L2F9D                       ; 2F7E  731D
        call L3C3C                      ; 2F80  E8B90C
        jb L2F9D                        ; 2F83  7218
        mov al,ds:[8C02h]               ; 2F85  A0028C
        and al,0FEh                     ; 2F88  24FE
        cmp al,86h                      ; 2F8A  3C86
        jne L2F93                       ; 2F8C  7505
        and byte ptr ds:[8C02h],0FDh    ; 2F8E  8026028CFD
L2F93:
        clc                             ; 2F93  F8
        jmp short L2F9D                 ; 2F94  EB07
L2F96:
        mov si,word ptr ds:[8C1Bh]      ; 2F96  8B361B8C
        mov al,0B2h                     ; 2F9A  B0B2
        stc                             ; 2F9C  F9
L2F9D:
        ret                             ; 2F9D  C3
        add bx,2h                       ; 2F9E  83C302
        mov al,2h                       ; 2FA1  B002
        mov dl,33h                      ; 2FA3  B233
        mov dh,9h                       ; 2FA5  B609
        call L36E3                      ; 2FA7  E83907
        jb L3029                        ; 2FAA  727D
        test ah,8h                      ; 2FAC  F6C408
        je L2FCE                        ; 2FAF  741D
        test byte ptr ds:[8C11h],2h     ; 2FB1  F606118C02
        jne L301F                       ; 2FB6  7567
        cmp word ptr ds:[8C14h],1h      ; 2FB8  833E148C01
        jne L2FC3                       ; 2FBD  7504
        mov al,0h                       ; 2FBF  B000
        jmp short L2FE3                 ; 2FC1  EB20
L2FC3:
        test byte ptr ds:[8BFAh],2h     ; 2FC3  F606FA8B02
        je L301F                        ; 2FC8  7455
        mov al,0F0h                     ; 2FCA  B0F0
        jmp short L2FE3                 ; 2FCC  EB15
L2FCE:
        test ah,1h                      ; 2FCE  F6C401
        je L301F                        ; 2FD1  744C
        cmp byte ptr ds:[8C12h],1h      ; 2FD3  803E128C01
        jne L301F                       ; 2FD8  7545
        cmp byte ptr ds:[8C11h],1h      ; 2FDA  803E118C01
        jne L301F                       ; 2FDF  753E
        mov al,2h                       ; 2FE1  B002
L2FE3:
        or al,byte ptr [bx]             ; 2FE3  0A07
        mov ah,byte ptr ds:[8C0Bh]      ; 2FE5  8A260B8C
        shr ah,1                        ; 2FE9  D0EC
        or al,ah                        ; 2FEB  0AC4
        mov ah,byte ptr [bx+1h]         ; 2FED  8A6701
        mov word ptr [di],ax            ; 2FF0  8905
        inc di                          ; 2FF2  47
        mov byte ptr ds:[8C01h],1h      ; 2FF3  C606018C01
        mov al,ds:[8C0Ah]               ; 2FF8  A00A8C
        mov ah,byte ptr ds:[8C0Dh]      ; 2FFB  8A260D8C
        mov dx,word ptr ds:[8C0Eh]      ; 2FFF  8B160E8C
        call L3A52                      ; 3003  E84C0A
        mov al,ds:[8C02h]               ; 3006  A0028C
        and al,0F0h                     ; 3009  24F0
        cmp al,0F0h                     ; 300B  3CF0
        jne L3028                       ; 300D  7519
        and byte ptr ds:[8C02h],0C1h    ; 300F  8026028CC1
        mov al,ds:[8C14h]               ; 3014  A0148C
        mov byte ptr [di],al            ; 3017  8805
        inc byte ptr ds:[8C01h]         ; 3019  FE06018C
        jmp short L3028                 ; 301D  EB09
L301F:
        mov si,word ptr ds:[8C1Bh]      ; 301F  8B361B8C
        mov al,0B2h                     ; 3023  B0B2
        stc                             ; 3025  F9
        jmp short L3029                 ; 3026  EB01
L3028:
        clc                             ; 3028  F8
L3029:
        ret                             ; 3029  C3
        add bx,2h                       ; 302A  83C302
        mov al,2h                       ; 302D  B002
        mov dl,33h                      ; 302F  B233
        mov dh,3Bh                      ; 3031  B63B
        call L36E3                      ; 3033  E8AD06
        jb L3053                        ; 3036  721B
        call L3D53                      ; 3038  E8180D
        jb L304C                        ; 303B  720F
        call L3CFB                      ; 303D  E8BB0C
        jae L3053                       ; 3040  7311
        call L3C3C                      ; 3042  E8F70B
        jb L3053                        ; 3045  720C
        call L3D27                      ; 3047  E8DD0C
        jmp short L3053                 ; 304A  EB07
L304C:
        mov si,word ptr ds:[8C1Bh]      ; 304C  8B361B8C
        mov al,0B2h                     ; 3050  B0B2
        stc                             ; 3052  F9
L3053:
        ret                             ; 3053  C3
        add bx,2h                       ; 3054  83C302
        mov al,1h                       ; 3057  B001
        mov dl,33h                      ; 3059  B233
        call L36E3                      ; 305B  E88506
        jb L309A                        ; 305E  723A
        test al,1h                      ; 3060  A801
        je L307B                        ; 3062  7417
        cmp byte ptr ds:[8C0Bh],2h      ; 3064  803E0B8C02
        jne L307B                       ; 3069  7510
        mov al,byte ptr [bx+2h]         ; 306B  8A4702
        or al,byte ptr ds:[8C0Ch]       ; 306E  0A060C8C
        mov byte ptr [di],al            ; 3072  8805
        mov byte ptr ds:[8C01h],1h      ; 3074  C606018C01
        jmp short L309A                 ; 3079  EB1F
L307B:
        mov ax,word ptr [bx]            ; 307B  8B07
        mov word ptr [di],ax            ; 307D  8905
        mov al,ds:[8C0Bh]               ; 307F  A00B8C
        shr al,1                        ; 3082  D0E8
        or byte ptr [di],al             ; 3084  0805
        inc di                          ; 3086  47
        mov byte ptr ds:[8C01h],1h      ; 3087  C606018C01
        mov al,ds:[8C0Ah]               ; 308C  A00A8C
        mov ah,byte ptr ds:[8C0Dh]      ; 308F  8A260D8C
        mov dx,word ptr ds:[8C0Eh]      ; 3093  8B160E8C
        call L3A52                      ; 3097  E8B809
L309A:
        ret                             ; 309A  C3
        add bx,2h                       ; 309B  83C302
        mov al,1h                       ; 309E  B001
        mov dl,33h                      ; 30A0  B233
        call L36E3                      ; 30A2  E83E06
        jb L30C8                        ; 30A5  7221
        mov ax,word ptr [bx]            ; 30A7  8B07
        mov word ptr [di],ax            ; 30A9  8905
        mov al,ds:[8C0Bh]               ; 30AB  A00B8C
        shr al,1                        ; 30AE  D0E8
        or byte ptr [di],al             ; 30B0  0805
        mov byte ptr ds:[8C01h],1h      ; 30B2  C606018C01
        inc di                          ; 30B7  47
        mov al,ds:[8C0Ah]               ; 30B8  A00A8C
        mov ah,byte ptr ds:[8C0Dh]      ; 30BB  8A260D8C
        mov dx,word ptr ds:[8C0Eh]      ; 30BF  8B160E8C
        call L3A52                      ; 30C3  E88C09
        jmp short L30CB                 ; 30C6  EB03
L30C8:
        call L30CC                      ; 30C8  E80100
L30CB:
        ret                             ; 30CB  C3
L30CC:
        test byte ptr ds:[8BFAh],2h     ; 30CC  F606FA8B02
        jne L30D6                       ; 30D1  7503
        jmp near ptr L3175              ; 30D3  E99F00
L30D6:
        cmp byte ptr [bx+2h],0FFh       ; 30D6  807F02FF
        jne L30DF                       ; 30DA  7503
        jmp near ptr L3175              ; 30DC  E99600
L30DF:
        test byte ptr ds:[8C0Bh],2h     ; 30DF  F6060B8C02
        jne L30E9                       ; 30E4  7503
        jmp near ptr L316F              ; 30E6  E98600
L30E9:
        test byte ptr ds:[8C0Ah],1h     ; 30E9  F6060A8C01
        je L316F                        ; 30EE  747F
        cmp byte ptr [si-63B4h],2Ch     ; 30F0  80BC4C9C2C
        jne L3175                       ; 30F5  757E
        call L100A                      ; 30F7  E810DF
        jb L3175                        ; 30FA  7279
        mov byte ptr ds:[8C02h],69h     ; 30FC  C606028C69
        mov byte ptr ds:[8C01h],1h      ; 3101  C606018C01
        inc di                          ; 3106  47
        mov al,ds:[8C0Ch]               ; 3107  A00C8C
        shl al,1                        ; 310A  D0E0
        shl al,1                        ; 310C  D0E0
        shl al,1                        ; 310E  D0E0
        mov byte ptr [di],al            ; 3110  8805
        mov al,2h                       ; 3112  B002
        mov dl,3Bh                      ; 3114  B23B
        mov dh,8h                       ; 3116  B608
        call L36E3                      ; 3118  E8C805
        jae L314F                       ; 311B  7332
        cmp al,0B3h                     ; 311D  3CB3
        jne L3175                       ; 311F  7554
        test byte ptr ds:[8C0Ah],8h     ; 3121  F6060A8C08
        je L316F                        ; 3126  7447
        mov al,ds:[8C0Ah]               ; 3128  A00A8C
        mov ds:[8C10h],al               ; 312B  A2108C
        mov al,ds:[8C0Bh]               ; 312E  A00B8C
        mov ds:[8C11h],al               ; 3131  A2118C
        mov ax,ds:[8C0Eh]               ; 3134  A10E8C
        mov ds:[8C14h],ax               ; 3137  A3148C
        mov byte ptr ds:[8C0Ah],1h      ; 313A  C6060A8C01
        mov al,byte ptr [di]            ; 313F  8A05
        shr al,1                        ; 3141  D0E8
        shr al,1                        ; 3143  D0E8
        shr al,1                        ; 3145  D0E8
        mov ds:[8C0Ch],al               ; 3147  A20C8C
        or al,0C0h                      ; 314A  0CC0
        mov ds:[8C0Dh],al               ; 314C  A20D8C
L314F:
        mov al,ds:[8C0Ah]               ; 314F  A00A8C
        mov ah,byte ptr ds:[8C0Dh]      ; 3152  8A260D8C
        mov dx,word ptr ds:[8C0Eh]      ; 3156  8B160E8C
        call L3A52                      ; 315A  E8F508
        jb L316F                        ; 315D  7210
        mov ax,ds:[8C14h]               ; 315F  A1148C
        mov word ptr [di],ax            ; 3162  8905
        add byte ptr ds:[8C01h],2h      ; 3164  8006018C02
        call L3D27                      ; 3169  E8BB0B
        clc                             ; 316C  F8
        jmp short L3176                 ; 316D  EB07
L316F:
        mov si,word ptr ds:[8C19h]      ; 316F  8B36198C
        mov al,0B2h                     ; 3173  B0B2
L3175:
        stc                             ; 3175  F9
L3176:
        ret                             ; 3176  C3
        add bx,2h                       ; 3177  83C302
        mov al,1h                       ; 317A  B001
        mov dl,37h                      ; 317C  B237
        test byte ptr ds:[8BFAh],2h     ; 317E  F606FA8B02
        je L3188                        ; 3183  7403
        or dl,8h                        ; 3185  80CA08
L3188:
        call L36E3                      ; 3188  E85805
        jae L3190                       ; 318B  7303
        jmp near ptr L3215              ; 318D  E98500
L3190:
        test al,4h                      ; 3190  A804
        jne L31C8                       ; 3192  7534
        test al,1h                      ; 3194  A801
        jne L31B8                       ; 3196  7520
        test al,8h                      ; 3198  A808
        jne L31E2                       ; 319A  7546
        mov dx,word ptr [bx]            ; 319C  8B17
        mov word ptr [di],dx            ; 319E  8915
        inc di                          ; 31A0  47
        mov byte ptr ds:[8C01h],1h      ; 31A1  C606018C01
        mov al,ds:[8C0Ah]               ; 31A6  A00A8C
        mov ah,byte ptr ds:[8C0Dh]      ; 31A9  8A260D8C
        mov dx,word ptr ds:[8C0Eh]      ; 31AD  8B160E8C
        call L3A52                      ; 31B1  E89E08
        jb L320E                        ; 31B4  7258
        jmp short L3215                 ; 31B6  EB5D
L31B8:
        mov al,byte ptr [bx+2h]         ; 31B8  8A4702
        or al,byte ptr ds:[8C0Ch]       ; 31BB  0A060C8C
        cmp byte ptr ds:[8C0Bh],2h      ; 31BF  803E0B8C02
        jne L320E                       ; 31C4  7548
        je L31D8                        ; 31C6  7410
L31C8:
        mov al,ds:[8C0Ch]               ; 31C8  A00C8C
        cmp al,8h                       ; 31CB  3C08
        jne L31D5                       ; 31CD  7506
        cmp bx,3471h                    ; 31CF  81FB7134
        je L320E                        ; 31D3  7439
L31D5:
        or al,byte ptr [bx+3h]          ; 31D5  0A4703
L31D8:
        mov byte ptr [di],al            ; 31D8  8805
        mov byte ptr ds:[8C01h],1h      ; 31DA  C606018C01
        clc                             ; 31DF  F8
        jmp short L3215                 ; 31E0  EB33
L31E2:
        mov al,byte ptr [bx+4h]         ; 31E2  8A4704
        cmp al,0FFh                     ; 31E5  3CFF
        je L320E                        ; 31E7  7425
        mov ds:[8C02h],al               ; 31E9  A2028C
        inc di                          ; 31EC  47
        mov ax,ds:[8C0Eh]               ; 31ED  A10E8C
        mov word ptr [di],ax            ; 31F0  8905
        mov byte ptr ds:[8C01h],3h      ; 31F2  C606018C03
        mov al,ds:[8C0Ah]               ; 31F7  A00A8C
        mov ds:[8C10h],al               ; 31FA  A2108C
        mov ax,ds:[8C0Eh]               ; 31FD  A10E8C
        mov ds:[8C14h],ax               ; 3200  A3148C
        call L3D27                      ; 3203  E8210B
        and byte ptr ds:[8C02h],0FEh    ; 3206  8026028CFE
        clc                             ; 320B  F8
        jmp short L3215                 ; 320C  EB07
L320E:
        mov si,word ptr ds:[8C19h]      ; 320E  8B36198C
        mov al,0B2h                     ; 3212  B0B2
        stc                             ; 3214  F9
L3215:
        ret                             ; 3215  C3
        mov al,1h                       ; 3216  B001
        mov dl,8h                       ; 3218  B208
        call L36E3                      ; 321A  E8C604
        jb L3234                        ; 321D  7215
        mov ax,ds:[8C0Eh]               ; 321F  A10E8C
        call L3AAF                      ; 3222  E88A08
        jb L3231                        ; 3225  720A
        mov byte ptr [di+1h],al         ; 3227  884501
        mov byte ptr ds:[8C01h],2h      ; 322A  C606018C02
        jmp short L3234                 ; 322F  EB03
L3231:
        mov al,0AFh                     ; 3231  B0AF
        stc                             ; 3233  F9
L3234:
        ret                             ; 3234  C3
        mov byte ptr ds:[8BFFh],1h      ; 3235  C606FF8B01
        mov al,byte ptr [si-63B4h]      ; 323A  8A844C9C
        cmp al,42h                      ; 323E  3C42
        je L324E                        ; 3240  740C
        cmp al,57h                      ; 3242  3C57
        je L324B                        ; 3244  7405
        mov al,82h                      ; 3246  B082
        stc                             ; 3248  F9
        jmp short L325F                 ; 3249  EB14
L324B:
        or byte ptr [di],1h             ; 324B  800D01
L324E:
        inc byte ptr ds:[8C01h]         ; 324E  FE06018C
        inc si                          ; 3252  46
        dec cx                          ; 3253  49
        call L102A                      ; 3254  E8D3DD
        jb L325E                        ; 3257  7205
        mov al,86h                      ; 3259  B086
        stc                             ; 325B  F9
        jmp short L325F                 ; 325C  EB01
L325E:
        clc                             ; 325E  F8
L325F:
        ret                             ; 325F  C3
        mov byte ptr ds:[8C01h],1h      ; 3260  C606018C01
        inc di                          ; 3265  47
        call L102A                      ; 3266  E8C1DD
        jb L32AC                        ; 3269  7241
        push si                         ; 326B  56
        call L3631                      ; 326C  E8C203
        jb L32A5                        ; 326F  7234
        mov bx,3h                       ; 3271  BB0300
        mul bx                          ; 3274  F7E3
        lea bx,ds:[348Ah]               ; 3276  8D1E8A34
        add bx,ax                       ; 327A  03D8
        mov al,byte ptr [bx]            ; 327C  8A07
        cmp al,0Ah                      ; 327E  3C0A
        jne L32A5                       ; 3280  7523
        mov al,byte ptr [bx+1h]         ; 3282  8A4701
        mov byte ptr [di],al            ; 3285  8805
        mov al,byte ptr [bx+2h]         ; 3287  8A4702
        lea bx,ds:[3476h]               ; 328A  8D1E7634
        xor ah,ah                       ; 328E  32E4
        add bx,ax                       ; 3290  03D8
        mov dx,word ptr [bx]            ; 3292  8B17
        call dx                         ; 3294  FFD2
        pushf                           ; 3296  9C
        cmp byte ptr ds:[8BFFh],1h      ; 3297  803EFF8B01
        jne L32A4                       ; 329C  7506
        popf                            ; 329E  9D
        jae L32AB                       ; 329F  730A
        pop dx                          ; 32A1  5A
        jmp short L32AD                 ; 32A2  EB09
L32A4:
        popf                            ; 32A4  9D
L32A5:
        pop si                          ; 32A5  5E
        mov al,0B2h                     ; 32A6  B0B2
        stc                             ; 32A8  F9
        jmp short L32AD                 ; 32A9  EB02
L32AB:
        pop si                          ; 32AB  5E
L32AC:
        clc                             ; 32AC  F8
L32AD:
        ret                             ; 32AD  C3
        mov byte ptr ds:[8C01h],1h      ; 32AE  C606018C01
        inc di                          ; 32B3  47
        mov al,2h                       ; 32B4  B002
        mov dl,1h                       ; 32B6  B201
        mov dh,30h                      ; 32B8  B630
        call L36E3                      ; 32BA  E82604
        jb L32ED                        ; 32BD  722E
        cmp byte ptr ds:[8C0Bh],2h      ; 32BF  803E0B8C02
        jne L32E3                       ; 32C4  751D
        mov al,ds:[8C0Ch]               ; 32C6  A00C8C
        mov cl,3h                       ; 32C9  B103
        shl al,cl                       ; 32CB  D2E0
        mov byte ptr [di],al            ; 32CD  8805
        mov al,ds:[8C10h]               ; 32CF  A0108C
        mov ah,byte ptr ds:[8C13h]      ; 32D2  8A26138C
        mov dx,word ptr ds:[8C14h]      ; 32D6  8B16148C
        mov si,word ptr ds:[8C1Bh]      ; 32DA  8B361B8C
        call L3A52                      ; 32DE  E87107
        jmp short L32ED                 ; 32E1  EB0A
L32E3:
        mov si,word ptr ds:[8C19h]      ; 32E3  8B36198C
        mov al,0B2h                     ; 32E7  B0B2
        stc                             ; 32E9  F9
        jmp short L32ED                 ; 32EA  EB01

        db      0F8h                ; 32EC
L32ED:
        ret                             ; 32ED  C3
        mov al,byte ptr [di]            ; 32EE  8A05
        mov byte ptr [di+1h],al         ; 32F0  884501
        mov byte ptr ds:[8C02h],0F6h    ; 32F3  C606028CF6
        mov al,1h                       ; 32F8  B001
        mov dl,33h                      ; 32FA  B233
        call L36E3                      ; 32FC  E8E403
        jb L331C                        ; 32FF  721B
        mov al,ds:[8C0Bh]               ; 3301  A00B8C
        shr al,1                        ; 3304  D0E8
        or byte ptr [di],al             ; 3306  0805
        inc di                          ; 3308  47
        mov byte ptr ds:[8C01h],1h      ; 3309  C606018C01
        mov al,ds:[8C0Ah]               ; 330E  A00A8C
        mov ah,byte ptr ds:[8C0Dh]      ; 3311  8A260D8C
        mov dx,word ptr ds:[8C0Eh]      ; 3315  8B160E8C
        call L3A52                      ; 3319  E83607
L331C:
        ret                             ; 331C  C3
        mov byte ptr ds:[8BFFh],1h      ; 331D  C606FF8B01
        inc byte ptr ds:[8C01h]         ; 3322  FE06018C
        call L102A                      ; 3326  E801DD
        jb L3330                        ; 3329  7205
        mov al,86h                      ; 332B  B086
        stc                             ; 332D  F9
        jmp short L3331                 ; 332E  EB01
L3330:
        clc                             ; 3330  F8
L3331:
        ret                             ; 3331  C3
        mov dl,33h                      ; 3332  B233
        call L3352                      ; 3334  E81B00
        ret                             ; 3337  C3
        mov dl,30h                      ; 3338  B230
        call L3352                      ; 333A  E81500
        jb L3344                        ; 333D  7205
        mov byte ptr ds:[8C03h],1h      ; 333F  C606038C01
L3344:
        ret                             ; 3344  C3
        mov dl,33h                      ; 3345  B233
        call L3352                      ; 3347  E80800
        jb L3351                        ; 334A  7205
        mov byte ptr ds:[8C03h],1h      ; 334C  C606038C01
L3351:
        ret                             ; 3351  C3
L3352:
        mov byte ptr ds:[8C01h],2h      ; 3352  C606018C02
        mov al,ds:[8C02h]               ; 3357  A0028C
        mov ds:[8C04h],al               ; 335A  A2048C
        inc di                          ; 335D  47
        inc di                          ; 335E  47
        mov al,1h                       ; 335F  B001
        call L36E3                      ; 3361  E87F03
        jb L338F                        ; 3364  7229
        test byte ptr ds:[8C0Bh],2h     ; 3366  F6060B8C02
        je L3388                        ; 336B  741B
        mov al,ds:[8C0Ah]               ; 336D  A00A8C
        mov ah,byte ptr ds:[8C0Dh]      ; 3370  8A260D8C
        mov dx,word ptr ds:[8C0Eh]      ; 3374  8B160E8C
        call L3A52                      ; 3378  E8D706
        mov byte ptr ds:[8C02h],0Fh     ; 337B  C606028C0F
        mov byte ptr ds:[8C03h],0h      ; 3380  C606038C00
        clc                             ; 3385  F8
        jmp short L338F                 ; 3386  EB07
L3388:
        mov si,word ptr ds:[8C19h]      ; 3388  8B36198C
        mov al,0B2h                     ; 338C  B0B2
        stc                             ; 338E  F9
L338F:
        ret                             ; 338F  C3
        mov al,2h                       ; 3390  B002
        mov dl,3h                       ; 3392  B203
        mov dh,33h                      ; 3394  B633
        call L36E3                      ; 3396  E84A03
        jb L33E3                        ; 3399  7248
        test byte ptr ds:[8C11h],2h     ; 339B  F606118C02
        je L33DC                        ; 33A0  743A
        mov si,word ptr ds:[8C19h]      ; 33A2  8B36198C
        test byte ptr ds:[8C0Bh],2h     ; 33A6  F6060B8C02
        je L33E0                        ; 33AB  7433
        mov byte ptr ds:[8C01h],2h      ; 33AD  C606018C02
        mov ah,byte ptr ds:[8C02h]      ; 33B2  8A26028C
        mov byte ptr ds:[8C02h],0Fh     ; 33B6  C606028C0F
        mov byte ptr ds:[8C03h],ah      ; 33BB  8826038C
        inc di                          ; 33BF  47
        inc di                          ; 33C0  47
        mov al,ds:[8C0Ch]               ; 33C1  A00C8C
        shl al,1                        ; 33C4  D0E0
        shl al,1                        ; 33C6  D0E0
        shl al,1                        ; 33C8  D0E0
        mov byte ptr [di],al            ; 33CA  8805
        mov al,ds:[8C10h]               ; 33CC  A0108C
        mov ah,byte ptr ds:[8C13h]      ; 33CF  8A26138C
        mov dx,word ptr ds:[8C14h]      ; 33D3  8B16148C
        call L3A52                      ; 33D7  E87806
        jmp short L33E3                 ; 33DA  EB07
L33DC:
        mov si,word ptr ds:[8C1Bh]      ; 33DC  8B361B8C
L33E0:
        mov al,0B2h                     ; 33E0  B0B2
        stc                             ; 33E2  F9
L33E3:
        ret                             ; 33E3  C3
        call L44E6                      ; 33E4  E8FF10
        call 0FFE9h:18FFh               ; 33E7  9AFF18E9FF
        db      20h,0EAh                                ; 33EC  and    dl,ch
        jmp dword ptr [bx+si]           ; 33EE  FF28

        db      88h,0C6h,0h,0B0h,0A0h,0A2h,8Eh,8Ch,68h,2Fh,20h,80h                ; 33F0
        db      ' $h/'                ; 33FC
        db      84h,0F6h,0h,0A8h,68h,2Fh,8h,80h,8h,0Ch,68h,2Fh,30h,80h,30h,34h                ; 3400
        db      9Eh,2Fh,0D0h,20h,9Eh,2Fh,0D0h,28h,9Eh,2Fh,0D0h,38h,9Eh,2Fh,0D0h,0h                ; 3410
        db      9Eh,2Fh,0D0h,8h,9Eh,2Fh,0D0h,10h,9Eh,2Fh,0D0h,18h,2Ah,30h,0h,80h                ; 3420
        db      0h,4h,2Ah,30h,10h,80h,10h,14h,2Ah,30h,28h,80h                ; 3430
        db      '(,*0'                ; 343C
        db      18h,80h,18h,1Ch,2Ah,30h,38h,80h                ; 3440
        db      '8<T0'                ; 3448
        db      0FEh,0h,40h,54h,30h,0FEh,8h,48h,9Bh,30h,0F6h,20h,0FFh,9Bh,30h,0F6h                ; 344C
        db      28h,69h,9Bh,30h,0F6h,30h,0FFh,9Bh,30h,0F6h,38h,0FFh,77h,31h,0FFh,30h                ; 345C
        db      50h,6h,69h,77h,31h,8Fh,0h,58h,7h,0FFh,16h,32h,35h,32h,0AEh,32h                ; 346C
        db      0EEh,32h,60h,32h,1Dh                ; 347C
        db      '32383E3'                ; 3481
        db      90h,33h,4h,91h,2Dh,8h,68h,34h,8h,6Fh,34h,4h,42h,2Dh,4h,0F3h                ; 3488
        db      2Dh,4h,54h,2Eh,1h,0D7h,0h,0Ah,8Dh,4h,0Ah,0C5h,4h,0Ah,0C4h,4h                ; 3498
        db      1h,9Fh,0h,1h,9Eh,0h,1h,9Dh,0h,8h,2Ch,34h,8h,32h,34h,8h                ; 34A8
        db      4Ah,34h,1h,37h,0h,1h,27h,0h,8h,38h,34h,8h,3Eh,34h,8h,4Fh                ; 34B8
        db      34h,0Ah,18h,6h,8h,44h,34h,1h,3Fh,0h,1h,2Fh,0h,8h,54h,34h                ; 34C8
        db      8h,59h,34h,2h,0D4h,0Ah,8h,5Eh,34h,8h,63h,34h,2h,0D5h,0Ah,1h                ; 34D8
        db      98h,0h,1h,99h,0h,0Ah,10h,6h,8h,10h,34h,8h,14h,34h,8h,18h                ; 34E8
        db      34h,8h,1Ch,34h,8h,20h,34h,8h,24h,34h,8h,28h,34h,8h,0F8h,33h                ; 34F8
        db      8h,0FEh,33h,8h,4h,34h,8h,0Ah,34h,0Ah,0F3h,8h,0Ah,0A4h,2h,0Ah                ; 3508
        db      0A6h,2h,0Ah,0AEh,2h,0Ah,0ACh,2h,0Ah,0AAh,2h,4h,5Fh,2Ch                ; 3518
        add al,67h                      ; 3526  0467
        sub al,4h                       ; 3528  2C04
        adc al,2Ch                      ; 352A  142C
        db      0Ah,74h,0h                              ; 352C  or     dh,BYTE PTR [si+0x0]
        db      0Ah,7Ch,0h                              ; 352F  or     bh,BYTE PTR [si+0x0]
        or bh,byte ptr [bp+0h]          ; 3532  0A7E00
        db      0Ah,72h,0h                              ; 3535  or     dh,BYTE PTR [bp+si+0x0]
        or dh,byte ptr [bp+0h]          ; 3538  0A7600
        db      0Ah,7Ah,0h                              ; 353B  or     bh,BYTE PTR [bp+si+0x0]
        db      0Ah,70h,0h                              ; 353E  or     dh,BYTE PTR [bx+si+0x0]
        db      0Ah,78h,0h                              ; 3541  or     bh,BYTE PTR [bx+si+0x0]
        db      0Ah,75h,0h                              ; 3544  or     dh,BYTE PTR [di+0x0]
        db      0Ah,7Dh,0h                              ; 3547  or     bh,BYTE PTR [di+0x0]
        db      0Ah,7Fh,0h                              ; 354A  or     bh,BYTE PTR [bx+0x0]
        db      0Ah,73h,0h                              ; 354D  or     dh,BYTE PTR [bp+di+0x0]
        db      0Ah,77h,0h                              ; 3550  or     dh,BYTE PTR [bx+0x0]
        db      0Ah,7Bh,0h                              ; 3553  or     bh,BYTE PTR [bp+di+0x0]
        db      0Ah,71h,0h                              ; 3556  or     dh,BYTE PTR [bx+di+0x0]
        db      0Ah,79h,0h                              ; 3559  or     bh,BYTE PTR [bx+di+0x0]
        or ah,dl                        ; 355C  0AE2
        add byte ptr [bp+si],cl         ; 355E  000A
        jcxz L3562                      ; 3560  E300
L3562:
        add al,0D8h                     ; 3562  04D8
        sub ax,word ptr [bx+di]         ; 3564  2B01
        db      0CCh                                    ; 3566  int3
        add byte ptr [bx+di],al         ; 3567  0001
        into                            ; 3569  CE
        add byte ptr [bx+di],al         ; 356A  0001
        iret                            ; 356C  CF
        add byte ptr [bx+di],al         ; 356D  0001
        clc                             ; 356F  F8
        add byte ptr [bx+di],al         ; 3570  0001
        cmc                             ; 3572  F5
        add byte ptr [bx+di],al         ; 3573  0001
        stc                             ; 3575  F9
        add byte ptr [bx+di],al         ; 3576  0001
        cld                             ; 3578  FC
        add byte ptr [bx+di],al         ; 3579  0001
        std                             ; 357B  FD
        add byte ptr [bx+di],al         ; 357C  0001
        cli                             ; 357E  FA
        add byte ptr [bx+di],al         ; 357F  0001
        sti                             ; 3581  FB
        add byte ptr [bx+di],al         ; 3582  0001
        hlt                             ; 3584  F4

        db      0h,1h,9Bh,0h,4h,92h,2Bh,1h,0F0h,0h,1h,3Eh,0h,1h,2Eh,0h                ; 3585
        db      1h,26h,0h,1h,36h,0h,4h,0CEh,2Dh,1h,90h,0h,8h,10h,34h,0Ah                ; 3595
        db      74h,0h,0Ah,7Ch,0h,0Ah,7Eh,0h,0Ah,72h,0h,0Ah,72h,0h,0Ah,76h                ; 35A5
        db      0h,0Ah,7Ah,0h,0Ah,75h,0h,0Ah,7Dh,0h,0Ah,7Fh,0h,0Ah,73h,0h                ; 35B5
        db      0Ah,73h,0h,0Ah,77h,0h,0Ah,7Bh,0h,0Ah,0F3h,8h,0Ah,0F3h,8h,0Ah                ; 35C5
        db      0h,0Ch,0Ah,8h,0Ch,0Ah,10h,0Ch,0Ah,18h,0Ch,0Ah,20h,0Ch,0Ah,28h                ; 35D5
        db      0Ch,0Ah,0h,0Eh,0Ah,8h,0Eh,0Ah,10h,0Eh,0Ah,18h,0Eh,0Ah,20h,10h                ; 35E5
        db      0Ah,30h,10h,0Ah,2h,12h,0Ah,3h,12h,2h,0Fh,6h,1h,61h,0h,4h                ; 35F5
        db      0AEh,2Eh,0Ah,6Ch,0Ah,0Ah,6Eh,2h,0Ah,6Dh,0Ah,1h,9Ch,0h,0Ah,0E1h                ; 3605
        db      0h,0Ah,0E0h,0h,0Ah,0F2h,8h,0Ah,0E1h,0h,0Ah,0E0h,0h,0Ah,0F2h,8h                ; 3615
        db      1h,60h,0h,4h,0F7h,2Eh,4h,35h,2Fh,1h,0C9h,0h                ; 3625
L3631:
        push di                         ; 3631  57
        mov bp,cx                       ; 3632  8BE9
        call L102A                      ; 3634  E8F3D9
        jb L3646                        ; 3637  720D
        push ds                         ; 3639  1E
        pop es                          ; 363A  07
        cld                             ; 363B  FC
        call L364C                      ; 363C  E80D00
        jae L3648                       ; 363F  7307
        call L368B                      ; 3641  E84700
        jae L3648                       ; 3644  7302
L3646:
        mov al,0B0h                     ; 3646  B0B0
L3648:
        mov cx,bp                       ; 3648  8BCD
        pop di                          ; 364A  5F
        ret                             ; 364B  C3
L364C:
        lea di,ds:[0DD52h]              ; 364C  8D3E52DD
        mov cx,word ptr ds:[8BFDh]      ; 3650  8B0EFD8B
        mov ax,word ptr [si-63B4h]      ; 3654  8B844C9C
L3658:
        scasw                           ; 3658  AF
        jne L3676                       ; 3659  751B
        push ax                         ; 365B  50
        mov ax,word ptr [si-63B2h]      ; 365C  8B844E9C
        scasw                           ; 3660  AF
        jne L3673                       ; 3661  7510
        mov ax,word ptr [si-63B0h]      ; 3663  8B84509C
        scasw                           ; 3667  AF
        pop ax                          ; 3668  58
        jne L3679                       ; 3669  750E
        add si,6h                       ; 366B  83C606
        jmp short L367E                 ; 366E  EB0E

        db      83h,0C7h,2h                ; 3670
L3673:
        pop ax                          ; 3673  58
        jmp short L3679                 ; 3674  EB03
L3676:
        add di,4h                       ; 3676  83C704
L3679:
        loop L3658                      ; 3679  E2DD
        stc                             ; 367B  F9
        jmp short L368A                 ; 367C  EB0C
L367E:
        mov ax,ds:[8BFDh]               ; 367E  A1FD8B
        sub ax,cx                       ; 3681  2BC1
        add ax,82h                      ; 3683  058200
        sub bp,6h                       ; 3686  83ED06
        clc                             ; 3689  F8
L368A:
        ret                             ; 368A  C3
L368B:
        lea di,ds:[0DB4Ah]              ; 368B  8D3E4ADB
        mov cx,word ptr ds:[8BFBh]      ; 368F  8B0EFB8B
        mov ax,word ptr [si-63B4h]      ; 3693  8B844C9C
L3697:
        scasw                           ; 3697  AF
        jne L36B7                       ; 3698  751D
        push ax                         ; 369A  50
        mov ax,word ptr [si-63B2h]      ; 369B  8B844E9C
        cmp al,20h                      ; 369F  3C20
        je L36AC                        ; 36A1  7409
        scasw                           ; 36A3  AF
        pop ax                          ; 36A4  58
        jne L36BA                       ; 36A5  7513
        add si,4h                       ; 36A7  83C604
        jmp short L36BF                 ; 36AA  EB13
L36AC:
        inc di                          ; 36AC  47
        add si,2h                       ; 36AD  83C602
        scasb                           ; 36B0  AE
        pop ax                          ; 36B1  58
        je L36C2                        ; 36B2  740E
        stc                             ; 36B4  F9
        jmp short L36CB                 ; 36B5  EB14
L36B7:
        add di,2h                       ; 36B7  83C702
L36BA:
        loop L3697                      ; 36BA  E2DB
        stc                             ; 36BC  F9
        jmp short L36CB                 ; 36BD  EB0C
L36BF:
        sub bp,2h                       ; 36BF  83ED02
L36C2:
        sub bp,2h                       ; 36C2  83ED02
        mov ax,ds:[8BFBh]               ; 36C5  A1FB8B
        sub ax,cx                       ; 36C8  2BC1
        clc                             ; 36CA  F8
L36CB:
        ret                             ; 36CB  C3
L36CC:
        call L102A                      ; 36CC  E85BD9
        jb L36D6                        ; 36CF  7205
        mov al,86h                      ; 36D1  B086
        stc                             ; 36D3  F9
        jmp short L36E2                 ; 36D4  EB0C
L36D6:
        mov byte ptr ds:[8C01h],1h      ; 36D6  C606018C01
        mov al,byte ptr [bx+1h]         ; 36DB  8A4701
        mov ds:[8C02h],al               ; 36DE  A2028C
        clc                             ; 36E1  F8
L36E2:
        ret                             ; 36E2  C3
L36E3:
        push bx                         ; 36E3  53
        push dx                         ; 36E4  52
        mov ds:[8C16h],al               ; 36E5  A2168C
        mov word ptr ds:[8C17h],dx      ; 36E8  8916178C
        mov byte ptr ds:[8C1Fh],0h      ; 36EC  C6061F8C00
        call L102A                      ; 36F1  E836D9
        jae L36F9                       ; 36F4  7303
        jmp near ptr L379A              ; 36F6  E9A100
L36F9:
        mov word ptr ds:[8C19h],si      ; 36F9  8936198C
        call L37B4                      ; 36FD  E8B400
        jae L3705                       ; 3700  7303
        jmp near ptr L379D              ; 3702  E99800
L3705:
        mov ds:[8C0Ah],al               ; 3705  A20A8C
        mov byte ptr ds:[8C0Bh],ah      ; 3708  88260B8C
        mov byte ptr ds:[8C0Ch],bl      ; 370C  881E0C8C
        mov byte ptr ds:[8C0Dh],bh      ; 3710  883E0D8C
        mov word ptr ds:[8C0Eh],dx      ; 3714  89160E8C
        mov bx,word ptr ds:[8C17h]      ; 3718  8B1E178C
        and al,bl                       ; 371C  22C3
        je L378A                        ; 371E  746A
        cmp byte ptr ds:[8C16h],2h      ; 3720  803E168C02
        je L3735                        ; 3725  740E
        jcxz L372E                      ; 3727  E305
        call L102A                      ; 3729  E8FED8
        jae L3781                       ; 372C  7353
L372E:
        mov al,ds:[8C0Ah]               ; 372E  A00A8C
        xor ah,ah                       ; 3731  32E4
        jmp short L379D                 ; 3733  EB68
L3735:
        call L102A                      ; 3735  E8F2D8
        jb L379A                        ; 3738  7260
        cmp byte ptr [si-63B4h],2Ch     ; 373A  80BC4C9C2C
        jne L3786                       ; 373F  7545
        inc si                          ; 3741  46
        dec cx                          ; 3742  49
        jcxz L3785                      ; 3743  E340
        call L102A                      ; 3745  E8E2D8
        jb L379A                        ; 3748  7250
        mov word ptr ds:[8C1Bh],si      ; 374A  89361B8C
        call L37B4                      ; 374E  E86300
        jb L379D                        ; 3751  724A
        mov ds:[8C10h],al               ; 3753  A2108C
        mov byte ptr ds:[8C11h],ah      ; 3756  8826118C
        mov byte ptr ds:[8C12h],bl      ; 375A  881E128C
        mov byte ptr ds:[8C13h],bh      ; 375E  883E138C
        mov word ptr ds:[8C14h],dx      ; 3762  8916148C
        mov bx,word ptr ds:[8C17h]      ; 3766  8B1E178C
        and al,bh                       ; 376A  22C7
        je L3792                        ; 376C  7424
        jcxz L3775                      ; 376E  E305
        call L102A                      ; 3770  E8B7D8
        jae L3781                       ; 3773  730C
L3775:
        mov al,ds:[8C0Ah]               ; 3775  A00A8C
        mov ah,byte ptr ds:[8C10h]      ; 3778  8A26108C
        call L37A0                      ; 377C  E82100
        jmp short L379D                 ; 377F  EB1C
L3781:
        mov al,86h                      ; 3781  B086
        jmp short L379C                 ; 3783  EB17
L3785:
        dec si                          ; 3785  4E
L3786:
        mov al,82h                      ; 3786  B082
        jmp short L379C                 ; 3788  EB12
L378A:
        mov si,word ptr ds:[8C19h]      ; 378A  8B36198C
        mov al,0B2h                     ; 378E  B0B2
        jmp short L379C                 ; 3790  EB0A
L3792:
        mov si,word ptr ds:[8C1Bh]      ; 3792  8B361B8C
        mov al,0B2h                     ; 3796  B0B2
        jmp short L379C                 ; 3798  EB02
L379A:
        mov al,0B3h                     ; 379A  B0B3
L379C:
        stc                             ; 379C  F9
L379D:
        pop dx                          ; 379D  5A
        pop bx                          ; 379E  5B
        ret                             ; 379F  C3
L37A0:
        push ax                         ; 37A0  50
        mov al,ds:[8C0Bh]               ; 37A1  A00B8C
        xor al,byte ptr ds:[8C11h]      ; 37A4  3206118C
        cmp al,3h                       ; 37A8  3C03
        jb L37B0                        ; 37AA  7204
        or al,al                        ; 37AC  0AC0
        jmp short L37B2                 ; 37AE  EB02
L37B0:
        cmp al,al                       ; 37B0  3AC0
L37B2:
        pop ax                          ; 37B2  58
        ret                             ; 37B3  C3
L37B4:
        xor ax,ax                       ; 37B4  33C0
        xor bx,bx                       ; 37B6  33DB
        xor dx,dx                       ; 37B8  33D2
        cmp byte ptr [si-63B3h],2Fh     ; 37BA  80BC4D9C2F
        jne L37D5                       ; 37BF  7514
        call L39D3                      ; 37C1  E80F02
        jb L380E                        ; 37C4  7248
        call L102A                      ; 37C6  E861D8
        jb L380E                        ; 37C9  7243
        cmp word ptr [si-63B3h],3A53h   ; 37CB  81BC4D9C533A
        je L37DD                        ; 37D1  740A
        jmp short L37E2                 ; 37D3  EB0D
L37D5:
        cmp word ptr [si-63B3h],3A53h   ; 37D5  81BC4D9C533A
        jne L37E7                       ; 37DB  750A
L37DD:
        call L396D                      ; 37DD  E88D01
        jb L380E                        ; 37E0  722C
L37E2:
        call L3883                      ; 37E2  E89E00
        jmp short L3811                 ; 37E5  EB2A
L37E7:
        call L3812                      ; 37E7  E82800
        jb L37F9                        ; 37EA  720D
        call L100A                      ; 37EC  E81BD8
        call L100A                      ; 37EF  E818D8
        jae L3811                       ; 37F2  731D
        xor cx,cx                       ; 37F4  33C9
        clc                             ; 37F6  F8
        jmp short L3811                 ; 37F7  EB18
L37F9:
        cmp byte ptr [si-63B4h],5Bh     ; 37F9  80BC4C9C5B
        jne L3805                       ; 37FE  7505
        call L3883                      ; 3800  E88000
        jmp short L3811                 ; 3803  EB0C
L3805:
        call L386A                      ; 3805  E86200
        jae L3811                       ; 3808  7307
        mov al,0B2h                     ; 380A  B0B2
        jmp short L3811                 ; 380C  EB03
L380E:
        mov al,82h                      ; 380E  B082
        stc                             ; 3810  F9
L3811:
        ret                             ; 3811  C3
L3812:
        push cx                         ; 3812  51
        push di                         ; 3813  57
        push es                         ; 3814  06
        push ax                         ; 3815  50
        push ds                         ; 3816  1E
        pop es                          ; 3817  07
        lea di,ds:[0E0D4h]              ; 3818  8D3ED4E0
        mov ax,word ptr [si-63B4h]      ; 381C  8B844C9C
        mov cx,14h                      ; 3820  B91400
        cld                             ; 3823  FC
        repne scasw                     ; 3824  F2AF
        jne L3864                       ; 3826  753C
        mov al,14h                      ; 3828  B014
        sub al,cl                       ; 382A  2AC1
        dec al                          ; 382C  FEC8
        test al,10h                     ; 382E  A810
        jne L3853                       ; 3830  7521
        test al,8h                      ; 3832  A808
        jne L383D                       ; 3834  7507
        mov bl,al                       ; 3836  8AD8
        pop ax                          ; 3838  58
        mov ah,1h                       ; 3839  B401
        jmp short L3844                 ; 383B  EB07
L383D:
        and al,7h                       ; 383D  2407
        mov bl,al                       ; 383F  8AD8
        pop ax                          ; 3841  58
        mov ah,2h                       ; 3842  B402
L3844:
        or al,1h                        ; 3844  0C01
        mov bh,bl                       ; 3846  8AFB
        or bh,0C0h                      ; 3848  80CFC0
        or bl,bl                        ; 384B  0ADB
        jne L3860                       ; 384D  7511
        or al,2h                        ; 384F  0C02
        jmp short L3860                 ; 3851  EB0D
L3853:
        mov cl,3h                       ; 3853  B103
        and al,cl                       ; 3855  22C1
        shl al,cl                       ; 3857  D2E0
        mov bl,al                       ; 3859  8AD8
        pop ax                          ; 385B  58
        or al,4h                        ; 385C  0C04
        mov ah,2h                       ; 385E  B402
L3860:
        push ax                         ; 3860  50
        clc                             ; 3861  F8
        jmp short L3865                 ; 3862  EB01
L3864:
        stc                             ; 3864  F9
L3865:
        pop ax                          ; 3865  58
        pop es                          ; 3866  07
        pop di                          ; 3867  5F
        pop cx                          ; 3868  59
        ret                             ; 3869  C3
L386A:
        push di                         ; 386A  57
        push ax                         ; 386B  50
        call L1F4E                      ; 386C  E8DFE6
        jb L3880                        ; 386F  720F
        mov di,ax                       ; 3871  8BF8
        pop ax                          ; 3873  58
        or al,8h                        ; 3874  0C08
        mov ah,dl                       ; 3876  8AE2
        inc ah                          ; 3878  FEC4
        shr ah,1                        ; 387A  D0EC
        mov dx,di                       ; 387C  8BD7
        push ax                         ; 387E  50
        clc                             ; 387F  F8
L3880:
        pop ax                          ; 3880  58
        pop di                          ; 3881  5F
        ret                             ; 3882  C3
L3883:
        push di                         ; 3883  57
        push bp                         ; 3884  55
        push es                         ; 3885  06
        push dx                         ; 3886  52
        push bx                         ; 3887  53
        push ax                         ; 3888  50
        cmp byte ptr [si-63B4h],5Bh     ; 3889  80BC4C9C5B
        je L3893                        ; 388E  7403
        jmp near ptr L3963              ; 3890  E9D000
L3893:
        xor bx,bx                       ; 3893  33DB
        call L1001                      ; 3895  E869D7
        call L3A17                      ; 3898  E87C01
        jae L38A0                       ; 389B  7303
        jmp near ptr L3933              ; 389D  E99300
L38A0:
        call L100A                      ; 38A0  E867D7
        call L1001                      ; 38A3  E85BD7
        jae L38AB                       ; 38A6  7303
        jmp near ptr L3963              ; 38A8  E9B800
L38AB:
        mov al,byte ptr [si-63B4h]      ; 38AB  8A844C9C
        cmp al,2Bh                      ; 38AF  3C2B
        je L38C4                        ; 38B1  7411
        cmp al,2Dh                      ; 38B3  3C2D
        je L38F6                        ; 38B5  743F
        cmp bl,2h                       ; 38B7  80FB02
        jne L390C                       ; 38BA  7550
        mov dx,0h                       ; 38BC  BA0000
        or ah,1h                        ; 38BF  80CC01
        jmp short L3902                 ; 38C2  EB3E
L38C4:
        call L1001                      ; 38C4  E83AD7
        jae L38CC                       ; 38C7  7303
        jmp near ptr L3963              ; 38C9  E99700
L38CC:
        call L3A17                      ; 38CC  E84801
        jb L38EF                        ; 38CF  721E
        call L100A                      ; 38D1  E836D7
        call L1001                      ; 38D4  E82AD7
        jae L38DC                       ; 38D7  7303
        jmp near ptr L3963              ; 38D9  E98700
L38DC:
        mov al,byte ptr [si-63B4h]      ; 38DC  8A844C9C
        cmp al,2Bh                      ; 38E0  3C2B
        je L38EA                        ; 38E2  7406
        cmp al,2Dh                      ; 38E4  3C2D
        je L38F6                        ; 38E6  740E
        jmp short L390C                 ; 38E8  EB22
L38EA:
        call L1001                      ; 38EA  E814D7
        jb L3963                        ; 38ED  7274
L38EF:
        call L386A                      ; 38EF  E878FF
        jb L3963                        ; 38F2  726F
        jmp short L3902                 ; 38F4  EB0C
L38F6:
        call L1001                      ; 38F6  E808D7
        jb L3963                        ; 38F9  7268
        call L386A                      ; 38FB  E86CFF
        jb L3963                        ; 38FE  7263
        neg dx                          ; 3900  F7DA
L3902:
        mov di,dx                       ; 3902  8BFA
        xor al,al                       ; 3904  32C0
        shr ax,1                        ; 3906  D1E8
        shr ax,1                        ; 3908  D1E8
        mov bh,al                       ; 390A  8AF8
L390C:
        call L102A                      ; 390C  E81BD7
        jb L3963                        ; 390F  7252
        cmp byte ptr [si-63B4h],5Dh     ; 3911  80BC4C9C5D
        jne L3963                       ; 3916  754B
        pop ax                          ; 3918  58
        or al,20h                       ; 3919  0C20
        or ah,ah                        ; 391B  0AE4
        jne L3922                       ; 391D  7503
        or ah,3h                        ; 391F  80CC03
L3922:
        push ax                         ; 3922  50
        push bx                         ; 3923  53
        mov bh,0h                       ; 3924  B700
        mov al,byte ptr [bx+3A07h]      ; 3926  8A87073A
        pop bx                          ; 392A  5B
        or bh,al                        ; 392B  0AF8
        mov bl,0h                       ; 392D  B300
        mov bp,bx                       ; 392F  8BEB
        jmp short L3957                 ; 3931  EB24
L3933:
        call L386A                      ; 3933  E834FF
        jb L3963                        ; 3936  722B
        call L102A                      ; 3938  E8EFD6
        jb L3963                        ; 393B  7226
        cmp byte ptr [si-63B4h],5Dh     ; 393D  80BC4C9C5D
        jne L3963                       ; 3942  751F
        pop ax                          ; 3944  58
        or al,10h                       ; 3945  0C10
        or ah,ah                        ; 3947  0AE4
        jne L394E                       ; 3949  7503
        or ah,3h                        ; 394B  80CC03
L394E:
        push ax                         ; 394E  50
        mov di,dx                       ; 394F  8BFA
        mov bh,6h                       ; 3951  B706
        mov bl,0h                       ; 3953  B300
        mov bp,bx                       ; 3955  8BEB
L3957:
        inc si                          ; 3957  46
        dec cx                          ; 3958  49
        pop ax                          ; 3959  58
        pop bx                          ; 395A  5B
        pop dx                          ; 395B  5A
        mov bx,bp                       ; 395C  8BDD
        mov dx,di                       ; 395E  8BD7
        clc                             ; 3960  F8
        jmp short L3969                 ; 3961  EB06
L3963:
        pop ax                          ; 3963  58
        mov al,82h                      ; 3964  B082
        stc                             ; 3966  F9
        pop bx                          ; 3967  5B
        pop dx                          ; 3968  5A
L3969:
        pop es                          ; 3969  07
        pop bp                          ; 396A  5D
        pop di                          ; 396B  5F
        ret                             ; 396C  C3
L396D:
        cmp byte ptr ds:[8C1Fh],0h      ; 396D  803E1F8C00
        jne L39B0                       ; 3972  753C
        push ax                         ; 3974  50
        mov ax,word ptr [si-63B4h]      ; 3975  8B844C9C
        call L39B2                      ; 3979  E83600
        jb L3983                        ; 397C  7205
        or al,26h                       ; 397E  0C26
        mov ds:[8C1Fh],al               ; 3980  A21F8C
L3983:
        pop ax                          ; 3983  58
        jb L39B0                        ; 3984  722A
        call L100A                      ; 3986  E881D6
        call L100A                      ; 3989  E87ED6
        call L100A                      ; 398C  E87BD6
        jb L39B0                        ; 398F  721F
        call L102A                      ; 3991  E896D6
        jb L39B0                        ; 3994  721A
        cmp byte ptr [si-63B3h],2Fh     ; 3996  80BC4D9C2F
        jne L39A6                       ; 399B  7509
        or ah,ah                        ; 399D  0AE4
        jne L39B0                       ; 399F  750F
        call L39D3                      ; 39A1  E82F00
        jb L39B0                        ; 39A4  720A
L39A6:
        cmp byte ptr [si-63B4h],5Bh     ; 39A6  80BC4C9C5B
        jne L39B0                       ; 39AB  7503
        clc                             ; 39AD  F8
        jmp short L39B1                 ; 39AE  EB01
L39B0:
        stc                             ; 39B0  F9
L39B1:
        ret                             ; 39B1  C3
L39B2:
        push cx                         ; 39B2  51
        xor cx,cx                       ; 39B3  33C9
        cmp al,45h                      ; 39B5  3C45
        je L39CB                        ; 39B7  7412
        inc cx                          ; 39B9  41
        cmp al,43h                      ; 39BA  3C43
        je L39CB                        ; 39BC  740D
        inc cx                          ; 39BE  41
        cmp al,53h                      ; 39BF  3C53
        je L39CB                        ; 39C1  7408
        inc cx                          ; 39C3  41
        cmp al,44h                      ; 39C4  3C44
        je L39CB                        ; 39C6  7403
        stc                             ; 39C8  F9
        jmp short L39D1                 ; 39C9  EB06
L39CB:
        mov ax,cx                       ; 39CB  8BC1
        mov cl,3h                       ; 39CD  B103
        shl al,cl                       ; 39CF  D2E0
L39D1:
        pop cx                          ; 39D1  59
        ret                             ; 39D2  C3
L39D3:
        cmp byte ptr [si-63B3h],2Fh     ; 39D3  80BC4D9C2F
        je L39DD                        ; 39D8  7403
        clc                             ; 39DA  F8
        jmp short L39FA                 ; 39DB  EB1D
L39DD:
        cmp byte ptr [si-63B4h],57h     ; 39DD  80BC4C9C57
        jne L39E8                       ; 39E2  7504
        mov ah,2h                       ; 39E4  B402
        jmp short L39F4                 ; 39E6  EB0C
L39E8:
        cmp byte ptr [si-63B4h],42h     ; 39E8  80BC4C9C42
        je L39F2                        ; 39ED  7403
        stc                             ; 39EF  F9
        jmp short L39FA                 ; 39F0  EB08
L39F2:
        mov ah,1h                       ; 39F2  B401
L39F4:
        call L100A                      ; 39F4  E813D6
        call L100A                      ; 39F7  E810D6
L39FA:
        ret                             ; 39FA  C3

        db      42h,58h,1h,42h,50h,2h,44h,49h,4h,53h,49h,8h,0FFh,7h,6h,0FFh                ; 39FB
        db      5h,1h,3h,0FFh,4h,0h,2h,0FFh,0FFh,0FFh,0FFh,0FFh                ; 3A0B
L3A17:
        push ax                         ; 3A17  50
        push cx                         ; 3A18  51
        push di                         ; 3A19  57
        push es                         ; 3A1A  06
        push cs                         ; 3A1B  0E
        pop es                          ; 3A1C  07
        lea di,ds:[39FBh]               ; 3A1D  8D3EFB39
        mov cx,4h                       ; 3A21  B90400
        cld                             ; 3A24  FC
        mov ax,word ptr [si-63B4h]      ; 3A25  8B844C9C
L3A29:
        scasw                           ; 3A29  AF
        je L3A31                        ; 3A2A  7405
        inc di                          ; 3A2C  47
        loop L3A29                      ; 3A2D  E2FA
        jmp short L3A4C                 ; 3A2F  EB1B
L3A31:
        mov al,byte ptr es:[di]         ; 3A31  268A05
        push ax                         ; 3A34  50
        xor al,bl                       ; 3A35  32C3
        pop ax                          ; 3A37  58
        je L3A4C                        ; 3A38  7412
        mov ah,0h                       ; 3A3A  B400
        or al,bl                        ; 3A3C  0AC3
        mov di,ax                       ; 3A3E  8BF8
        cmp byte ptr [di+3A07h],0FFh    ; 3A40  80BD073AFF
        je L3A4C                        ; 3A45  7405
        mov bl,al                       ; 3A47  8AD8
        clc                             ; 3A49  F8
        jmp short L3A4D                 ; 3A4A  EB01
L3A4C:
        stc                             ; 3A4C  F9
L3A4D:
        pop es                          ; 3A4D  07
        pop di                          ; 3A4E  5F
        pop cx                          ; 3A4F  59
        pop ax                          ; 3A50  58
        ret                             ; 3A51  C3
L3A52:
        test al,1h                      ; 3A52  A801
        je L3A5F                        ; 3A54  7409
        or byte ptr [di],ah             ; 3A56  0825
        inc di                          ; 3A58  47
        inc byte ptr ds:[8C01h]         ; 3A59  FE06018C
        jmp short L3AAD                 ; 3A5D  EB4E
L3A5F:
        cmp al,10h                      ; 3A5F  3C10
        jne L3A76                       ; 3A61  7513
        or byte ptr [di],6h             ; 3A63  800D06
        mov byte ptr [di+1h],dl         ; 3A66  885501
        mov byte ptr [di+2h],dh         ; 3A69  887502
        add di,3h                       ; 3A6C  83C703
        add byte ptr ds:[8C01h],3h      ; 3A6F  8006018C03
        jmp short L3AAD                 ; 3A74  EB37
L3A76:
        cmp al,20h                      ; 3A76  3C20
        jne L3AA8                       ; 3A78  752E
        or byte ptr [di],ah             ; 3A7A  0825
        inc di                          ; 3A7C  47
        and ah,0C0h                     ; 3A7D  80E4C0
        jne L3A88                       ; 3A80  7506
        inc byte ptr ds:[8C01h]         ; 3A82  FE06018C
        jmp short L3AAD                 ; 3A86  EB25
L3A88:
        cmp ah,40h                      ; 3A88  80FC40
        jne L3A97                       ; 3A8B  750A
        mov byte ptr [di],dl            ; 3A8D  8815
        inc di                          ; 3A8F  47
        add byte ptr ds:[8C01h],2h      ; 3A90  8006018C02
        jmp short L3AAD                 ; 3A95  EB16
L3A97:
        cmp ah,80h                      ; 3A97  80FC80
        jne L3AAD                       ; 3A9A  7511
        mov word ptr [di],dx            ; 3A9C  8915
        add di,2h                       ; 3A9E  83C702
        add byte ptr ds:[8C01h],3h      ; 3AA1  8006018C03
        jmp short L3AAD                 ; 3AA6  EB05
L3AA8:
        stc                             ; 3AA8  F9
        mov al,0B2h                     ; 3AA9  B0B2
        jmp short L3AAE                 ; 3AAB  EB01
L3AAD:
        clc                             ; 3AAD  F8
L3AAE:
        ret                             ; 3AAE  C3
L3AAF:
        push dx                         ; 3AAF  52
        mov dx,word ptr ds:[9ED5h]      ; 3AB0  8B16D59E
        add dx,2h                       ; 3AB4  83C202
        cmp ax,dx                       ; 3AB7  3BC2
        jb L3AC5                        ; 3AB9  720A
        sub ax,dx                       ; 3ABB  2BC2
        cmp ax,80h                      ; 3ABD  3D8000
        jb L3AD4                        ; 3AC0  7212
        stc                             ; 3AC2  F9
        jmp short L3AD5                 ; 3AC3  EB10
L3AC5:
        sub dx,ax                       ; 3AC5  2BD0
        cmp dx,81h                      ; 3AC7  81FA8100
        jb L3AD0                        ; 3ACB  7203
        stc                             ; 3ACD  F9
        jmp short L3AD5                 ; 3ACE  EB05
L3AD0:
        mov ax,dx                       ; 3AD0  8BC2
        neg ax                          ; 3AD2  F7D8
L3AD4:
        clc                             ; 3AD4  F8
L3AD5:
        pop dx                          ; 3AD5  5A
        ret                             ; 3AD6  C3
L3AD7:
        mov al,ds:[8C0Bh]               ; 3AD7  A00B8C
        and al,byte ptr ds:[8C11h]      ; 3ADA  2206118C
        je L3B3E                        ; 3ADE  745E
        cmp byte ptr ds:[8C0Bh],2h      ; 3AE0  803E0B8C02
        je L3AEE                        ; 3AE5  7407
        cmp byte ptr ds:[8C11h],2h      ; 3AE7  803E118C02
        jne L3AF1                       ; 3AEC  7503
L3AEE:
        or byte ptr [di],1h             ; 3AEE  800D01
L3AF1:
        inc di                          ; 3AF1  47
        test byte ptr ds:[8C0Ah],1h     ; 3AF2  F6060A8C01
        je L3B14                        ; 3AF7  741B
        mov al,ds:[8C0Ch]               ; 3AF9  A00C8C
        mov cl,3h                       ; 3AFC  B103
        shl al,cl                       ; 3AFE  D2E0
L3B00:
        mov byte ptr [di],al            ; 3B00  8805
        mov al,ds:[8C10h]               ; 3B02  A0108C
        mov ah,byte ptr ds:[8C13h]      ; 3B05  8A26138C
        mov dx,word ptr ds:[8C14h]      ; 3B09  8B16148C
        call L3A52                      ; 3B0D  E842FF
        jb L3B40                        ; 3B10  722E
        jmp short L3B43                 ; 3B12  EB2F
L3B14:
        test byte ptr ds:[8C10h],1h     ; 3B14  F606108C01
        je L3B36                        ; 3B19  741B
        mov al,ds:[8C12h]               ; 3B1B  A0128C
        mov cl,3h                       ; 3B1E  B103
        shl al,cl                       ; 3B20  D2E0
        mov byte ptr [di],al            ; 3B22  8805
        mov al,ds:[8C0Ah]               ; 3B24  A00A8C
        mov ah,byte ptr ds:[8C0Dh]      ; 3B27  8A260D8C
        mov dx,word ptr ds:[8C0Eh]      ; 3B2B  8B160E8C
        call L3A52                      ; 3B2F  E820FF
        jb L3B40                        ; 3B32  720C
        jmp short L3B43                 ; 3B34  EB0D
L3B36:
        mov si,word ptr ds:[8C1Bh]      ; 3B36  8B361B8C
        mov al,0B2h                     ; 3B3A  B0B2
        jmp short L3B40                 ; 3B3C  EB02
L3B3E:
        mov al,9Eh                      ; 3B3E  B09E
L3B40:
        stc                             ; 3B40  F9
        jmp short L3B44                 ; 3B41  EB01
L3B43:
        clc                             ; 3B43  F8
L3B44:
        ret                             ; 3B44  C3
L3B45:
        mov al,byte ptr [bx+3h]         ; 3B45  8A4703
        mov byte ptr [di],al            ; 3B48  8805
        mov byte ptr ds:[8C01h],5h      ; 3B4A  C606018C05
        inc di                          ; 3B4F  47
        call L1F4E                      ; 3B50  E8FBE3
        jb L3B64                        ; 3B53  720F
        mov word ptr [di+2h],ax         ; 3B55  894502
        call L102A                      ; 3B58  E8CFD4
        jb L3B77                        ; 3B5B  721A
        cmp byte ptr [si-63B4h],3Ah     ; 3B5D  80BC4C9C3A
        je L3B68                        ; 3B62  7404
L3B64:
        mov al,82h                      ; 3B64  B082
        jmp short L3B79                 ; 3B66  EB11
L3B68:
        call L1001                      ; 3B68  E896D4
        jb L3B77                        ; 3B6B  720A
        call L1F4E                      ; 3B6D  E8DEE3
        jb L3B7A                        ; 3B70  7208
        mov word ptr [di],ax            ; 3B72  8905
        clc                             ; 3B74  F8
        jmp short L3B7A                 ; 3B75  EB03
L3B77:
        mov al,0B3h                     ; 3B77  B0B3
L3B79:
        stc                             ; 3B79  F9
L3B7A:
        ret                             ; 3B7A  C3
L3B7B:
        test al,1h                      ; 3B7B  A801
        je L3BAF                        ; 3B7D  7430
        test ah,8h                      ; 3B7F  F6C408
        je L3BAF                        ; 3B82  742B
        mov al,ds:[8C0Ch]               ; 3B84  A00C8C
        mov ah,byte ptr ds:[8C0Bh]      ; 3B87  8A260B8C
        and ah,2h                       ; 3B8B  80E402
        shl ah,1                        ; 3B8E  D0E4
        shl ah,1                        ; 3B90  D0E4
        or al,ah                        ; 3B92  0AC4
        or al,byte ptr [bx+3h]          ; 3B94  0A4703
        mov byte ptr [di],al            ; 3B97  8805
        mov dx,word ptr ds:[8C14h]      ; 3B99  8B16148C
        mov word ptr [di+1h],dx         ; 3B9D  895501
        mov byte ptr ds:[8C01h],2h      ; 3BA0  C606018C02
        or ah,ah                        ; 3BA5  0AE4
        je L3BB2                        ; 3BA7  7409
        inc byte ptr ds:[8C01h]         ; 3BA9  FE06018C
        jmp short L3BB2                 ; 3BAD  EB03
L3BAF:
        stc                             ; 3BAF  F9
        jmp short L3BB3                 ; 3BB0  EB01
L3BB2:
        clc                             ; 3BB2  F8
L3BB3:
        ret                             ; 3BB3  C3
L3BB4:
        test al,2h                      ; 3BB4  A802
        je L3BCA                        ; 3BB6  7412
        test ah,10h                     ; 3BB8  F6C410
        je L3BEF                        ; 3BBB  7432
        mov al,byte ptr [bx+4h]         ; 3BBD  8A4704
        mov ah,byte ptr ds:[8C0Bh]      ; 3BC0  8A260B8C
        mov dx,word ptr ds:[8C14h]      ; 3BC4  8B16148C
        jmp short L3BDE                 ; 3BC8  EB14
L3BCA:
        test ah,2h                      ; 3BCA  F6C402
        je L3BEF                        ; 3BCD  7420
        test al,10h                     ; 3BCF  A810
        je L3BEF                        ; 3BD1  741C
        mov al,byte ptr [bx+5h]         ; 3BD3  8A4705
        mov ah,byte ptr ds:[8C11h]      ; 3BD6  8A26118C
        mov dx,word ptr ds:[8C0Eh]      ; 3BDA  8B160E8C
L3BDE:
        shr ah,1                        ; 3BDE  D0EC
        or al,ah                        ; 3BE0  0AC4
        mov byte ptr [di],al            ; 3BE2  8805
        mov word ptr [di+1h],dx         ; 3BE4  895501
        mov byte ptr ds:[8C01h],3h      ; 3BE7  C606018C03
        clc                             ; 3BEC  F8
        jmp short L3BF0                 ; 3BED  EB01
L3BEF:
        stc                             ; 3BEF  F9
L3BF0:
        ret                             ; 3BF0  C3
L3BF1:
        test al,4h                      ; 3BF1  A804
        jne L3C10                       ; 3BF3  751B
        test ah,4h                      ; 3BF5  F6C404
        je L3C3B                        ; 3BF8  7441
        mov al,byte ptr [bx+7h]         ; 3BFA  8A4707
        mov bl,al                       ; 3BFD  8AD8
        mov bh,byte ptr ds:[8C12h]      ; 3BFF  8A3E128C
        mov al,ds:[8C0Ah]               ; 3C03  A00A8C
        mov ah,byte ptr ds:[8C0Dh]      ; 3C06  8A260D8C
        mov dx,word ptr ds:[8C0Eh]      ; 3C0A  8B160E8C
        jmp short L3C24                 ; 3C0E  EB14
L3C10:
        mov al,byte ptr [bx+6h]         ; 3C10  8A4706
        mov bl,al                       ; 3C13  8AD8
        mov bh,byte ptr ds:[8C0Ch]      ; 3C15  8A3E0C8C
        mov al,ds:[8C10h]               ; 3C19  A0108C
        mov ah,byte ptr ds:[8C13h]      ; 3C1C  8A26138C
        mov dx,word ptr ds:[8C14h]      ; 3C20  8B16148C
L3C24:
        call L37A0                      ; 3C24  E879FB
        jne L3C3A                       ; 3C27  7511
        mov word ptr [di],bx            ; 3C29  891D
        inc di                          ; 3C2B  47
        mov byte ptr ds:[8C01h],1h      ; 3C2C  C606018C01
        call L3A52                      ; 3C31  E81EFE
        jb L3C3B                        ; 3C34  7205
        or al,1h                        ; 3C36  0C01
        jmp short L3C3B                 ; 3C38  EB01
L3C3A:
        stc                             ; 3C3A  F9
L3C3B:
        ret                             ; 3C3B  C3
L3C3C:
        test ah,8h                      ; 3C3C  F6C408
        jne L3CB3                       ; 3C3F  7572
        test al,1h                      ; 3C41  A801
        je L3C86                        ; 3C43  7441
        mov al,ds:[8C0Bh]               ; 3C45  A00B8C
        test ah,1h                      ; 3C48  F6C401
        je L3C6D                        ; 3C4B  7420
        cmp al,byte ptr ds:[8C11h]      ; 3C4D  3A06118C
        je L3C56                        ; 3C51  7403
        jmp near ptr L3CF0              ; 3C53  E99A00
L3C56:
        shr al,1                        ; 3C56  D0E8
        or al,byte ptr [bx]             ; 3C58  0A07
        mov ah,byte ptr ds:[8C12h]      ; 3C5A  8A26128C
        mov word ptr [di],ax            ; 3C5E  8905
        mov al,ds:[8C0Ah]               ; 3C60  A00A8C
        mov ah,byte ptr ds:[8C0Dh]      ; 3C63  8A260D8C
        mov dx,word ptr ds:[8C0Eh]      ; 3C67  8B160E8C
        jmp short L3CA2                 ; 3C6B  EB35
L3C6D:
        shr al,1                        ; 3C6D  D0E8
        or al,2h                        ; 3C6F  0C02
        or al,byte ptr [bx]             ; 3C71  0A07
        mov ah,byte ptr ds:[8C0Ch]      ; 3C73  8A260C8C
        mov word ptr [di],ax            ; 3C77  8905
        mov al,ds:[8C10h]               ; 3C79  A0108C
        mov ah,byte ptr ds:[8C13h]      ; 3C7C  8A26138C
        mov dx,word ptr ds:[8C14h]      ; 3C80  8B16148C
        jmp short L3CA2                 ; 3C84  EB1C
L3C86:
        mov al,ds:[8C11h]               ; 3C86  A0118C
        cmp al,3h                       ; 3C89  3C03
        je L3CF0                        ; 3C8B  7463
        shr al,1                        ; 3C8D  D0E8
        or al,byte ptr [bx]             ; 3C8F  0A07
        mov ah,byte ptr ds:[8C12h]      ; 3C91  8A26128C
        mov word ptr [di],ax            ; 3C95  8905
        mov al,ds:[8C0Ah]               ; 3C97  A00A8C
        mov ah,byte ptr ds:[8C0Dh]      ; 3C9A  8A260D8C
        mov dx,word ptr ds:[8C0Eh]      ; 3C9E  8B160E8C
L3CA2:
        mov byte ptr ds:[8C01h],1h      ; 3CA2  C606018C01
        inc di                          ; 3CA7  47
        mov cl,3h                       ; 3CA8  B103
        shl byte ptr [di],cl            ; 3CAA  D225
        call L3A52                      ; 3CAC  E8A3FD
        jb L3CF6                        ; 3CAF  7245
        jmp short L3CF9                 ; 3CB1  EB46
L3CB3:
        test al,4h                      ; 3CB3  A804
        jne L3CF0                       ; 3CB5  7539
        mov dx,word ptr [bx+1h]         ; 3CB7  8B5701
        mov ah,byte ptr ds:[8C11h]      ; 3CBA  8A26118C
        shr ah,1                        ; 3CBE  D0EC
        or dl,ah                        ; 3CC0  0AD4
        mov word ptr [di],dx            ; 3CC2  8915
        inc di                          ; 3CC4  47
        mov byte ptr ds:[8C01h],1h      ; 3CC5  C606018C01
        mov al,ds:[8C0Ah]               ; 3CCA  A00A8C
        mov ah,byte ptr ds:[8C0Dh]      ; 3CCD  8A260D8C
        mov dx,word ptr ds:[8C0Eh]      ; 3CD1  8B160E8C
        call L3A52                      ; 3CD5  E87AFD
        jb L3CF6                        ; 3CD8  721C
        mov ax,ds:[8C14h]               ; 3CDA  A1148C
        mov word ptr [di],ax            ; 3CDD  8905
        inc byte ptr ds:[8C01h]         ; 3CDF  FE06018C
        cmp byte ptr ds:[8C11h],2h      ; 3CE3  803E118C02
        jne L3CF9                       ; 3CE8  750F
        inc byte ptr ds:[8C01h]         ; 3CEA  FE06018C
        jmp short L3CF9                 ; 3CEE  EB09
L3CF0:
        mov si,word ptr ds:[8C1Bh]      ; 3CF0  8B361B8C
        mov al,0B2h                     ; 3CF4  B0B2
L3CF6:
        stc                             ; 3CF6  F9
        jmp short L3CFA                 ; 3CF7  EB01
L3CF9:
        clc                             ; 3CF9  F8
L3CFA:
        ret                             ; 3CFA  C3
L3CFB:
        test al,2h                      ; 3CFB  A802
        je L3D25                        ; 3CFD  7426
        test ah,8h                      ; 3CFF  F6C408
        je L3D25                        ; 3D02  7421
        mov al,byte ptr [bx+3h]         ; 3D04  8A4703
        mov byte ptr ds:[8C01h],2h      ; 3D07  C606018C02
        cmp byte ptr ds:[8C0Bh],1h      ; 3D0C  803E0B8C01
        je L3D19                        ; 3D11  7406
        or al,1h                        ; 3D13  0C01
        inc byte ptr ds:[8C01h]         ; 3D15  FE06018C
L3D19:
        mov byte ptr [di],al            ; 3D19  8805
        mov dx,word ptr ds:[8C14h]      ; 3D1B  8B16148C
        mov word ptr [di+1h],dx         ; 3D1F  895501
        clc                             ; 3D22  F8
        jmp short L3D26                 ; 3D23  EB01
L3D25:
        stc                             ; 3D25  F9
L3D26:
        ret                             ; 3D26  C3
L3D27:
        test byte ptr ds:[8C10h],8h     ; 3D27  F606108C08
        je L3D51                        ; 3D2C  7423
        test byte ptr ds:[8C02h],1h     ; 3D2E  F606028C01
        je L3D51                        ; 3D33  741C
        mov ax,ds:[8C14h]               ; 3D35  A1148C
        test al,80h                     ; 3D38  A880
        je L3D43                        ; 3D3A  7407
        cmp ah,0FFh                     ; 3D3C  80FCFF
        jne L3D51                       ; 3D3F  7510
        jmp short L3D48                 ; 3D41  EB05
L3D43:
        cmp ah,0h                       ; 3D43  80FC00
        jne L3D51                       ; 3D46  7509
L3D48:
        or byte ptr ds:[8C02h],2h       ; 3D48  800E028C02
        dec byte ptr ds:[8C01h]         ; 3D4D  FE0E018C
L3D51:
        clc                             ; 3D51  F8
        ret                             ; 3D52  C3
L3D53:
        test ah,8h                      ; 3D53  F6C408
        je L3D75                        ; 3D56  741D
        push ax                         ; 3D58  50
        mov al,ds:[8C0Bh]               ; 3D59  A00B8C
        cmp al,3h                       ; 3D5C  3C03
        jne L3D69                       ; 3D5E  7509
        mov al,ds:[8C11h]               ; 3D60  A0118C
        mov ds:[8C0Bh],al               ; 3D63  A20B8C
        clc                             ; 3D66  F8
        jmp short L3D74                 ; 3D67  EB0B
L3D69:
        cmp al,byte ptr ds:[8C11h]      ; 3D69  3A06118C
        jbe L3D74                       ; 3D6D  7605
        mov byte ptr ds:[8C11h],2h      ; 3D6F  C606118C02
L3D74:
        pop ax                          ; 3D74  58
L3D75:
        ret                             ; 3D75  C3
L3D76:
        push ax                         ; 3D76  50
        mov ax,word ptr [si-63B3h]      ; 3D77  8B844D9C
        and ax,0DFDFh                   ; 3D7B  25DFDF
        cmp ax,5241h                    ; 3D7E  3D4152
        jne L3D8A                       ; 3D81  7507
        cmp byte ptr [si-63B4h],46h     ; 3D83  80BC4C9C46
        je L3D8B                        ; 3D88  7401
L3D8A:
        stc                             ; 3D8A  F9
L3D8B:
        pop ax                          ; 3D8B  58
        ret                             ; 3D8C  C3
L3D8D:
        mov al,byte ptr [si-63B3h]      ; 3D8D  8A844D9C
        cmp al,4Ch                      ; 3D91  3C4C
        jne L3D9A                       ; 3D93  7505
        call L3E4D                      ; 3D95  E8B500
        jmp short L3E01                 ; 3D98  EB67
L3D9A:
        cmp al,57h                      ; 3D9A  3C57
        jne L3DA3                       ; 3D9C  7505
        call L3E02                      ; 3D9E  E86100
        jmp short L3E01                 ; 3DA1  EB5E
L3DA3:
        cmp al,54h                      ; 3DA3  3C54
        jne L3DC3                       ; 3DA5  751C
        add si,2h                       ; 3DA7  83C602
        sub cx,2h                       ; 3DAA  83E902
        call L102A                      ; 3DAD  E87AD2
        jb L3DB6                        ; 3DB0  7204
        mov al,86h                      ; 3DB2  B086
        jmp short L3DF6                 ; 3DB4  EB40
L3DB6:
        mov byte ptr ds:[9CA7h],2h      ; 3DB6  C606A79C02
        mov word ptr ds:[9D87h],0h      ; 3DBB  C706879D0000
        jmp short L3E00                 ; 3DC1  EB3D
L3DC3:
        cmp al,58h                      ; 3DC3  3C58
        jne L3DF4                       ; 3DC5  752D
        add si,2h                       ; 3DC7  83C602
        sub cx,2h                       ; 3DCA  83E902
        call L102A                      ; 3DCD  E85AD2
        jb L3DDD                        ; 3DD0  720B
        sub si,2h                       ; 3DD2  83EE02
        add cx,2h                       ; 3DD5  83C102
        call L3E4D                      ; 3DD8  E87200
        jb L3E01                        ; 3DDB  7224
L3DDD:
        mov ax,ds:[9D87h]               ; 3DDD  A1879D
        or ah,ah                        ; 3DE0  0AE4
        jne L3DE8                       ; 3DE2  7504
        mov al,0C5h                     ; 3DE4  B0C5
        jmp short L3DF6                 ; 3DE6  EB0E
L3DE8:
        xor al,al                       ; 3DE8  32C0
        mov ds:[9D87h],ax               ; 3DEA  A3879D
        or byte ptr ds:[9CA7h],1h       ; 3DED  800EA79C01
        jmp short L3E00                 ; 3DF2  EB0C
L3DF4:
        mov al,0FEh                     ; 3DF4  B0FE
L3DF6:
        mov ds:[9CA1h],al               ; 3DF6  A2A19C
        mov word ptr ds:[9CA4h],si      ; 3DF9  8936A49C
        stc                             ; 3DFD  F9
        jmp short L3E01                 ; 3DFE  EB01
L3E00:
        clc                             ; 3E00  F8
L3E01:
        ret                             ; 3E01  C3
L3E02:
        inc si                          ; 3E02  46
        dec cx                          ; 3E03  49
        mov ax,ds:[9D87h]               ; 3E04  A1879D
        or ah,ah                        ; 3E07  0AE4
        jne L3E0F                       ; 3E09  7504
        mov al,0C5h                     ; 3E0B  B0C5
        jmp short L3E44                 ; 3E0D  EB35
L3E0F:
        mov al,1h                       ; 3E0F  B001
        call L6536                      ; 3E11  E82227
        jb L3E47                        ; 3E14  7231
        call L102A                      ; 3E16  E811D2
        jb L3E1F                        ; 3E19  7204
        mov al,86h                      ; 3E1B  B086
        jmp short L3E44                 ; 3E1D  EB25
L3E1F:
        call L20C1                      ; 3E1F  E89FE2
        mov byte ptr ds:[9CA1h],0E5h    ; 3E22  C606A19CE5
        call L10C6                      ; 3E27  E89CD2
        call L3EAF                      ; 3E2A  E88200
        mov ax,ds:[9D87h]               ; 3E2D  A1879D
        db      86h,0C4h                                ; 3E30  xchg   ah,al
        add al,2h                       ; 3E32  0402
        xor ah,ah                       ; 3E34  32E4
        mov ds:[9E3Dh],ax               ; 3E36  A33D9E
        call L6423                      ; 3E39  E8E725
        jb L3E4C                        ; 3E3C  720E
        call L1113                      ; 3E3E  E8D2D2
        clc                             ; 3E41  F8
        jmp short L3E4C                 ; 3E42  EB08
L3E44:
        mov ds:[9CA1h],al               ; 3E44  A2A19C
L3E47:
        mov word ptr ds:[9CA4h],si      ; 3E47  8936A49C
        stc                             ; 3E4B  F9
L3E4C:
        ret                             ; 3E4C  C3
L3E4D:
        inc si                          ; 3E4D  46
        dec cx                          ; 3E4E  49
        mov al,1h                       ; 3E4F  B001
        call L6536                      ; 3E51  E8E226
        jb L3EA4                        ; 3E54  724E
        call L102A                      ; 3E56  E8D1D1
        jb L3E5F                        ; 3E59  7204
        mov al,86h                      ; 3E5B  B086
        jmp short L3EA1                 ; 3E5D  EB42
L3E5F:
        call L20C1                      ; 3E5F  E85FE2
        mov byte ptr ds:[9CA1h],0E6h    ; 3E62  C606A19CE6
        call L10C6                      ; 3E67  E85CD2
        call L3EAF                      ; 3E6A  E84200
        mov word ptr ds:[9E3Dh],82h     ; 3E6D  C7063D9E8200
        mov byte ptr ds:[9E38h],2h      ; 3E73  C606389E02
        call L5F32                      ; 3E78  E8B720
        jb L3EA9                        ; 3E7B  722C
        cmp word ptr ds:[9D89h],584Bh   ; 3E7D  813E899D4B58
        je L3E8F                        ; 3E83  740A
        mov word ptr ds:[9D87h],0h      ; 3E85  C706879D0000
        mov al,0C7h                     ; 3E8B  B0C7
        jmp short L3EA1                 ; 3E8D  EB12
L3E8F:
        mov al,ds:[9E38h]               ; 3E8F  A0389E
        sub al,2h                       ; 3E92  2C02
        xor ah,ah                       ; 3E94  32E4
        db      86h,0E0h                                ; 3E96  xchg   al,ah
        mov ds:[9D87h],ax               ; 3E98  A3879D
        call L1113                      ; 3E9B  E875D2
        clc                             ; 3E9E  F8
        jmp short L3EA9                 ; 3E9F  EB08
L3EA1:
        mov ds:[9CA1h],al               ; 3EA1  A2A19C
L3EA4:
        mov word ptr ds:[9CA4h],si      ; 3EA4  8936A49C
        stc                             ; 3EA8  F9
L3EA9:
        mov byte ptr ds:[9E38h],0h      ; 3EA9  C606389E00
        ret                             ; 3EAE  C3
L3EAF:
        mov ax,ds                       ; 3EAF  8CD8
        mov ds:[9EB4h],ax               ; 3EB1  A3B49E
        lea ax,ds:[9D89h]               ; 3EB4  8D06899D
        mov ds:[9EB6h],ax               ; 3EB8  A3B69E
        mov word ptr ds:[9D89h],584Bh   ; 3EBB  C706899D4B58
        ret                             ; 3EC1  C3
L3EC2:
        push di                         ; 3EC2  57
        push es                         ; 3EC3  06
        mov byte ptr ds:[9FC7h],0h      ; 3EC4  C606C79F00
        test byte ptr ds:[9EF9h],2h     ; 3EC9  F606F99E02
        je L3ED5                        ; 3ECE  7405
        call L5A50                      ; 3ED0  E87D1B
        jmp short L3F04                 ; 3ED3  EB2F
L3ED5:
        call reset_iochk_nmi            ; 3ED5  E81603
        call L4559                      ; 3ED8  E87E06
        jae L3EF0                       ; 3EDB  7313
        mov byte ptr ds:[9CA1h],0AAh    ; 3EDD  C606A19CAA
        mov al,ds:[8C5Ch]               ; 3EE2  A05C8C
        sub al,6h                       ; 3EE5  2C06
        xor ah,ah                       ; 3EE7  32E4
        mov ds:[9CA4h],ax               ; 3EE9  A3A49C
        stc                             ; 3EEC  F9
        jmp near ptr L415B              ; 3EED  E96B02
L3EF0:
        push ax                         ; 3EF0  50
        mov byte ptr ds:[9CA1h],0ABh    ; 3EF1  C606A19CAB
        call L10C6                      ; 3EF6  E8CDD1
        call L5CCB                      ; 3EF9  E8CF1D
        call L5A50                      ; 3EFC  E8511B
        pop ax                          ; 3EFF  58
L3F00:
        or al,al                        ; 3F00  0AC0
        je L3F6B                        ; 3F02  7467
L3F04:
        cli                             ; 3F04  FA
        in al,21h                       ; 3F05  E421
        mov ds:[9F57h],al               ; 3F07  A2579F
        mov al,0FFh                     ; 3F0A  B0FF
        jmp short L3F0E                 ; 3F0C  EB00
L3F0E:
        out 21h,al                      ; 3F0E  E621
        or word ptr ds:[9F8Eh],100h     ; 3F10  810E8E9F0001
        mov es,word ptr ds:[9F70h]      ; 3F16  8E06709F
        mov si,word ptr ds:[9F84h]      ; 3F1A  8B36849F
        cmp byte ptr es:[si],9Ch        ; 3F1E  26803C9C
        jne L3F5C                       ; 3F22  7538
        and word ptr ds:[9F8Eh],0FEFFh  ; 3F24  81268E9FFFFE
        mov ax,ds:[9F8Eh]               ; 3F2A  A18E9F
        sub word ptr ds:[9F80h],2h      ; 3F2D  832E809F02
        mov es,word ptr ds:[9F82h]      ; 3F32  8E06829F
        mov si,word ptr ds:[9F80h]      ; 3F36  8B36809F
        mov word ptr es:[si],ax         ; 3F3A  268904
        inc word ptr ds:[9F84h]         ; 3F3D  FF06849F
        mov ds:[9F86h],ax               ; 3F41  A3869F
        mov ax,word ptr es:[si+2h]      ; 3F44  268B4402
        mov ds:[9F88h],ax               ; 3F48  A3889F
        mov ax,word ptr es:[si+4h]      ; 3F4B  268B4404
        mov ds:[9F8Ah],ax               ; 3F4F  A38A9F
        mov ax,word ptr es:[si+6h]      ; 3F52  268B4406
        mov ds:[9F8Ch],ax               ; 3F56  A38C9F
        jmp near ptr L408A              ; 3F59  E92E01
L3F5C:
        cmp byte ptr ds:[8C59h],0FCh    ; 3F5C  803E598CFC
        jne L3F6B                       ; 3F61  7508
        call L4163                      ; 3F63  E8FD01
        jae L3F6B                       ; 3F66  7303
        jmp near ptr L408A              ; 3F68  E91F01
L3F6B:
        cli                             ; 3F6B  FA
        xor al,al                       ; 3F6C  32C0
        cmp byte ptr ds:[8C59h],0FCh    ; 3F6E  803E598CFC
        je L3F79                        ; 3F73  7404
        out 0A0h,al                     ; 3F75  E6A0
        jmp short L3F7B                 ; 3F77  EB02
L3F79:
        out 70h,al                      ; 3F79  E670
L3F7B:
        mov word ptr ds:[9F5Ch],sp      ; 3F7B  89265C9F
        mov sp,9F6Ch                    ; 3F7F  BC6C9F
        inc sp                          ; 3F82  44
        inc sp                          ; 3F83  44
        pop si                          ; 3F84  5E
        inc sp                          ; 3F85  44
        inc sp                          ; 3F86  44
        pop bx                          ; 3F87  5B
        pop di                          ; 3F88  5F
        inc sp                          ; 3F89  44
        inc sp                          ; 3F8A  44
        pop cx                          ; 3F8B  59
        pop bp                          ; 3F8C  5D
        pop es                          ; 3F8D  07
        pop dx                          ; 3F8E  5A
        mov ss,word ptr ds:[9F82h]      ; 3F8F  8E16829F
        mov sp,word ptr ds:[9F80h]      ; 3F93  8B26809F
        mov ax,ds:[9F8Eh]               ; 3F97  A18E9F
        push ax                         ; 3F9A  50
        mov ax,ds:[9F70h]               ; 3F9B  A1709F
        push ax                         ; 3F9E  50
        mov ax,ds:[9F84h]               ; 3F9F  A1849F
        push ax                         ; 3FA2  50
        cmp byte ptr ds:[8C59h],0FCh    ; 3FA3  803E598CFC
        je L3FB0                        ; 3FA8  7406
        mov al,80h                      ; 3FAA  B080
        out 0A0h,al                     ; 3FAC  E6A0
        jmp short L3FB4                 ; 3FAE  EB04
L3FB0:
        mov al,2Dh                      ; 3FB0  B02D
        out 70h,al                      ; 3FB2  E670
L3FB4:
        or byte ptr ds:[9EF9h],1h       ; 3FB4  800EF99E01
        mov ax,ds:[9F76h]               ; 3FB9  A1769F
        mov ds,ax                       ; 3FBC  8ED8
        mov ax,cs:[9F6Ch]               ; 3FBE  2EA16C9F
        sti                             ; 3FC2  FB
        iret                            ; 3FC3  CF
int05_bound:
        push bp                         ; 3FC4  55
        push si                         ; 3FC5  56
        push es                         ; 3FC6  06
        mov bp,sp                       ; 3FC7  8BEC
        mov es,word ptr [bp+8h]         ; 3FC9  8E4608
        mov si,word ptr [bp+6h]         ; 3FCC  8B7606
        cmp byte ptr es:[si],62h        ; 3FCF  26803C62
        pop es                          ; 3FD3  07
        pop si                          ; 3FD4  5E
        pop bp                          ; 3FD5  5D
        je int06_07_286                 ; 3FD6  7421
        jmp dword ptr cs:[9F3Fh]        ; 3FD8  2EFF2E3F9F
int0D_286:
        push ax                         ; 3FDD  50
        mov al,0Bh                      ; 3FDE  B00B
        out 20h,al                      ; 3FE0  E620
        jmp short L3FE4                 ; 3FE2  EB00
L3FE4:
        nop                             ; 3FE4  90
        in al,20h                       ; 3FE5  E420
        test al,20h                     ; 3FE7  A820
        pop ax                          ; 3FE9  58
        je int06_07_286                 ; 3FEA  740D
        jmp dword ptr cs:[9F4Bh]        ; 3FEC  2EFF2E4B9F
int00_div:
        mov byte ptr cs:[9EF8h],89h     ; 3FF1  2EC606F89E89
        jmp short int01_step            ; 3FF7  EB0F
int06_07_286:
        mov byte ptr cs:[9EF8h],0E4h    ; 3FF9  2EC606F89EE4
        jmp short int01_step            ; 3FFF  EB07
int03_bp:
        db      87h,0ECh                                ; 4001  xchg   sp,bp
        dec word ptr [bp+0h]            ; 4003  FF4E00
        db      87h,0ECh                                ; 4006  xchg   sp,bp
int01_step:
        mov cs:[9F6Ch],ax               ; 4008  2EA36C9F
        mov ax,ds                       ; 400C  8CD8
        mov cs:[9F76h],ax               ; 400E  2EA3769F
        mov ax,cs                       ; 4012  8CC8
        mov ds,ax                       ; 4014  8ED8
        xor al,al                       ; 4016  32C0
        cmp byte ptr ds:[8C59h],0FCh    ; 4018  803E598CFC
        je L4023                        ; 401D  7404
        out 0A0h,al                     ; 401F  E6A0
        jmp short L4025                 ; 4021  EB02
L4023:
        out 70h,al                      ; 4023  E670
L4025:
        and byte ptr ds:[9EF9h],0FEh    ; 4025  8026F99EFE
        pop ax                          ; 402A  58
        mov ds:[9F84h],ax               ; 402B  A3849F
        mov ds:[9F60h],ax               ; 402E  A3609F
        pop ax                          ; 4031  58
        mov ds:[9F70h],ax               ; 4032  A3709F
        mov ds:[9F5Eh],ax               ; 4035  A35E9F
        pop ax                          ; 4038  58
        cmp byte ptr ds:[8C59h],0FCh    ; 4039  803E598CFC
        jne L4045                       ; 403E  7505
        and ax,7ED5h                    ; 4040  25D57E
        jmp short L4048                 ; 4043  EB03
L4045:
        and ax,0ED5h                    ; 4045  25D50E
L4048:
        mov ds:[9F8Eh],ax               ; 4048  A38E9F
        mov word ptr ds:[9F80h],sp      ; 404B  8926809F
        mov word ptr ds:[9F82h],ss      ; 404F  8C16829F
        pop ax                          ; 4053  58
        mov ds:[9F86h],ax               ; 4054  A3869F
        pop ax                          ; 4057  58
        mov ds:[9F88h],ax               ; 4058  A3889F
        pop ax                          ; 405B  58
        mov ds:[9F8Ah],ax               ; 405C  A38A9F
        pop ax                          ; 405F  58
        mov ds:[9F8Ch],ax               ; 4060  A38C9F
        mov ax,cs                       ; 4063  8CC8
        mov ss,ax                       ; 4065  8ED0
        mov sp,9F80h                    ; 4067  BC809F
        push dx                         ; 406A  52
        push es                         ; 406B  06
        push bp                         ; 406C  55
        push cx                         ; 406D  51
        dec sp                          ; 406E  4C
        dec sp                          ; 406F  4C
        push di                         ; 4070  57
        push bx                         ; 4071  53
        dec sp                          ; 4072  4C
        dec sp                          ; 4073  4C
        push si                         ; 4074  56
        mov sp,word ptr ds:[9F5Ch]      ; 4075  8B265C9F
        cmp byte ptr ds:[8C59h],0FCh    ; 4079  803E598CFC
        je L4086                        ; 407E  7406
        mov al,80h                      ; 4080  B080
        out 0A0h,al                     ; 4082  E6A0
        jmp short L408A                 ; 4084  EB04
L4086:
        mov al,2Dh                      ; 4086  B02D
        out 70h,al                      ; 4088  E670
L408A:
        sti                             ; 408A  FB
        test byte ptr ds:[9EF9h],2h     ; 408B  F606F99E02
        je L4097                        ; 4090  7405
        mov al,ds:[9F57h]               ; 4092  A0579F
        out 21h,al                      ; 4095  E621
L4097:
        mov al,ds:[9EF9h]               ; 4097  A0F99E
        test al,20h                     ; 409A  A820
        je L40A1                        ; 409C  7403
        call L82D0                      ; 409E  E82F42
L40A1:
        cmp byte ptr ds:[9EF8h],0h      ; 40A1  803EF89E00
        jne L40C9                       ; 40A6  7521
        test al,80h                     ; 40A8  A880
        jne L40C9                       ; 40AA  751D
        test byte ptr ds:[9EF7h],1h     ; 40AC  F606F79E01
        jne L40C9                       ; 40B1  7516
        test al,4h                      ; 40B3  A804
        je L40C9                        ; 40B5  7412
        call L46AE                      ; 40B7  E8F405
        jb L40C9                        ; 40BA  720D
        test byte ptr ds:[9EF9h],2h     ; 40BC  F606F99E02
        jne L40C6                       ; 40C1  7503
        jmp near ptr L3F6B              ; 40C3  E9A5FE
L40C6:
        jmp near ptr L3F04              ; 40C6  E93BFE
L40C9:
        call L4A0F                      ; 40C9  E84309
        call L5A7D                      ; 40CC  E8AE19
        mov es,word ptr ds:[8C65h]      ; 40CF  8E06658C
        call L4241                      ; 40D3  E86B01
        call L4308                      ; 40D6  E82F02
        mov ax,ds:[9F84h]               ; 40D9  A1849F
        mov ds:[9ED5h],ax               ; 40DC  A3D59E
        call L44BF                      ; 40DF  E8DD03
        call L1113                      ; 40E2  E82ED0
        test byte ptr ds:[9EF9h],80h    ; 40E5  F606F99E80
        je L40F0                        ; 40EA  7404
        mov ah,0h                       ; 40EC  B400
        int 16h                         ; 40EE  CD16
L40F0:
        cmp byte ptr ds:[9EF8h],0h      ; 40F0  803EF89E00
        je L4121                        ; 40F5  742A
        call L08B5                      ; 40F7  E8BBC7
        cmp byte ptr ds:[8C59h],0FCh    ; 40FA  803E598CFC
        je L4114                        ; 40FF  7413
        call L0D0B                      ; 4101  E807CC
        test byte ptr ds:[9EF9h],0Ah    ; 4104  F606F99E0A
        jne L410E                       ; 4109  7503
        call L0D0B                      ; 410B  E8FDCB
L410E:
        call L20A9                      ; 410E  E898DF
        call L1113                      ; 4111  E8FFCF
L4114:
        mov al,ds:[9EF8h]               ; 4114  A0F89E
        call L109E                      ; 4117  E884CF
        mov byte ptr ds:[9EF8h],0h      ; 411A  C606F89E00
        jmp short L414F                 ; 411F  EB2E
L4121:
        cmp byte ptr ds:[9FC7h],0h      ; 4121  803EC79F00
        je L4140                        ; 4126  7418
        call L08B5                      ; 4128  E88AC7
        mov al,8Fh                      ; 412B  B08F
        call L109E                      ; 412D  E86ECF
        lea di,ds:[0AE6Ch]              ; 4130  8D3E6CAE
        push ds                         ; 4134  1E
        pop es                          ; 4135  07
        mov al,20h                      ; 4136  B020
        mov cx,9h                       ; 4138  B90900
        cld                             ; 413B  FC
        rep stosb                       ; 413C  F3AA
        jmp short L414F                 ; 413E  EB0F
L4140:
        test byte ptr ds:[9EF9h],40h    ; 4140  F606F99E40
        je L414F                        ; 4145  7408
        call L08B5                      ; 4147  E86BC7
        mov al,0ACh                     ; 414A  B0AC
        call L109E                      ; 414C  E84FCF
L414F:
        test byte ptr ds:[9EF7h],1h     ; 414F  F606F79E01
        je L4159                        ; 4154  7403
        call reset_iochk_nmi            ; 4156  E89500
L4159:
        xor ax,ax                       ; 4159  33C0
L415B:
        mov byte ptr ds:[9EF9h],0h      ; 415B  C606F99E00
        pop es                          ; 4160  07
        pop di                          ; 4161  5F
        ret                             ; 4162  C3
L4163:
        push es                         ; 4163  06
        push si                         ; 4164  56
        mov es,word ptr ds:[9F70h]      ; 4165  8E06709F
        mov si,word ptr ds:[9F84h]      ; 4169  8B36849F
        cmp byte ptr es:[si],0CDh       ; 416D  26803CCD
        jne L41E9                       ; 4171  7576
        mov es,word ptr ds:[9F82h]      ; 4173  8E06829F
        mov si,word ptr ds:[9F80h]      ; 4177  8B36809F
        mov ax,word ptr es:[si]         ; 417B  268B04
        mov ds:[9F8Ch],ax               ; 417E  A38C9F
        sub si,2h                       ; 4181  83EE02
        and word ptr ds:[9F8Eh],0FEFFh  ; 4184  81268E9FFFFE
        mov ax,ds:[9F8Eh]               ; 418A  A18E9F
        mov word ptr es:[si],ax         ; 418D  268904
        mov ds:[9F8Ah],ax               ; 4190  A38A9F
        and word ptr ds:[9F8Eh],0FCFFh  ; 4193  81268E9FFFFC
        sub si,2h                       ; 4199  83EE02
        mov ax,ds:[9F70h]               ; 419C  A1709F
        mov word ptr es:[si],ax         ; 419F  268904
        mov ds:[9F88h],ax               ; 41A2  A3889F
        sub si,2h                       ; 41A5  83EE02
        mov ax,ds:[9F84h]               ; 41A8  A1849F
        add ax,2h                       ; 41AB  050200
        mov word ptr es:[si],ax         ; 41AE  268904
        mov ds:[9F86h],ax               ; 41B1  A3869F
        mov ds:[9F84h],ax               ; 41B4  A3849F
        mov word ptr ds:[9F80h],si      ; 41B7  8936809F
        mov es,word ptr ds:[9F70h]      ; 41BB  8E06709F
        mov si,word ptr ds:[9F84h]      ; 41BF  8B36849F
        dec si                          ; 41C3  4E
        mov al,byte ptr es:[si]         ; 41C4  268A04
        xor ah,ah                       ; 41C7  32E4
        shl ax,1                        ; 41C9  D1E0
        shl ax,1                        ; 41CB  D1E0
        mov si,ax                       ; 41CD  8BF0
        xor ax,ax                       ; 41CF  33C0
        mov es,ax                       ; 41D1  8EC0
        mov ax,word ptr es:[si]         ; 41D3  268B04
        mov ds:[9F84h],ax               ; 41D6  A3849F
        mov ds:[9F60h],ax               ; 41D9  A3609F
        mov ax,word ptr es:[si+2h]      ; 41DC  268B4402
        mov ds:[9F70h],ax               ; 41E0  A3709F
        mov ds:[9F5Eh],ax               ; 41E3  A35E9F
        stc                             ; 41E6  F9
        jmp short L41EB                 ; 41E7  EB02
L41E9:
        xor ax,ax                       ; 41E9  33C0
L41EB:
        pop si                          ; 41EB  5E
        pop es                          ; 41EC  07
        ret                             ; 41ED  C3
reset_iochk_nmi:
        push ax                         ; 41EE  50
        push cx                         ; 41EF  51
        cmp byte ptr cs:[8C59h],0FCh    ; 41F0  2E803E598CFC
        je L420C                        ; 41F6  7414
L41F8:
        mov cx,1000h                    ; 41F8  B90010
        call L4223                      ; 41FB  E82500
L41FE:
        in al,62h                       ; 41FE  E462
L4200:
        test al,40h                     ; 4200  A840
        jne L41F8                       ; 4202  75F4
        loop L41FE                      ; 4204  E2F8
        mov al,80h                      ; 4206  B080
        out 0A0h,al                     ; 4208  E6A0
        jmp short L421A                 ; 420A  EB0E
L420C:
        mov cx,3000h                    ; 420C  B90030
        call L4232                      ; 420F  E82000
L4212:
        in al,61h                       ; 4212  E461
        test al,40h                     ; 4214  A840
        jne L420C                       ; 4216  75F4
        loop L4212                      ; 4218  E2F8
L421A:
        mov byte ptr cs:[9EF7h],0h      ; 421A  2EC606F79E00
        pop cx                          ; 4220  59
        pop ax                          ; 4221  58
        ret                             ; 4222  C3
L4223:
        in al,61h                       ; 4223  E461
        and al,0DFh                     ; 4225  24DF
        mov ah,al                       ; 4227  8AE0
        or al,30h                       ; 4229  0C30
        out 61h,al                      ; 422B  E661
        mov al,ah                       ; 422D  8AC4
        out 61h,al                      ; 422F  E661
        ret                             ; 4231  C3
L4232:
        in al,61h                       ; 4232  E461
        or al,0Ch                       ; 4234  0C0C
        jmp short L4238                 ; 4236  EB00
L4238:
        out 61h,al                      ; 4238  E661
        and al,0F3h                     ; 423A  24F3
        jmp short L423E                 ; 423C  EB00
L423E:
        out 61h,al                      ; 423E  E661
        ret                             ; 4240  C3
L4241:
        push ax                         ; 4241  50
        push bx                         ; 4242  53
        push cx                         ; 4243  51
        push dx                         ; 4244  52
        push di                         ; 4245  57
        push si                         ; 4246  56
        call L42C6                      ; 4247  E87C00
        mov cx,4h                       ; 424A  B90400
        mov si,0h                       ; 424D  BE0000
        mov di,6h                       ; 4250  BF0600
L4253:
        push cx                         ; 4253  51
        push di                         ; 4254  57
        mov cx,3h                       ; 4255  B90300
L4258:
        call L42ED                      ; 4258  E89200
        add di,14h                      ; 425B  83C714
        loop L4258                      ; 425E  E2F8
        pop di                          ; 4260  5F
        pop cx                          ; 4261  59
        add di,0A0h                     ; 4262  81C7A000
        loop L4253                      ; 4266  E2EB
        mov di,42h                      ; 4268  BF4200
        call L42ED                      ; 426B  E87F00
        mov ax,ds:[9F6Ah]               ; 426E  A16A9F
        mov di,182h                     ; 4271  BF8201
        call L4474                      ; 4274  E8FD01
        mov ax,ds:[9F68h]               ; 4277  A1689F
        mov di,222h                     ; 427A  BF2202
        call L4474                      ; 427D  E8F401
        mov cx,4h                       ; 4280  B90400
        mov di,62h                      ; 4283  BF6200
L4286:
        call L42ED                      ; 4286  E86400
        add di,0A0h                     ; 4289  81C7A000
        loop L4286                      ; 428D  E2F7
        mov di,8Ah                      ; 428F  BF8A00
        call L42ED                      ; 4292  E85800
        sub si,2h                       ; 4295  83EE02
        mov di,27Eh                     ; 4298  BF7E02
        mov ax,ds:[9F8Eh]               ; 429B  A18E9F
        push ax                         ; 429E  50
        mov cx,4h                       ; 429F  B90400
L42A2:
        call L42FA                      ; 42A2  E85500
        shr al,1                        ; 42A5  D0E8
        shr al,1                        ; 42A7  D0E8
        loop L42A2                      ; 42A9  E2F7
        pop ax                          ; 42AB  58
        rol al,1                        ; 42AC  D0C0
        call L42FA                      ; 42AE  E84900
        mov al,ah                       ; 42B1  8AC4
        shr al,1                        ; 42B3  D0E8
        mov cx,3h                       ; 42B5  B90300
L42B8:
        call L42FA                      ; 42B8  E83F00
        shr al,1                        ; 42BB  D0E8
        loop L42B8                      ; 42BD  E2F9
        pop si                          ; 42BF  5E
        pop di                          ; 42C0  5F
        pop dx                          ; 42C1  5A
        pop cx                          ; 42C2  59
        pop bx                          ; 42C3  5B
        pop ax                          ; 42C4  58
        ret                             ; 42C5  C3
L42C6:
        cmp byte ptr ds:[0E114h],0h     ; 42C6  803E14E100
        jne L42EC                       ; 42CB  751F
        push di                         ; 42CD  57
        push si                         ; 42CE  56
        push ds                         ; 42CF  1E
        push es                         ; 42D0  06
        mov ax,ds                       ; 42D1  8CD8
        mov es,ax                       ; 42D3  8EC0
        lea di,ds:[9F86h]               ; 42D5  8D3E869F
        mov ax,ds:[9F82h]               ; 42D9  A1829F
        mov si,word ptr ds:[9F80h]      ; 42DC  8B36809F
        mov ds,ax                       ; 42E0  8ED8
        mov cx,8h                       ; 42E2  B90800
        cld                             ; 42E5  FC
        rep movsb                       ; 42E6  F3A4
        pop es                          ; 42E8  07
        pop ds                          ; 42E9  1F
        pop si                          ; 42EA  5E
        pop di                          ; 42EB  5F
L42EC:
        ret                             ; 42EC  C3
L42ED:
        push ax                         ; 42ED  50
        mov ax,word ptr [si-6094h]      ; 42EE  8B846C9F
        call L4474                      ; 42F2  E87F01
        add si,2h                       ; 42F5  83C602
        pop ax                          ; 42F8  58
        ret                             ; 42F9  C3
L42FA:
        push ax                         ; 42FA  50
        and al,1h                       ; 42FB  2401
        add al,30h                      ; 42FD  0430
        mov byte ptr [di-33B6h],al      ; 42FF  88854ACC
        sub di,6h                       ; 4303  83EF06
        pop ax                          ; 4306  58
        ret                             ; 4307  C3
L4308:
        push ax                         ; 4308  50
        push bx                         ; 4309  53
        push cx                         ; 430A  51
        push dx                         ; 430B  52
        push di                         ; 430C  57
        push si                         ; 430D  56
        push es                         ; 430E  06
        mov si,41Ch                     ; 430F  BE1C04
        mov cx,9h                       ; 4312  B90900
        call L43C8                      ; 4315  E8B000
        push bx                         ; 4318  53
        mov di,394h                     ; 4319  BF9403
        call L44A7                      ; 431C  E88801
        pop bx                          ; 431F  5B
        mov di,si                       ; 4320  8BFE
        add di,16h                      ; 4322  83C716
        mov cx,0Ah                      ; 4325  B90A00
L4328:
        push cx                         ; 4328  51
        cmp cx,0Ah                      ; 4329  83F90A
        je L433B                        ; 432C  740D
        mov di,si                       ; 432E  8BFE
        add di,6h                       ; 4330  83C706
        mov ax,bx                       ; 4333  8BC3
        call L4474                      ; 4335  E83C01
        add di,10h                      ; 4338  83C710
L433B:
        mov cx,8h                       ; 433B  B90800
L433E:
        call L4464                      ; 433E  E82301
        add di,6h                       ; 4341  83C706
        loop L433E                      ; 4344  E2F8
        add si,0A0h                     ; 4346  81C6A000
        pop cx                          ; 434A  59
        loop L4328                      ; 434B  E2DB
        mov si,0B40h                    ; 434D  BE400B
        mov cx,4h                       ; 4350  B90400
        call L43C8                      ; 4353  E87200
        push bx                         ; 4356  53
        mov di,0AB8h                    ; 4357  BFB80A
        call L44A7                      ; 435A  E84A01
        add di,4h                       ; 435D  83C704
        add bl,8h                       ; 4360  80C308
        call L44A7                      ; 4363  E84101
        pop bx                          ; 4366  5B
        mov di,si                       ; 4367  8BFE
        add di,16h                      ; 4369  83C716
        mov cx,5h                       ; 436C  B90500
L436F:
        push cx                         ; 436F  51
        cmp cx,5h                       ; 4370  83F905
        je L4382                        ; 4373  740D
        mov di,si                       ; 4375  8BFE
        add di,6h                       ; 4377  83C706
        mov ax,bx                       ; 437A  8BC3
        call L4474                      ; 437C  E8F500
        add di,10h                      ; 437F  83C710
L4382:
        mov cx,8h                       ; 4382  B90800
        push bx                         ; 4385  53
L4386:
        call L4464                      ; 4386  E8DB00
        add di,6h                       ; 4389  83C706
        loop L4386                      ; 438C  E2F8
        add di,4h                       ; 438E  83C704
        mov cx,8h                       ; 4391  B90800
L4394:
        call L4464                      ; 4394  E8CD00
        add di,6h                       ; 4397  83C706
        loop L4394                      ; 439A  E2F8
        pop bx                          ; 439C  5B
        add di,2h                       ; 439D  83C702
        mov cx,8h                       ; 43A0  B90800
L43A3:
        call L448F                      ; 43A3  E8E900
        add di,2h                       ; 43A6  83C702
        loop L43A3                      ; 43A9  E2F8
        add di,4h                       ; 43AB  83C704
        mov cx,8h                       ; 43AE  B90800
L43B1:
        call L448F                      ; 43B1  E8DB00
        add di,2h                       ; 43B4  83C702
        loop L43B1                      ; 43B7  E2F8
        add si,0A0h                     ; 43B9  81C6A000
        pop cx                          ; 43BD  59
        loop L436F                      ; 43BE  E2AF
        pop es                          ; 43C0  07
        pop si                          ; 43C1  5E
        pop di                          ; 43C2  5F
        pop dx                          ; 43C3  5A
        pop cx                          ; 43C4  59
        pop bx                          ; 43C5  5B
        pop ax                          ; 43C6  58
        ret                             ; 43C7  C3
L43C8:
        push ax                         ; 43C8  50
        push cx                         ; 43C9  51
        push dx                         ; 43CA  52
        push di                         ; 43CB  57
        push si                         ; 43CC  56
        mov al,byte ptr [si-33B6h]      ; 43CD  8A844ACC
        cmp al,45h                      ; 43D1  3C45
        je L43F7                        ; 43D3  7422
        cmp al,43h                      ; 43D5  3C43
        je L43F1                        ; 43D7  7418
        cmp al,53h                      ; 43D9  3C53
        je L43EB                        ; 43DB  740E
        cmp al,46h                      ; 43DD  3C46
        je L43FD                        ; 43DF  741C
        cmp al,48h                      ; 43E1  3C48
        je L4403                        ; 43E3  741E
        mov es,word ptr ds:[9F76h]      ; 43E5  8E06769F
        jmp short L4407                 ; 43E9  EB1C
L43EB:
        mov es,word ptr ds:[9F82h]      ; 43EB  8E06829F
        jmp short L4407                 ; 43EF  EB16
L43F1:
        mov es,word ptr ds:[9F70h]      ; 43F1  8E06709F
        jmp short L4407                 ; 43F5  EB10
L43F7:
        mov es,word ptr ds:[9F7Ch]      ; 43F7  8E067C9F
        jmp short L4407                 ; 43FB  EB0A
L43FD:
        mov es,word ptr ds:[9F68h]      ; 43FD  8E06689F
        jmp short L4407                 ; 4401  EB04
L4403:
        mov es,word ptr ds:[9F6Ah]      ; 4403  8E066A9F
L4407:
        push si                         ; 4407  56
L4408:
        add si,0A0h                     ; 4408  81C6A000
        mov byte ptr [si-33B6h],al      ; 440C  88844ACC
        loop L4408                      ; 4410  E2F6
        pop si                          ; 4412  5E
        cmp byte ptr [si-33B0h],5Bh     ; 4413  80BC50CC5B
        jne L4444                       ; 4418  752A
        mov al,byte ptr [si-33AEh]      ; 441A  8A8452CC
        mov ah,byte ptr [si-33ACh]      ; 441E  8AA454CC
        push es                         ; 4422  06
        push di                         ; 4423  57
        push cx                         ; 4424  51
        push cs                         ; 4425  0E
        pop es                          ; 4426  07
        mov cx,11h                      ; 4427  B91100
        mov di,0E0E4h                   ; 442A  BFE4E0
        cld                             ; 442D  FC
        repne scasw                     ; 442E  F2AF
        sub di,2h                       ; 4430  83EF02
        sub di,0E0E4h                   ; 4433  81EFE4E0
        mov cx,word ptr [di+2114h]      ; 4437  8B8D1421
        mov di,cx                       ; 443B  8BF9
        mov bx,word ptr [di]            ; 443D  8B1D
        pop cx                          ; 443F  59
        pop di                          ; 4440  5F
        pop es                          ; 4441  07
        jmp short L445E                 ; 4442  EB1A
L4444:
        mov ah,byte ptr [si-33B0h]      ; 4444  8AA450CC
        mov al,byte ptr [si-33AEh]      ; 4448  8A8452CC
        call L121B                      ; 444C  E8CCCD
        mov bh,al                       ; 444F  8AF8
        mov ah,byte ptr [si-33ACh]      ; 4451  8AA454CC
        mov al,byte ptr [si-33AAh]      ; 4455  8A8456CC
        call L121B                      ; 4459  E8BFCD
        mov bl,al                       ; 445C  8AD8
L445E:
        pop si                          ; 445E  5E
        pop di                          ; 445F  5F
        pop dx                          ; 4460  5A
        pop cx                          ; 4461  59
        pop ax                          ; 4462  58
        ret                             ; 4463  C3
L4464:
        mov al,byte ptr es:[bx]         ; 4464  268A07
        call L11BB                      ; 4467  E851CD
        mov byte ptr [di-33B6h],ah      ; 446A  88A54ACC
        mov byte ptr [di-33B4h],al      ; 446E  88854CCC
        inc bx                          ; 4472  43
        ret                             ; 4473  C3
L4474:
        push ax                         ; 4474  50
        db      86h,0E0h                                ; 4475  xchg   al,ah
        call L11BB                      ; 4477  E841CD
        mov byte ptr [di-33B6h],ah      ; 447A  88A54ACC
        mov byte ptr [di-33B4h],al      ; 447E  88854CCC
        pop ax                          ; 4482  58
        call L11BB                      ; 4483  E835CD
        mov byte ptr [di-33B2h],ah      ; 4486  88A54ECC
        mov byte ptr [di-33B0h],al      ; 448A  888550CC
        ret                             ; 448E  C3
L448F:
        mov al,byte ptr es:[bx]         ; 448F  268A07
        inc bx                          ; 4492  43
        cmp al,20h                      ; 4493  3C20
        jb L44A0                        ; 4495  7209
        cmp al,7Fh                      ; 4497  3C7F
        ja L44A0                        ; 4499  7705
        mov byte ptr [di-33B6h],al      ; 449B  88854ACC
        ret                             ; 449F  C3
L44A0:
        mov al,2Eh                      ; 44A0  B02E
        mov byte ptr [di-33B6h],al      ; 44A2  88854ACC
        ret                             ; 44A6  C3
L44A7:
        push ax                         ; 44A7  50
        push bx                         ; 44A8  53
        mov cx,8h                       ; 44A9  B90800
L44AC:
        mov al,bl                       ; 44AC  8AC3
        call L11BB                      ; 44AE  E80ACD
        mov byte ptr [di-33B6h],al      ; 44B1  88854ACC
        add di,6h                       ; 44B5  83C706
        inc bl                          ; 44B8  FEC3
        loop L44AC                      ; 44BA  E2F0
        pop bx                          ; 44BC  5B
        pop ax                          ; 44BD  58
        ret                             ; 44BE  C3
L44BF:
        push ax                         ; 44BF  50
        push bx                         ; 44C0  53
        push cx                         ; 44C1  51
        push dx                         ; 44C2  52
        push di                         ; 44C3  57
        push si                         ; 44C4  56
        push es                         ; 44C5  06
        mov es,word ptr ds:[9F70h]      ; 44C6  8E06709F
        mov bx,word ptr ds:[9ED5h]      ; 44CA  8B1ED59E
        mov cx,8h                       ; 44CE  B90800
        mov di,500h                     ; 44D1  BF0005
L44D4:
        push cx                         ; 44D4  51
        push di                         ; 44D5  57
        mov ax,bx                       ; 44D6  8BC3
        call L4474                      ; 44D8  E899FF
        add di,0Ah                      ; 44DB  83C70A
        push di                         ; 44DE  57
        call L658C                      ; 44DF  E8AA20
        pop di                          ; 44E2  5F
        mov dl,cl                       ; 44E3  8AD1
        mov ch,0h                       ; 44E5  B500
L44E7:
        call L4464                      ; 44E7  E87AFF
        add di,4h                       ; 44EA  83C704
        loop L44E7                      ; 44ED  E2F8
        mov cl,7h                       ; 44EF  B107
        sub cl,dl                       ; 44F1  2ACA
        shl cl,1                        ; 44F3  D0E1
        jcxz L4501                      ; 44F5  E30A
L44F7:
        mov byte ptr [di-33B6h],20h     ; 44F7  C6854ACC20
        add di,2h                       ; 44FC  83C702
        loop L44F7                      ; 44FF  E2F6
L4501:
        mov cl,18h                      ; 4501  B118
        mov si,0h                       ; 4503  BE0000
L4506:
        mov al,byte ptr [si-6148h]      ; 4506  8A84B89E
        inc si                          ; 450A  46
        add di,2h                       ; 450B  83C702
        mov byte ptr [di-33B6h],al      ; 450E  88854ACC
        loop L4506                      ; 4512  E2F2
        pop di                          ; 4514  5F
        add di,0A0h                     ; 4515  81C7A000
        pop cx                          ; 4519  59
        loop L44D4                      ; 451A  E2B8
        pop es                          ; 451C  07
        pop si                          ; 451D  5E
        pop di                          ; 451E  5F
        pop dx                          ; 451F  5A
        pop cx                          ; 4520  59
        pop bx                          ; 4521  5B
        pop ax                          ; 4522  58
        ret                             ; 4523  C3
L4524:
        push cx                         ; 4524  51
        push si                         ; 4525  56
        mov byte ptr ds:[9FD3h],0h      ; 4526  C606D39F00
        mov cx,8h                       ; 452B  B90800
        lea si,ds:[0A2ABh]              ; 452E  8D36ABA2
L4532:
        and byte ptr [si],0FDh          ; 4532  8024FD
        mov word ptr [si+0Ah],0h        ; 4535  C7440A0000
        add si,6Ch                      ; 453A  83C66C
        loop L4532                      ; 453D  E2F3
        lea si,ds:[0E188h]              ; 453F  8D3688E1
        mov word ptr ds:[0E118h],si     ; 4543  893618E1
        mov word ptr ds:[0E11Ah],si     ; 4547  89361AE1
        mov word ptr ds:[0E116h],0h     ; 454B  C70616E10000
        mov byte ptr ds:[0E115h],0h     ; 4551  C60615E100
        pop si                          ; 4556  5E
        pop cx                          ; 4557  59
        ret                             ; 4558  C3
L4559:
        push bx                         ; 4559  53
        push dx                         ; 455A  52
        push es                         ; 455B  06
        call L4681                      ; 455C  E82201
        xor ax,ax                       ; 455F  33C0
        mov ds:[0E128h],al              ; 4561  A228E1
        mov ds:[9FD3h],al               ; 4564  A2D39F
        cmp byte ptr ds:[9FCDh],0h      ; 4567  803ECD9F00
        je L45A7                        ; 456C  7439
        mov es,word ptr ds:[9FCAh]      ; 456E  8E06CA9F
        mov bx,word ptr ds:[9FC8h]      ; 4572  8B1EC89F
        mov dl,byte ptr es:[bx]         ; 4576  268A17
        mov byte ptr ds:[9FCCh],dl      ; 4579  8816CC9F
        mov dx,es                       ; 457D  8CC2
        cmp word ptr ds:[9F70h],dx      ; 457F  3916709F
        jne L459A                       ; 4583  7515
        cmp bx,word ptr ds:[9F84h]      ; 4585  3B1E849F
        jne L459A                       ; 4589  750F
        mov word ptr ds:[9FD6h],es      ; 458B  8C06D69F
        mov word ptr ds:[9FD4h],bx      ; 458F  891ED49F
        mov ah,1h                       ; 4593  B401
        call L45DF                      ; 4595  E84700
        jmp short L45A7                 ; 4598  EB0D
L459A:
        mov byte ptr es:[bx],0CCh       ; 459A  26C607CC
        cmp byte ptr es:[bx],0CCh       ; 459E  26803FCC
        je L45A7                        ; 45A2  7403
        or ah,80h                       ; 45A4  80CC80
L45A7:
        test byte ptr ds:[9EF9h],8h     ; 45A7  F606F99E08
        jne L45B9                       ; 45AC  750B
        test ah,80h                     ; 45AE  F6C480
        jne L45BE                       ; 45B1  750B
        call L45F5                      ; 45B3  E83F00
        call L461C                      ; 45B6  E86300
L45B9:
        test ah,80h                     ; 45B9  F6C480
        je L45CF                        ; 45BC  7411
L45BE:
        lea bx,ds:[0B104h]              ; 45BE  8D1E04B1
        push ax                         ; 45C2  50
        or al,30h                       ; 45C3  0C30
        mov byte ptr [bx+0Eh],al        ; 45C5  88470E
        pop ax                          ; 45C8  58
        call L4A0F                      ; 45C9  E84304
        stc                             ; 45CC  F9
        jmp short L45DB                 ; 45CD  EB0C
L45CF:
        mov al,ah                       ; 45CF  8AC4
        test al,1h                      ; 45D1  A801
        je L45DA                        ; 45D3  7405
        or byte ptr ds:[9EF9h],12h      ; 45D5  800EF99E12
L45DA:
        clc                             ; 45DA  F8
L45DB:
        pop es                          ; 45DB  07
        pop dx                          ; 45DC  5A
        pop bx                          ; 45DD  5B
        ret                             ; 45DE  C3
L45DF:
        push dx                         ; 45DF  52
        mov dl,byte ptr es:[bx]         ; 45E0  268A17
        mov byte ptr es:[bx],0CCh       ; 45E3  26C607CC
        cmp byte ptr es:[bx],0CCh       ; 45E7  26803FCC
        je L45F0                        ; 45EB  7403
        or ah,80h                       ; 45ED  80CC80
L45F0:
        mov byte ptr es:[bx],dl         ; 45F0  268817
        pop dx                          ; 45F3  5A
        ret                             ; 45F4  C3
L45F5:
        push cx                         ; 45F5  51
        push si                         ; 45F6  56
        mov cx,8h                       ; 45F7  B90800
        lea si,ds:[0A2ABh]              ; 45FA  8D36ABA2
L45FE:
        and byte ptr [si],0FEh          ; 45FE  8024FE
        cmp byte ptr [si],0Fh           ; 4601  803C0F
        jbe L4614                       ; 4604  760E
        cmp word ptr [si+8h],0h         ; 4606  837C0800
        je L4614                        ; 460A  7408
        test byte ptr [si],2h           ; 460C  F60402
        jne L4614                       ; 460F  7503
        or byte ptr [si],1h             ; 4611  800C01
L4614:
        add si,6Ch                      ; 4614  83C66C
        loop L45FE                      ; 4617  E2E5
        pop si                          ; 4619  5E
        pop cx                          ; 461A  59
        ret                             ; 461B  C3
L461C:
        push bx                         ; 461C  53
        push cx                         ; 461D  51
        push di                         ; 461E  57
        push si                         ; 461F  56
        push es                         ; 4620  06
        mov cx,8h                       ; 4621  B90800
        mov al,1h                       ; 4624  B001
        lea si,ds:[0A2ABh]              ; 4626  8D36ABA2
L462A:
        cmp byte ptr [si],0Fh           ; 462A  803C0F
        jbe L4674                       ; 462D  7645
        test byte ptr [si],4h           ; 462F  F60404
        jne L4674                       ; 4632  7540
        test byte ptr [si],1h           ; 4634  F60401
        je L4674                        ; 4637  743B
        mov es,word ptr [si+3h]         ; 4639  8E4403
        mov bx,word ptr [si+5h]         ; 463C  8B5C05
        mov di,es                       ; 463F  8CC7
        cmp di,word ptr ds:[9F70h]      ; 4641  3B3E709F
        jne L4665                       ; 4645  751E
        cmp bx,word ptr ds:[9F84h]      ; 4647  3B1E849F
        jne L4665                       ; 464B  7518
        mov word ptr ds:[9FD6h],es      ; 464D  8C06D69F
        mov word ptr ds:[9FD4h],bx      ; 4651  891ED49F
        call L46AE                      ; 4655  E85600
        or ah,1h                        ; 4658  80CC01
        call L45DF                      ; 465B  E881FF
        test ah,80h                     ; 465E  F6C480
        jne L467B                       ; 4661  7518
        je L4674                        ; 4663  740F
L4665:
        mov byte ptr es:[bx],0CCh       ; 4665  26C607CC
        cmp byte ptr es:[bx],0CCh       ; 4669  26803FCC
        je L4674                        ; 466D  7405
        or ah,80h                       ; 466F  80CC80
        jmp short L467B                 ; 4672  EB07
L4674:
        add si,6Ch                      ; 4674  83C66C
        inc al                          ; 4677  FEC0
        loop L462A                      ; 4679  E2AF
L467B:
        pop es                          ; 467B  07
        pop si                          ; 467C  5E
        pop di                          ; 467D  5F
        pop cx                          ; 467E  59
        pop bx                          ; 467F  5B
        ret                             ; 4680  C3
L4681:
        push ax                         ; 4681  50
        push bx                         ; 4682  53
        push cx                         ; 4683  51
        push si                         ; 4684  56
        push es                         ; 4685  06
        mov cx,8h                       ; 4686  B90800
        lea si,ds:[0A2ABh]              ; 4689  8D36ABA2
L468D:
        cmp byte ptr [si],0Fh           ; 468D  803C0F
        jbe L46A3                       ; 4690  7611
        test byte ptr [si],4h           ; 4692  F60404
        jne L46A3                       ; 4695  750C
        mov es,word ptr [si+3h]         ; 4697  8E4403
        mov bx,word ptr [si+5h]         ; 469A  8B5C05
        mov al,byte ptr es:[bx]         ; 469D  268A07
        mov byte ptr [si+7h],al         ; 46A0  884407
L46A3:
        add si,6Ch                      ; 46A3  83C66C
        loop L468D                      ; 46A6  E2E5
        pop es                          ; 46A8  07
        pop si                          ; 46A9  5E
        pop cx                          ; 46AA  59
        pop bx                          ; 46AB  5B
        pop ax                          ; 46AC  58
        ret                             ; 46AD  C3
L46AE:
        push ax                         ; 46AE  50
        push bx                         ; 46AF  53
        push dx                         ; 46B0  52
        push di                         ; 46B1  57
        push es                         ; 46B2  06
        test byte ptr ds:[9EF9h],10h    ; 46B3  F606F99E10
        je L46CB                        ; 46B8  7411
        and byte ptr ds:[9EF9h],0EDh    ; 46BA  8026F99EED
        mov es,word ptr ds:[9FD6h]      ; 46BF  8E06D69F
        mov bx,word ptr ds:[9FD4h]      ; 46C3  8B1ED49F
        mov byte ptr es:[bx],0CCh       ; 46C7  26C607CC
L46CB:
        xor ax,ax                       ; 46CB  33C0
        mov di,word ptr ds:[9F70h]      ; 46CD  8B3E709F
        mov bx,word ptr ds:[9F84h]      ; 46D1  8B1E849F
        cmp byte ptr ds:[9FCDh],al      ; 46D5  3806CD9F
        je L46E7                        ; 46D9  740C
        cmp bx,word ptr ds:[9FC8h]      ; 46DB  3B1EC89F
        jne L46E7                       ; 46DF  7506
        cmp di,word ptr ds:[9FCAh]      ; 46E1  3B3ECA9F
        je L46EC                        ; 46E5  7405
L46E7:
        call L4757                      ; 46E7  E86D00
        jae L4701                       ; 46EA  7315
L46EC:
        cmp al,78h                      ; 46EC  3C78
        je L46F2                        ; 46EE  7402
        add al,30h                      ; 46F0  0430
L46F2:
        lea di,ds:[0B13Ah]              ; 46F2  8D3E3AB1
        mov byte ptr [di+0Eh],al        ; 46F6  88450E
        or byte ptr ds:[9EF9h],40h      ; 46F9  800EF99E40
        stc                             ; 46FE  F9
        jmp short L4751                 ; 46FF  EB50
L4701:
        test byte ptr ds:[9EF9h],20h    ; 4701  F606F99E20
        je L4750                        ; 4706  7448
        test byte ptr ds:[9FD3h],80h    ; 4708  F606D39F80
        je L474B                        ; 470D  743C
        mov ax,ds:[9F70h]               ; 470F  A1709F
        mov es,ax                       ; 4712  8EC0
        mov bx,word ptr ds:[9F84h]      ; 4714  8B1E849F
        cmp byte ptr es:[bx],0CDh       ; 4718  26803FCD
        jne L474B                       ; 471C  752D
        cmp byte ptr es:[bx+2h],0CCh    ; 471E  26807F02CC
        je L4744                        ; 4723  741F
        mov ds:[9FD0h],ax               ; 4725  A3D09F
        add bx,2h                       ; 4728  83C302
        mov word ptr ds:[9FCEh],bx      ; 472B  891ECE9F
        mov al,byte ptr es:[bx]         ; 472F  268A07
        mov ds:[9FD2h],al               ; 4732  A2D29F
        mov byte ptr es:[bx],0CCh       ; 4735  26C607CC
        cmp byte ptr es:[bx],0CCh       ; 4739  26803FCC
        jne L474B                       ; 473D  750C
        or byte ptr ds:[9FD3h],1h       ; 473F  800ED39F01
L4744:
        and byte ptr ds:[9EF9h],0FDh    ; 4744  8026F99EFD
        jmp short L4750                 ; 4749  EB05
L474B:
        or byte ptr ds:[9EF9h],2h       ; 474B  800EF99E02
L4750:
        clc                             ; 4750  F8
L4751:
        pop es                          ; 4751  07
        pop di                          ; 4752  5F
        pop dx                          ; 4753  5A
        pop bx                          ; 4754  5B
        pop ax                          ; 4755  58
        ret                             ; 4756  C3
L4757:
        push cx                         ; 4757  51
        push dx                         ; 4758  52
        push si                         ; 4759  56
        mov byte ptr ds:[9FDAh],0h      ; 475A  C606DA9F00
        mov ax,1h                       ; 475F  B80100
        mov cx,8h                       ; 4762  B90800
        lea si,ds:[0A2ABh]              ; 4765  8D36ABA2
L4769:
        test byte ptr [si],1h           ; 4769  F60401
        je L47A9                        ; 476C  743B
        test byte ptr [si],4h           ; 476E  F60404
        jne L47A9                       ; 4771  7536
        cmp bx,word ptr [si+5h]         ; 4773  3B5C05
        jne L47A9                       ; 4776  7531
        cmp di,word ptr [si+3h]         ; 4778  3B7C03
        jne L47A9                       ; 477B  752C
        mov byte ptr ds:[9FDAh],1h      ; 477D  C606DA9F01
        mov ds:[9FD9h],al               ; 4782  A2D99F
        mov ah,byte ptr [si+7h]         ; 4785  8A6407
        mov byte ptr ds:[9FD8h],ah      ; 4788  8826D89F
        call L483C                      ; 478C  E8AD00
        jb L47A9                        ; 478F  7218
        inc word ptr [si+0Ah]           ; 4791  FF440A
        mov dx,word ptr [si+8h]         ; 4794  8B5408
        cmp dx,word ptr [si+0Ah]        ; 4797  3B540A
        ja L47A9                        ; 479A  770D
        mov byte ptr ds:[9FDAh],3h      ; 479C  C606DA9F03
        call L4911                      ; 47A1  E86D01
        jae L47A9                       ; 47A4  7303
        jmp near ptr L4837              ; 47A6  E98E00
L47A9:
        add si,6Ch                      ; 47A9  83C66C
        inc al                          ; 47AC  FEC0
        loop L4769                      ; 47AE  E2B9
        test byte ptr ds:[9FDAh],1h     ; 47B0  F606DA9F01
        jne L47C9                       ; 47B5  7512
        mov es,word ptr ds:[9F70h]      ; 47B7  8E06709F
        mov si,word ptr ds:[9F84h]      ; 47BB  8B36849F
        cmp byte ptr es:[si],0CCh       ; 47BF  26803CCC
        jne L4834                       ; 47C3  756F
        mov al,78h                      ; 47C5  B078
        jmp short L4837                 ; 47C7  EB6E
L47C9:
        mov es,word ptr ds:[8C65h]      ; 47C9  8E06658C
        mov si,460h                     ; 47CD  BE6004
        mov al,ds:[9FD9h]               ; 47D0  A0D99F
        or al,30h                       ; 47D3  0C30
        mov byte ptr es:[si],al         ; 47D5  268804
        xor byte ptr es:[si+1h],8h      ; 47D8  2680740108
        mov al,1h                       ; 47DD  B001
        mov cx,8h                       ; 47DF  B90800
        lea si,ds:[0A2ABh]              ; 47E2  8D36ABA2
L47E6:
        test byte ptr [si],1h           ; 47E6  F60401
        je L4805                        ; 47E9  741A
        test byte ptr [si],4h           ; 47EB  F60404
        je L4805                        ; 47EE  7415
        call L483C                      ; 47F0  E84900
        jb L4805                        ; 47F3  7210
        inc word ptr [si+0Ah]           ; 47F5  FF440A
        mov dx,word ptr [si+8h]         ; 47F8  8B5408
        cmp dx,word ptr [si+0Ah]        ; 47FB  3B540A
        ja L4805                        ; 47FE  7705
L4800:
        call L4911                      ; 4800  E80E01
        jb L4837                        ; 4803  7232
L4805:
        add si,6Ch                      ; 4805  83C66C
        inc al                          ; 4808  FEC0
        loop L47E6                      ; 480A  E2DA
        mov es,di                       ; 480C  8EC7
        mov ah,byte ptr ds:[9FD8h]      ; 480E  8A26D89F
        cmp byte ptr es:[bx],0CCh       ; 4812  26803FCC
        je L481D                        ; 4816  7405
        cmp byte ptr es:[bx],ah         ; 4818  263827
        jne L4837                       ; 481B  751A
L481D:
        mov byte ptr es:[bx],ah         ; 481D  268827
        test byte ptr ds:[9FDAh],2h     ; 4820  F606DA9F02
        jne L4834                       ; 4825  750D
        mov word ptr ds:[9FD6h],di      ; 4827  893ED69F
        mov word ptr ds:[9FD4h],bx      ; 482B  891ED49F
        or byte ptr ds:[9EF9h],12h      ; 482F  800EF99E12
L4834:
        clc                             ; 4834  F8
        jmp short L4838                 ; 4835  EB01
L4837:
        stc                             ; 4837  F9
L4838:
        pop si                          ; 4838  5E
        pop dx                          ; 4839  5A
        pop cx                          ; 483A  59
        ret                             ; 483B  C3
L483C:
        push ax                         ; 483C  50
        push bx                         ; 483D  53
        push cx                         ; 483E  51
        push dx                         ; 483F  52
        push di                         ; 4840  57
        push si                         ; 4841  56
        push es                         ; 4842  06
        add si,0Ch                      ; 4843  83C60C
        mov cx,8h                       ; 4846  B90800
L4849:
        mov ax,word ptr [si]            ; 4849  8B04
        or al,al                        ; 484B  0AC0
        jne L4852                       ; 484D  7503
        jmp near ptr L4908              ; 484F  E9B600
L4852:
        test al,1h                      ; 4852  A801
        je L4859                        ; 4854  7403
        jmp near ptr L48F0              ; 4856  E99700
L4859:
        test al,2h                      ; 4859  A802
        jne L486A                       ; 485B  750D
        mov di,word ptr [si+2h]         ; 485D  8B7C02
        mov es,word ptr [di]            ; 4860  8E05
        mov di,word ptr [si+4h]         ; 4862  8B7C04
        mov bx,word ptr es:[di]         ; 4865  268B1D
        jmp short L487D                 ; 4868  EB13
L486A:
        mov di,word ptr [si+4h]         ; 486A  8B7C04
        mov bx,word ptr [di]            ; 486D  8B1D
        test al,8h                      ; 486F  A808
        je L487D                        ; 4871  740A
        mov di,word ptr [si+2h]         ; 4873  8B7C02
        mov es,word ptr [di]            ; 4876  8E05
        mov di,bx                       ; 4878  8BFB
        mov bx,word ptr es:[di]         ; 487A  268B1D
L487D:
        test ah,1h                      ; 487D  F6C401
        jne L48C4                       ; 4880  7542
        test ah,2h                      ; 4882  F6C402
        jne L4894                       ; 4885  750D
        mov di,word ptr [si+8h]         ; 4887  8B7C08
        mov es,word ptr [di]            ; 488A  8E05
        mov di,word ptr [si+0Ah]        ; 488C  8B7C0A
        mov dx,word ptr es:[di]         ; 488F  268B15
        jmp short L48A8                 ; 4892  EB14
L4894:
        mov di,word ptr [si+0Ah]        ; 4894  8B7C0A
        mov dx,word ptr [di]            ; 4897  8B15
        test ah,8h                      ; 4899  F6C408
        je L48A8                        ; 489C  740A
        mov di,word ptr [si+8h]         ; 489E  8B7C08
        mov es,word ptr [di]            ; 48A1  8E05
        mov di,dx                       ; 48A3  8BFA
        mov dx,word ptr es:[di]         ; 48A5  268B15
L48A8:
        test ah,10h                     ; 48A8  F6C410
        je L48B2                        ; 48AB  7405
        add dx,word ptr [si+6h]         ; 48AD  035406
        jmp short L48CA                 ; 48B0  EB18
L48B2:
        test ah,20h                     ; 48B2  F6C420
        je L48BC                        ; 48B5  7405
        sub dx,word ptr [si+6h]         ; 48B7  2B5406
        jmp short L48CA                 ; 48BA  EB0E
L48BC:
        and bx,word ptr [si+6h]         ; 48BC  235C06
        and dx,word ptr [si+6h]         ; 48BF  235406
        jmp short L48CA                 ; 48C2  EB06
L48C4:
        mov dx,word ptr [si+0Ah]        ; 48C4  8B540A
        and bx,word ptr [si+6h]         ; 48C7  235C06
L48CA:
        test al,80h                     ; 48CA  A880
        jne L48D6                       ; 48CC  7508
        and bx,0FFh                     ; 48CE  81E3FF00
        and dx,0FFh                     ; 48D2  81E2FF00
L48D6:
        test al,10h                     ; 48D6  A810
        je L48E0                        ; 48D8  7406
        cmp bx,dx                       ; 48DA  3BDA
        jne L4905                       ; 48DC  7527
        jmp short L48FC                 ; 48DE  EB1C
L48E0:
        test al,20h                     ; 48E0  A820
        je L48EA                        ; 48E2  7406
        cmp dx,bx                       ; 48E4  3BD3
        jb L48FC                        ; 48E6  7214
        jmp short L4905                 ; 48E8  EB1B
L48EA:
        cmp bx,dx                       ; 48EA  3BDA
        jb L48FC                        ; 48EC  720E
        jmp short L4905                 ; 48EE  EB15
L48F0:
        lea di,ds:[0A2ABh]              ; 48F0  8D3EABA2
        add di,word ptr [si+4h]         ; 48F4  037C04
        test byte ptr [di],2h           ; 48F7  F60502
        je L4905                        ; 48FA  7409
L48FC:
        add si,0Ch                      ; 48FC  83C60C
        dec cx                          ; 48FF  49
L4900:
        je L4908                        ; 4900  7406
        jmp near ptr L4849              ; 4902  E944FF
L4905:
        stc                             ; 4905  F9
        jmp short L4909                 ; 4906  EB01
L4908:
        clc                             ; 4908  F8
L4909:
        pop es                          ; 4909  07
        pop si                          ; 490A  5E
        pop di                          ; 490B  5F
        pop dx                          ; 490C  5A
        pop cx                          ; 490D  59
        pop bx                          ; 490E  5B
        pop ax                          ; 490F  58
        ret                             ; 4910  C3
L4911:
        push cx                         ; 4911  51
        mov cl,byte ptr [si]            ; 4912  8A0C
        or cl,2h                        ; 4914  80C902
        and cl,0FEh                     ; 4917  80E1FE
        mov byte ptr [si],cl            ; 491A  880C
        test cl,80h                     ; 491C  F6C180
        je L4924                        ; 491F  7403
        call L4939                      ; 4921  E81500
L4924:
        test cl,40h                     ; 4924  F6C140
        je L492E                        ; 4927  7405
        call L49A9                      ; 4929  E87D00
        jb L4937                        ; 492C  7209
L492E:
        test cl,20h                     ; 492E  F6C120
        je L4936                        ; 4931  7403
        stc                             ; 4933  F9
        jb L4937                        ; 4934  7201
L4936:
        clc                             ; 4936  F8
L4937:
        pop cx                          ; 4937  59
        ret                             ; 4938  C3
L4939:
        push ax                         ; 4939  50
        and byte ptr ds:[9FD3h],7Fh     ; 493A  8026D39F7F
        test cl,8h                      ; 493F  F6C108
        je L497A                        ; 4942  7436
        mov ah,0FFh                     ; 4944  B4FF
        test byte ptr [si+1h],1h        ; 4946  F6440101
        je L4951                        ; 494A  7405
        or byte ptr ds:[9FD3h],80h      ; 494C  800ED39F80
L4951:
        test byte ptr ds:[9EF9h],20h    ; 4951  F606F99E20
        jne L499F                       ; 4956  7547
        or byte ptr ds:[9EF9h],20h      ; 4958  800EF99E20
        call L82D0                      ; 495D  E87039
        push cx                         ; 4960  51
        push di                         ; 4961  57
        push si                         ; 4962  56
        push es                         ; 4963  06
        mov es,word ptr ds:[8C65h]      ; 4964  8E06658C
        mov di,49Ch                     ; 4968  BF9C04
        lea si,ds:[0A720h]              ; 496B  8D3620A7
        mov cx,5h                       ; 496F  B90500
        rep movsw                       ; 4972  F3A5
        pop es                          ; 4974  07
        pop si                          ; 4975  5E
        pop di                          ; 4976  5F
        pop cx                          ; 4977  59
        jmp short L499F                 ; 4978  EB25
L497A:
        test byte ptr ds:[9EF9h],20h    ; 497A  F606F99E20
        je L49A7                        ; 497F  7426
        and byte ptr ds:[9EF9h],0DDh    ; 4981  8026F99EDD
        mov ah,1h                       ; 4986  B401
        push ax                         ; 4988  50
        push cx                         ; 4989  51
        push di                         ; 498A  57
        push es                         ; 498B  06
        mov es,word ptr ds:[8C65h]      ; 498C  8E06658C
        mov di,49Ch                     ; 4990  BF9C04
        mov cx,5h                       ; 4993  B90500
        mov ax,720h                     ; 4996  B82007
        rep stosw                       ; 4999  F3AB
        pop es                          ; 499B  07
        pop di                          ; 499C  5F
        pop cx                          ; 499D  59
        pop ax                          ; 499E  58
L499F:
        push di                         ; 499F  57
        mov di,word ptr ds:[0E11Ah]     ; 49A0  8B3E1AE1
        mov word ptr [di],ax            ; 49A4  8905
        pop di                          ; 49A6  5F
L49A7:
        pop ax                          ; 49A7  58
        ret                             ; 49A8  C3
L49A9:
        push ax                         ; 49A9  50
        push bx                         ; 49AA  53
        push cx                         ; 49AB  51
        push di                         ; 49AC  57
        push si                         ; 49AD  56
        push es                         ; 49AE  06
        mov ah,byte ptr [si+2h]         ; 49AF  8A6402
        mov cx,8h                       ; 49B2  B90800
        lea si,ds:[0A2ABh]              ; 49B5  8D36ABA2
L49B9:
        rcr ah,1                        ; 49B9  D0DC
        jae L4A02                       ; 49BB  7345
        mov al,byte ptr [si]            ; 49BD  8A04
        cmp al,0Fh                      ; 49BF  3C0F
        jbe L4A02                       ; 49C1  763F
        cmp word ptr [si+8h],0h         ; 49C3  837C0800
        je L4A02                        ; 49C7  7439
        mov word ptr [si+0Ah],0h        ; 49C9  C7440A0000
        test al,1h                      ; 49CE  A801
        jne L4A02                       ; 49D0  7530
        or al,1h                        ; 49D2  0C01
        and al,0FDh                     ; 49D4  24FD
        mov byte ptr [si],al            ; 49D6  8804
        mov bx,word ptr [si+5h]         ; 49D8  8B5C05
        mov di,word ptr [si+3h]         ; 49DB  8B7C03
        cmp bx,word ptr ds:[9F84h]      ; 49DE  3B1E849F
        jne L49F1                       ; 49E2  750D
        cmp di,word ptr ds:[9F70h]      ; 49E4  3B3E709F
        jne L49F1                       ; 49E8  7507
        mov byte ptr ds:[9FDAh],1h      ; 49EA  C606DA9F01
        jmp short L4A02                 ; 49EF  EB11
L49F1:
        mov es,di                       ; 49F1  8EC7
        mov al,byte ptr [si+7h]         ; 49F3  8A4407
        cmp byte ptr es:[bx],al         ; 49F6  263807
        je L49FE                        ; 49F9  7403
        stc                             ; 49FB  F9
        jmp short L4A08                 ; 49FC  EB0A
L49FE:
        mov byte ptr es:[bx],0CCh       ; 49FE  26C607CC
L4A02:
        add si,6Ch                      ; 4A02  83C66C
        loop L49B9                      ; 4A05  E2B2
        clc                             ; 4A07  F8
L4A08:
        pop es                          ; 4A08  07
        pop si                          ; 4A09  5E
        pop di                          ; 4A0A  5F
        pop cx                          ; 4A0B  59
        pop bx                          ; 4A0C  5B
        pop ax                          ; 4A0D  58
        ret                             ; 4A0E  C3
L4A0F:
        push ax                         ; 4A0F  50
        push bx                         ; 4A10  53
        push es                         ; 4A11  06
        mov al,ds:[9EF9h]               ; 4A12  A0F99E
        and al,1Fh                      ; 4A15  241F
        cmp al,2h                       ; 4A17  3C02
        je L4A76                        ; 4A19  745B
        test byte ptr ds:[9FD3h],1h     ; 4A1B  F606D39F01
        je L4A36                        ; 4A20  7414
        mov es,word ptr ds:[9FD0h]      ; 4A22  8E06D09F
        mov bx,word ptr ds:[9FCEh]      ; 4A26  8B1ECE9F
        cmp byte ptr es:[bx],0CCh       ; 4A2A  26803FCC
        jne L4A36                       ; 4A2E  7506
        mov al,ds:[9FD2h]               ; 4A30  A0D29F
        mov byte ptr es:[bx],al         ; 4A33  268807
L4A36:
        mov byte ptr ds:[9FD3h],0h      ; 4A36  C606D39F00
        cmp byte ptr ds:[9FCDh],0h      ; 4A3B  803ECD9F00
        je L4A73                        ; 4A40  7431
        mov es,word ptr ds:[9FCAh]      ; 4A42  8E06CA9F
        mov bx,word ptr ds:[9FC8h]      ; 4A46  8B1EC89F
        mov al,ds:[9FCCh]               ; 4A4A  A0CC9F
        cmp byte ptr es:[bx],0CCh       ; 4A4D  26803FCC
        je L4A64                        ; 4A51  7411
        cmp byte ptr es:[bx],al         ; 4A53  263807
        je L4A64                        ; 4A56  740C
        mov byte ptr ds:[9FC7h],1h      ; 4A58  C606C79F01
        mov byte ptr ds:[0AE6Ch],30h    ; 4A5D  C6066CAE30
        jmp short L4A6C                 ; 4A62  EB08
L4A64:
        mov byte ptr es:[bx],al         ; 4A64  268807
        mov byte ptr ds:[9FCDh],0h      ; 4A67  C606CD9F00
L4A6C:
        test byte ptr ds:[9EF9h],8h     ; 4A6C  F606F99E08
        jne L4A76                       ; 4A71  7503
L4A73:
        call L4A7B                      ; 4A73  E80500
L4A76:
        clc                             ; 4A76  F8
        pop es                          ; 4A77  07
        pop bx                          ; 4A78  5B
        pop ax                          ; 4A79  58
        ret                             ; 4A7A  C3
L4A7B:
        push ax                         ; 4A7B  50
        push cx                         ; 4A7C  51
        push di                         ; 4A7D  57
        push si                         ; 4A7E  56
        mov cx,8h                       ; 4A7F  B90800
        lea di,ds:[0A2ABh]              ; 4A82  8D3EABA2
        lea si,ds:[0A053h]              ; 4A86  8D3653A0
        add si,38h                      ; 4A8A  83C638
L4A8D:
        cmp byte ptr [di],0Fh           ; 4A8D  803D0F
        jbe L4AE4                       ; 4A90  7652
        cmp word ptr [di+8h],0h         ; 4A92  837D0800
        je L4AE4                        ; 4A96  744C
        test byte ptr [di],4h           ; 4A98  F60504
        jne L4AE4                       ; 4A9B  7547
        mov es,word ptr [di+3h]         ; 4A9D  8E4503
        mov bx,word ptr [di+5h]         ; 4AA0  8B5D05
        mov al,byte ptr [di+7h]         ; 4AA3  8A4507
        cmp byte ptr es:[bx],0CCh       ; 4AA6  26803FCC
        je L4AE1                        ; 4AAA  7435
        cmp byte ptr es:[bx],al         ; 4AAC  263807
        je L4AE4                        ; 4AAF  7433
        mov word ptr [di+8h],0h         ; 4AB1  C745080000
        push si                         ; 4AB6  56
        push cx                         ; 4AB7  51
        push ds                         ; 4AB8  1E
        pop es                          ; 4AB9  07
        sub si,7h                       ; 4ABA  83EE07
        db      87h,0FEh                                ; 4ABD  xchg   si,di
        mov cx,5h                       ; 4ABF  B90500
        mov al,30h                      ; 4AC2  B030
        cld                             ; 4AC4  FC
        rep stosb                       ; 4AC5  F3AA
        db      87h,0F7h                                ; 4AC7  xchg   di,si
        pop cx                          ; 4AC9  59
        pop si                          ; 4ACA  5E
        mov bl,byte ptr ds:[9FC7h]      ; 4ACB  8A1EC79F
        xor bh,bh                       ; 4ACF  32FF
        mov al,9h                       ; 4AD1  B009
        sub al,cl                       ; 4AD3  2AC1
        add al,30h                      ; 4AD5  0430
        mov byte ptr [bx-5194h],al      ; 4AD7  88876CAE
        inc byte ptr ds:[9FC7h]         ; 4ADB  FE06C79F
        jmp short L4AE4                 ; 4ADF  EB03
L4AE1:
        mov byte ptr es:[bx],al         ; 4AE1  268807
L4AE4:
        mov ax,word ptr [di+0Ah]        ; 4AE4  8B450A
        call L11DB                      ; 4AE7  E8F1C6
        add si,4Bh                      ; 4AEA  83C64B
        add di,6Ch                      ; 4AED  83C76C
        loop L4A8D                      ; 4AF0  E29B
        pop si                          ; 4AF2  5E
        pop di                          ; 4AF3  5F
        pop cx                          ; 4AF4  59
        pop ax                          ; 4AF5  58
        ret                             ; 4AF6  C3
int1B_brk:
        and byte ptr cs:[9CA7h],0FCh    ; 4AF7  2E8026A79CFC
        sti                             ; 4AFD  FB
        iret                            ; 4AFE  CF
int02_nmi:
        push ax                         ; 4AFF  50
L4B00:
        cmp byte ptr cs:[8C59h],0FCh    ; 4B00  2E803E598CFC
        je L4B0C                        ; 4B06  7404
        in al,62h                       ; 4B08  E462
        jmp short L4B0E                 ; 4B0A  EB02
L4B0C:
        in al,61h                       ; 4B0C  E461
L4B0E:
        test al,0C0h                    ; 4B0E  A8C0
        je L4B69                        ; 4B10  7457
        xor al,al                       ; 4B12  32C0
        cmp byte ptr cs:[8C59h],0FCh    ; 4B14  2E803E598CFC
        je L4B20                        ; 4B1A  7404
        out 0A0h,al                     ; 4B1C  E6A0
        jmp short L4B24                 ; 4B1E  EB04
L4B20:
        mov al,8Fh                      ; 4B20  B08F
        out 70h,al                      ; 4B22  E670
L4B24:
        test byte ptr cs:[9EF9h],7Fh    ; 4B24  2EF606F99E7F
        je L4B63                        ; 4B2A  7437
        mov al,20h                      ; 4B2C  B020
        out 20h,al                      ; 4B2E  E620
        mov byte ptr cs:[9EF7h],1h      ; 4B30  2EC606F79E01
        test byte ptr cs:[9EF9h],1h     ; 4B36  2EF606F99E01
        je L4B66                        ; 4B3C  7428
        test byte ptr cs:[9EF9h],2h     ; 4B3E  2EF606F99E02
        jne L4B66                       ; 4B44  7520
        push bp                         ; 4B46  55
        push ds                         ; 4B47  1E
        mov bp,sp                       ; 4B48  8BEC
        db      81h,4Eh,0Ah,0h,1h                       ; 4B4A  or     WORD PTR [bp+0xa],0x100
        push cs                         ; 4B4F  0E
        pop ds                          ; 4B50  1F
        in al,21h                       ; 4B51  E421
        mov ds:[9F57h],al               ; 4B53  A2579F
        mov al,0FFh                     ; 4B56  B0FF
        out 21h,al                      ; 4B58  E621
        or byte ptr ds:[9EF9h],2h       ; 4B5A  800EF99E02
        pop ds                          ; 4B5F  1F
        pop bp                          ; 4B60  5D
        jmp short L4B66                 ; 4B61  EB03
L4B63:
        call reset_iochk_nmi            ; 4B63  E888F6
L4B66:
        pop ax                          ; 4B66  58
        sti                             ; 4B67  FB
        iret                            ; 4B68  CF
L4B69:
        pop ax                          ; 4B69  58
        jmp dword ptr cs:[9F33h]        ; 4B6A  2EFF2E339F
int09_kbd:
        push ax                         ; 4B6F  50
        push bx                         ; 4B70  53
        push ds                         ; 4B71  1E
        push cs                         ; 4B72  0E
        pop ds                          ; 4B73  1F
        mov bx,1D01h                    ; 4B74  BB011D
        in al,60h                       ; 4B77  E460
        test al,80h                     ; 4B79  A880
        jne L4BD5                       ; 4B7B  7558
        cmp al,bh                       ; 4B7D  3AC7
        jne L4B88                       ; 4B7F  7507
        or byte ptr ds:[8C5Ah],1h       ; 4B81  800E5A8C01
        jmp short L4B91                 ; 4B86  EB09
L4B88:
        cmp al,bl                       ; 4B88  3AC3
        jne L4BED                       ; 4B8A  7561
        or byte ptr ds:[8C5Ah],2h       ; 4B8C  800E5A8C02
L4B91:
        cmp byte ptr ds:[8C5Ah],3h      ; 4B91  803E5A8C03
        jne L4BED                       ; 4B96  7555
        mov byte ptr ds:[8C5Ah],0h      ; 4B98  C6065A8C00
        test byte ptr ds:[9EF9h],7Fh    ; 4B9D  F606F99E7F
        je L4BED                        ; 4BA2  7449
        or byte ptr ds:[9EF9h],80h      ; 4BA4  800EF99E80
        and byte ptr ds:[9CA7h],0FCh    ; 4BA9  8026A79CFC
        test byte ptr ds:[9EF9h],1h     ; 4BAE  F606F99E01
        je L4BED                        ; 4BB3  7438
        test byte ptr ds:[9EF9h],2h     ; 4BB5  F606F99E02
        jne L4BED                       ; 4BBA  7531
        push bp                         ; 4BBC  55
        mov bp,sp                       ; 4BBD  8BEC
        db      81h,4Eh,0Ch,0h,1h                       ; 4BBF  or     WORD PTR [bp+0xc],0x100
        in al,21h                       ; 4BC4  E421
        mov ds:[9F57h],al               ; 4BC6  A2579F
        mov al,0FFh                     ; 4BC9  B0FF
        out 21h,al                      ; 4BCB  E621
        or byte ptr ds:[9EF9h],2h       ; 4BCD  800EF99E02
        pop bp                          ; 4BD2  5D
        jmp short L4BED                 ; 4BD3  EB18
L4BD5:
        or bx,8080h                     ; 4BD5  81CB8080
        cmp al,bh                       ; 4BD9  3AC7
        jne L4BE4                       ; 4BDB  7507
        and byte ptr ds:[8C5Ah],0FEh    ; 4BDD  80265A8CFE
        jmp short L4BED                 ; 4BE2  EB09
L4BE4:
        cmp al,bl                       ; 4BE4  3AC3
        jne L4BED                       ; 4BE6  7505
        and byte ptr ds:[8C5Ah],0FDh    ; 4BE8  80265A8CFD
L4BED:
        pop ds                          ; 4BED  1F
        pop bx                          ; 4BEE  5B
        pop ax                          ; 4BEF  58
        jmp dword ptr cs:[9F37h]        ; 4BF0  2EFF2E379F
L4BF5:
        push bx                         ; 4BF5  53
        push cx                         ; 4BF6  51
        push dx                         ; 4BF7  52
        push di                         ; 4BF8  57
        push si                         ; 4BF9  56
        push es                         ; 4BFA  06
        mov es,word ptr ds:[8C65h]      ; 4BFB  8E06658C
        call L4CAF                      ; 4BFF  E8AD00
L4C02:
        call L5CB2                      ; 4C02  E8AD10
        call L0EF7                      ; 4C05  E8EFC2
        lea dx,ds:[4EB6h]               ; 4C08  8D16B64E
        call L0FB5                      ; 4C0C  E8A6C3
        jb L4C1D                        ; 4C0F  720C
        cmp dh,0FFh                     ; 4C11  80FEFF
        jne L4C19                       ; 4C14  7503
        jmp near ptr L4CA6              ; 4C16  E98D00
L4C19:
        call dx                         ; 4C19  FFD2
        jmp short L4C02                 ; 4C1B  EBE5
L4C1D:
        or al,al                        ; 4C1D  0AC0
        je L4C9E                        ; 4C1F  747D
        cmp byte ptr ds:[9F09h],10h     ; 4C21  803E099F10
        jae L4C6A                       ; 4C26  7342
        call L0FAA                      ; 4C28  E87FC3
        push ax                         ; 4C2B  50
        mov ah,30h                      ; 4C2C  B430
        call L121B                      ; 4C2E  E8EAC5
        pop ax                          ; 4C31  58
        jb L4C63                        ; 4C32  722F
        call L12C5                      ; 4C34  E88EC6
        mov byte ptr es:[di],al         ; 4C37  268805
        push di                         ; 4C3A  57
        db      8Bh,0BFh,0h,0h                          ; 4C3B  mov    di,WORD PTR [bx+0x0]
        mov ah,byte ptr es:[di]         ; 4C3F  268A25
        mov al,byte ptr es:[di+2h]      ; 4C42  268A4502
        call L121B                      ; 4C46  E8D2C5
        mov dh,al                       ; 4C49  8AF0
        mov ah,byte ptr es:[di+4h]      ; 4C4B  268A6504
        mov al,byte ptr es:[di+6h]      ; 4C4F  268A4506
        call L121B                      ; 4C53  E8C5C5
        mov dl,al                       ; 4C56  8AD0
        pop di                          ; 4C58  5F
        mov word ptr [si],dx            ; 4C59  8914
        call L4CFD                      ; 4C5B  E89F00
        call L4CDB                      ; 4C5E  E87A00
        jmp short L4C02                 ; 4C61  EB9F
L4C63:
        mov al,0A3h                     ; 4C63  B0A3
        call L109E                      ; 4C65  E836C4
        jmp short L4C02                 ; 4C68  EB98
L4C6A:
        push ax                         ; 4C6A  50
        and al,0FEh                     ; 4C6B  24FE
        cmp al,30h                      ; 4C6D  3C30
        pop ax                          ; 4C6F  58
        jne L4C96                       ; 4C70  7524
        test al,1h                      ; 4C72  A801
        je L4C80                        ; 4C74  740A
        db      8Bh,87h,2h,0h                           ; 4C76  mov    ax,WORD PTR [bx+0x2]
        or word ptr ds:[9F8Eh],ax       ; 4C7A  09068E9F
        jmp short L4C8B                 ; 4C7E  EB0B
L4C80:
        db      8Bh,87h,2h,0h                           ; 4C80  mov    ax,WORD PTR [bx+0x2]
        xor ax,0FFFFh                   ; 4C84  35FFFF
        and word ptr ds:[9F8Eh],ax      ; 4C87  21068E9F
L4C8B:
        call L4D87                      ; 4C8B  E8F900
        call L4241                      ; 4C8E  E8B0F5
        call L1113                      ; 4C91  E87FC4
        jmp short L4C9B                 ; 4C94  EB05
L4C96:
        mov al,0EDh                     ; 4C96  B0ED
        call L109E                      ; 4C98  E803C4
L4C9B:
        jmp near ptr L4C02              ; 4C9B  E964FF
L4C9E:
        mov al,0FDh                     ; 4C9E  B0FD
        call L109E                      ; 4CA0  E8FBC3
        jmp near ptr L4C02              ; 4CA3  E95CFF
L4CA6:
        mov ah,dl                       ; 4CA6  8AE2
        pop es                          ; 4CA8  07
        pop si                          ; 4CA9  5E
        pop di                          ; 4CAA  5F
        pop dx                          ; 4CAB  5A
        pop cx                          ; 4CAC  59
        pop bx                          ; 4CAD  5B
        ret                             ; 4CAE  C3
L4CAF:
        push ax                         ; 4CAF  50
        push dx                         ; 4CB0  52
        mov bx,0Ah                      ; 4CB1  BB0A00
        nop                             ; 4CB4  90
        mov al,ds:[9F09h]               ; 4CB5  A0099F
        xor ah,ah                       ; 4CB8  32E4
        mul bx                          ; 4CBA  F7E3
        mov bx,ax                       ; 4CBC  8BD8
        add bx,4DC6h                    ; 4CBE  81C3C64D
        db      8Bh,87h,4h,0h                           ; 4CC2  mov    ax,WORD PTR [bx+0x4]
        mov byte ptr ds:[8C5Ch],ah      ; 4CC6  88265C8C
        mov ds:[8C5Dh],al               ; 4CCA  A25D8C
        call L5CB2                      ; 4CCD  E8E20F
        db      8Bh,0B7h,2h,0h                          ; 4CD0  mov    si,WORD PTR [bx+0x2]
        db      8Bh,0BFh,0h,0h                          ; 4CD4  mov    di,WORD PTR [bx+0x0]
        pop dx                          ; 4CD8  5A
        pop ax                          ; 4CD9  58
        ret                             ; 4CDA  C3
L4CDB:
        push ax                         ; 4CDB  50
        push bx                         ; 4CDC  53
        push di                         ; 4CDD  57
        push si                         ; 4CDE  56
        mov si,500h                     ; 4CDF  BE0005
        call L1252                      ; 4CE2  E86DC5
        mov word ptr ds:[9ED5h],bx      ; 4CE5  891ED59E
        call L20A9                      ; 4CE9  E8BDD3
        call L44BF                      ; 4CEC  E8D0F7
        call L4241                      ; 4CEF  E84FF5
        call L4308                      ; 4CF2  E813F6
        call L1113                      ; 4CF5  E81BC4
        pop si                          ; 4CF8  5E
        pop di                          ; 4CF9  5F
        pop bx                          ; 4CFA  5B
        pop ax                          ; 4CFB  58
        ret                             ; 4CFC  C3
L4CFD:
        call L12C5                      ; 4CFD  E8C5C5
L4D00:
        test byte ptr es:[di+3h],8h     ; 4D00  26F6450308
        sti                             ; 4D05  FB
        je L4D14                        ; 4D06  740C
        add di,2h                       ; 4D08  83C702
        inc byte ptr ds:[8C5Ch]         ; 4D0B  FE065C8C
        call L5CB2                      ; 4D0F  E8A00F
        jmp short L4D17                 ; 4D12  EB03
L4D14:
        call L4D87                      ; 4D14  E87000
L4D17:
        xor ax,ax                       ; 4D17  33C0
        ret                             ; 4D19  C3
L4D1A:
        call L12C5                      ; 4D1A  E8A8C5
        test byte ptr es:[di-1h],8h     ; 4D1D  26F645FF08
        sti                             ; 4D22  FB
        je L4D31                        ; 4D23  740C
        sub di,2h                       ; 4D25  83EF02
        dec byte ptr ds:[8C5Ch]         ; 4D28  FE0E5C8C
        call L5CB2                      ; 4D2C  E8830F
        jmp short L4D34                 ; 4D2F  EB03
L4D31:
        call L4D60                      ; 4D31  E82C00
L4D34:
        xor ax,ax                       ; 4D34  33C0
        ret                             ; 4D36  C3
L4D37:
        call L4CAF                      ; 4D37  E875FF
        xor ax,ax                       ; 4D3A  33C0
        ret                             ; 4D3C  C3
L4D3D:
        mov byte ptr ds:[9F09h],0h      ; 4D3D  C606099F00
        call L4CAF                      ; 4D42  E86AFF
        xor ax,ax                       ; 4D45  33C0
        ret                             ; 4D47  C3
L4D48:
        cmp byte ptr ds:[9F09h],10h     ; 4D48  803E099F10
        jae L4D5D                       ; 4D4D  730E
        call L4CAF                      ; 4D4F  E85DFF
        add di,6h                       ; 4D52  83C706
        add byte ptr ds:[8C5Ch],3h      ; 4D55  80065C8C03
        call L5CB2                      ; 4D5A  E8550F
L4D5D:
        xor ax,ax                       ; 4D5D  33C0
        ret                             ; 4D5F  C3
L4D60:
        db      8Ah,87h,8h,0h                           ; 4D60  mov    al,BYTE PTR [bx+0x8]
        mov ds:[9F09h],al               ; 4D64  A2099F
        call L4CAF                      ; 4D67  E845FF
        xor ax,ax                       ; 4D6A  33C0
        ret                             ; 4D6C  C3
L4D6D:
        db      8Ah,87h,6h,0h                           ; 4D6D  mov    al,BYTE PTR [bx+0x6]
        mov ds:[9F09h],al               ; 4D71  A2099F
        call L4CAF                      ; 4D74  E838FF
        xor ax,ax                       ; 4D77  33C0
        ret                             ; 4D79  C3
L4D7A:
        db      8Ah,87h,7h,0h                           ; 4D7A  mov    al,BYTE PTR [bx+0x7]
        mov ds:[9F09h],al               ; 4D7E  A2099F
        call L4CAF                      ; 4D81  E82BFF
        xor ax,ax                       ; 4D84  33C0
        ret                             ; 4D86  C3
L4D87:
        db      8Ah,87h,9h,0h                           ; 4D87  mov    al,BYTE PTR [bx+0x9]
        mov ds:[9F09h],al               ; 4D8B  A2099F
        call L4CAF                      ; 4D8E  E81EFF
        xor ax,ax                       ; 4D91  33C0
        ret                             ; 4D93  C3
L4D94:
        cmp byte ptr ds:[9F09h],0Fh     ; 4D94  803E099F0F
        jb L4DA6                        ; 4D99  720B
        jne L4DA2                       ; 4D9B  7505
        call L4D48                      ; 4D9D  E8A8FF
        jmp short L4DB7                 ; 4DA0  EB15
L4DA2:
        mov al,17h                      ; 4DA2  B017
        jmp short L4DB1                 ; 4DA4  EB0B
L4DA6:
        mov al,0Fh                      ; 4DA6  B00F
        test byte ptr ds:[8C5Dh],2h     ; 4DA8  F6065D8C02
        je L4DB1                        ; 4DAD  7402
        inc al                          ; 4DAF  FEC0
L4DB1:
        mov ds:[9F09h],al               ; 4DB1  A2099F
        call L4CAF                      ; 4DB4  E8F8FE
L4DB7:
        xor ax,ax                       ; 4DB7  33C0
        ret                             ; 4DB9  C3
L4DBA:
        mov al,ds:[8C5Dh]               ; 4DBA  A05D8C
        mov ds:[9F09h],al               ; 4DBD  A2099F
        call L4CAF                      ; 4DC0  E8ECFE
        xor ax,ax                       ; 4DC3  33C0
        ret                             ; 4DC5  C3

        db      6h,0h,6Ch,9Fh,0h,3h,3h,1h,16h,4h,0A6h,0h,72h,9Fh,1h,3h                ; 4DC6
        db      0h,2h,0Eh,5h,46h,1h,78h,9Fh,2h,3h,1h,3h,9h,6h,0E6h,1h                ; 4DD6
        db      7Eh,9Fh,3h,3h,2h,0h,0Dh,7h,1Ah,0h,6Eh,9Fh,0h,0Dh,7h,5h                ; 4DE6
        db      0h,8h,0BAh,0h,74h,9Fh,1h,0Dh,4h,6h,1h,9h,5Ah,1h,7Ah,9Fh                ; 4DF6
        db      2h,0Dh,5h,7h,2h,0Ah,0FAh,1h,80h,9Fh,3h,0Dh,6h,4h,3h,0Bh                ; 4E06
        db      2Eh,0h,70h,9Fh,0h,17h,0Bh,9h,4h,0Ch,0CEh,0h,76h,9Fh,1h,17h                ; 4E16
        db      8h,0Ah,5h,2h,6Eh,1h,7Ch,9Fh,2h,17h,9h,0Bh,6h,0Dh,0Eh,2h                ; 4E26
        db      82h,9Fh,3h,17h,0Ah,8h,7h,0Eh,42h,0h,84h,9Fh,0h,21h,0Dh,0Dh                ; 4E36
        db      8h,0Fh,82h,1h,6Ah,9Fh,2h,21h,0Ch,0Eh,0Ah,3h,22h,2h,68h,9Fh                ; 4E46
        db      3h,21h,0Dh,0Ch,0Bh,10h,8Ah,0h,8Eh,9Fh,0h,45h,14h,14h,0Ch,1h                ; 4E56
        db      54h,2h,0h,8h,3h,3Ah,0Fh,0Fh,0Eh,11h,5Ah,2h,0h,4h,3h,3Dh                ; 4E66
        db      0Fh,0Fh,10h,12h,60h,2h,0h,2h,3h,40h,0Fh,0Fh,11h,13h,66h,2h                ; 4E76
        db      80h,0h,3h,43h,0Fh,0Fh,12h,14h,6Ch,2h,40h,0h,3h,46h,0Fh,0Fh                ; 4E86
        db      13h,15h,72h,2h,10h,0h,3h,49h,0Fh,0Fh,14h,16h,78h,2h,4h,0h                ; 4E96
        db      3h,4Ch,0Fh,0Fh,15h,17h,7Eh,2h,1h,0h,3h,4Fh,0Fh,0Fh,16h,0h                ; 4EA6

T4EB6:
        dw      L3B00                ; 4EB6
        dw      0FF3Bh                ; 4EB8
        dw      3C00h                ; 4EBA
        dw      0FF3Ch                ; 4EBC
        dw      3D00h                ; 4EBE
        dw      0FF3Dh                ; 4EC0
        dw      L3E00                ; 4EC2
        dw      0FF3Eh                ; 4EC4
        dw      L3F00                ; 4EC6
        dw      0FF3Fh                ; 4EC8
        dw      4000h                ; 4ECA
        dw      0FF40h                ; 4ECC
        dw      4100h                ; 4ECE
        dw      0FF42h                ; 4ED0
        dw      L4200                ; 4ED2
        dw      0FF00h                ; 4ED4
        dw      4300h                ; 4ED6
        dw      L4DBA                ; 4ED8
        dw      4400h                ; 4EDA
        dw      L4D94                ; 4EDC
        dw      0Dh                ; 4EDE
        dw      0FF00h                ; 4EE0
        dw      L4D00                ; 4EE2
        dw      L4CFD                ; 4EE4
        dw      L4B00                ; 4EE6
        dw      L4D1A                ; 4EE8
        dw      4700h                ; 4EEA
        dw      L4D37                ; 4EEC
        dw      L7700                ; 4EEE
        dw      L4D3D                ; 4EF0
        dw      4F00h                ; 4EF2
        dw      L4D48                ; 4EF4
        dw      0F00h                ; 4EF6
        dw      L4D60                ; 4EF8
        dw      L4800                ; 4EFA
        dw      L4D6D                ; 4EFC
        dw      L5000                ; 4EFE
        dw      L4D7A                ; 4F00
        dw      9h                ; 4F02
        dw      L4D87                ; 4F04
        dw      0h                ; 4F06
L4F08:
        mov ds:[9F12h],al               ; 4F08  A2129F
        cmp al,1h                       ; 4F0B  3C01
        ja L4F28                        ; 4F0D  7719
        mov byte ptr ds:[8C5Ch],2Eh     ; 4F0F  C6065C8C2E
        mov byte ptr ds:[8C5Dh],6h      ; 4F14  C6065D8C06
        mov si,41Ch                     ; 4F19  BE1C04
        mov byte ptr ds:[9F13h],8h      ; 4F1C  C606139F08
        mov byte ptr ds:[9F14h],0Ah     ; 4F21  C606149F0A
        jmp short L4F95                 ; 4F26  EB6D
L4F28:
        cmp al,2h                       ; 4F28  3C02
        ja L4F45                        ; 4F2A  7719
        mov byte ptr ds:[8C5Ch],0h      ; 4F2C  C6065C8C00
        mov byte ptr ds:[8C5Dh],12h     ; 4F31  C6065D8C12
        mov si,0B40h                    ; 4F36  BE400B
        mov byte ptr ds:[9F13h],10h     ; 4F39  C606139F10
        mov byte ptr ds:[9F14h],5h      ; 4F3E  C606149F05
        jmp short L4F95                 ; 4F43  EB50
L4F45:
        cmp al,3h                       ; 4F45  3C03
        ja L4F92                        ; 4F47  7749
        mov byte ptr ds:[8C5Ch],3Eh     ; 4F49  C6065C8C3E
        mov byte ptr ds:[8C5Dh],12h     ; 4F4E  C6065D8C12
        mov word ptr ds:[9F0Ch],0BBCh   ; 4F53  C7060C9FBC0B
        mov word ptr ds:[9F0Ah],0B40h   ; 4F59  C7060A9F400B
        mov byte ptr ds:[9F13h],10h     ; 4F5F  C606139F10
        mov byte ptr ds:[9F14h],5h      ; 4F64  C606149F05
        mov byte ptr ds:[9F15h],0h      ; 4F69  C606159F00
        mov byte ptr ds:[9F16h],0h      ; 4F6E  C606169F00
        push ax                         ; 4F73  50
        push bx                         ; 4F74  53
        push cx                         ; 4F75  51
        push si                         ; 4F76  56
        push es                         ; 4F77  06
        mov si,word ptr ds:[9F0Ah]      ; 4F78  8B360A9F
        mov cx,1h                       ; 4F7C  B90100
        call L43C8                      ; 4F7F  E846F4
        mov word ptr ds:[9F10h],bx      ; 4F82  891E109F
        mov ax,es                       ; 4F86  8CC0
        mov ds:[9F0Eh],ax               ; 4F88  A30E9F
        pop es                          ; 4F8B  07
        pop si                          ; 4F8C  5E
        pop cx                          ; 4F8D  59
        pop bx                          ; 4F8E  5B
        pop ax                          ; 4F8F  58
        jmp short L4FA7                 ; 4F90  EB15
L4F92:
        jmp near ptr L5092              ; 4F92  E9FD00
L4F95:
        mov word ptr ds:[9F0Ah],si      ; 4F95  89360A9F
        mov word ptr ds:[9F0Ch],si      ; 4F99  89360C9F
        mov byte ptr ds:[9F15h],0FEh    ; 4F9D  C606159FFE
        mov byte ptr ds:[9F16h],0h      ; 4FA2  C606169F00
L4FA7:
        call L5CB2                      ; 4FA7  E8080D
        call L0EF7                      ; 4FAA  E84ABF
        cmp al,0h                       ; 4FAD  3C00
        jne L4FB4                       ; 4FAF  7503
        jmp near ptr L5052              ; 4FB1  E99E00
L4FB4:
        cmp al,0Dh                      ; 4FB4  3C0D
        jne L4FBB                       ; 4FB6  7503
        jmp near ptr L5084              ; 4FB8  E9C900
L4FBB:
        cmp al,9h                       ; 4FBB  3C09
        jne L4FC4                       ; 4FBD  7505
        call L532D                      ; 4FBF  E86B03
        jmp short L4FA7                 ; 4FC2  EBE3
L4FC4:
        mov di,word ptr ds:[9F0Ch]      ; 4FC4  8B3E0C9F
        cmp byte ptr ds:[9F15h],0FEh    ; 4FC8  803E159FFE
        je L5022                        ; 4FCD  7453
        cmp byte ptr ds:[9F15h],0FFh    ; 4FCF  803E159FFF
        je L5005                        ; 4FD4  742F
        cmp byte ptr ds:[9F12h],3h      ; 4FD6  803E129F03
        jne L4FE2                       ; 4FDB  7505
        call L5120                      ; 4FDD  E84001
        jmp short L4FE7                 ; 4FE0  EB05
L4FE2:
        call L50C4                      ; 4FE2  E8DF00
        jb L4FA7                        ; 4FE5  72C0
L4FE7:
        push es                         ; 4FE7  06
        push si                         ; 4FE8  56
        push di                         ; 4FE9  57
        mov si,500h                     ; 4FEA  BE0005
        call L1252                      ; 4FED  E862C2
        mov word ptr ds:[9ED5h],bx      ; 4FF0  891ED59E
        call L20A9                      ; 4FF4  E8B2D0
        call L44BF                      ; 4FF7  E8C5F4
        call L5480                      ; 4FFA  E88304
        pop di                          ; 4FFD  5F
        pop si                          ; 4FFE  5E
        pop es                          ; 4FFF  07
L5000:
        call L5230                      ; 5000  E82D02
        jmp short L4FA7                 ; 5003  EBA2
L5005:
        call L0FAA                      ; 5005  E8A2BF
        mov ah,30h                      ; 5008  B430
        call L121B                      ; 500A  E80EC2
        jae L5013                       ; 500D  7304
        mov al,0A3h                     ; 500F  B0A3
        jmp short L5037                 ; 5011  EB24
L5013:
        call L11BB                      ; 5013  E8A5C1
        mov byte ptr [di-33B6h],al      ; 5016  88854ACC
        call L5480                      ; 501A  E86304
        call L5230                      ; 501D  E81002
        jmp short L4FA7                 ; 5020  EB85
L5022:
        call L0FAA                      ; 5022  E885BF
        cmp al,43h                      ; 5025  3C43
        jb L5035                        ; 5027  720C
        cmp al,47h                      ; 5029  3C47
        jb L503D                        ; 502B  7210
        cmp al,53h                      ; 502D  3C53
        je L503D                        ; 502F  740C
        cmp al,48h                      ; 5031  3C48
        je L503D                        ; 5033  7408
L5035:
        mov al,9Fh                      ; 5035  B09F
L5037:
        call L109E                      ; 5037  E864C0
        jmp near ptr L4FA7              ; 503A  E96AFF
L503D:
        mov di,word ptr ds:[9F0Ah]      ; 503D  8B3E0A9F
        mov byte ptr [di-33B6h],al      ; 5041  88854ACC
        mov word ptr ds:[9F0Ch],di      ; 5045  893E0C9F
        call L5480                      ; 5049  E83404
        call L5230                      ; 504C  E8E101
        jmp near ptr L4FA7              ; 504F  E955FF
L5052:
        lea dx,ds:[5096h]               ; 5052  8D169650
        call L0FB5                      ; 5056  E85CBF
        jb L5065                        ; 5059  720A
        call dx                         ; 505B  FFD2
        cmp ah,0h                       ; 505D  80FC00
        jne L5065                       ; 5060  7503
        jmp near ptr L4FA7              ; 5062  E942FF
L5065:
        cmp ah,47h                      ; 5065  80FC47
        jne L5070                       ; 5068  7506
        mov al,ds:[9F12h]               ; 506A  A0129F
        jmp near ptr L4F08              ; 506D  E998FE
L5070:
        cmp ah,3Ah                      ; 5070  80FC3A
        jb L507C                        ; 5073  7207
        cmp ah,40h                      ; 5075  80FC40
        ja L507C                        ; 5078  7702
        jmp short L5084                 ; 507A  EB08
L507C:
        mov al,85h                      ; 507C  B085
        call L109E                      ; 507E  E81DC0
        jmp near ptr L4FA7              ; 5081  E923FF
L5084:
        mov byte ptr ds:[8C5Ch],6h      ; 5084  C6065C8C06
        mov byte ptr ds:[8C5Dh],5h      ; 5089  C6065D8C05
        call L5CB2                      ; 508E  E8210C
        ret                             ; 5091  C3
L5092:
        call L4BF5                      ; 5092  E860FB
        ret                             ; 5095  C3

T5096:
        dw      4100h                ; 5096
        dw      L5432                ; 5098
        dw      L4200                ; 509A
        dw      L5432                ; 509C
        dw      4300h                ; 509E
        dw      L5432                ; 50A0
        dw      4400h                ; 50A2
        dw      L5432                ; 50A4
        dw      L4D00                ; 50A6
        dw      L5230                ; 50A8
        dw      L4B00                ; 50AA
        dw      L5145                ; 50AC
        dw      0F00h                ; 50AE
        dw      L5343                ; 50B0
        dw      L4800                ; 50B2
        dw      L5364                ; 50B4
        dw      L5000                ; 50B6
        dw      L53A4                ; 50B8
        dw      5100h                ; 50BA
        dw      L53E2                ; 50BC
        dw      L4900                ; 50BE
        dw      L5409                ; 50C0
        dw      0h                ; 50C2
L50C4:
        push ax                         ; 50C4  50
        push bx                         ; 50C5  53
        push dx                         ; 50C6  52
        push si                         ; 50C7  56
        push es                         ; 50C8  06
        call L0FAA                      ; 50C9  E8DEBE
        mov bx,0FF0h                    ; 50CC  BBF00F
        mov ah,30h                      ; 50CF  B430
        test byte ptr ds:[9F15h],1h     ; 50D1  F606159F01
        jne L50DC                       ; 50D6  7504
        db      86h,0E0h                                ; 50D8  xchg   al,ah
        db      86h,0FBh                                ; 50DA  xchg   bl,bh
L50DC:
        call L121B                      ; 50DC  E83CC1
        jb L5114                        ; 50DF  7233
        push ax                         ; 50E1  50
        mov al,ds:[9F16h]               ; 50E2  A0169F
        mul byte ptr ds:[9F13h]         ; 50E5  F626139F
        mov dl,byte ptr ds:[9F15h]      ; 50E9  8A16159F
        shr dl,1                        ; 50ED  D0EA
        add al,dl                       ; 50EF  02C2
        add ax,word ptr ds:[9F10h]      ; 50F1  0306109F
        mov ds:[9F07h],ax               ; 50F5  A3079F
        mov si,ax                       ; 50F8  8BF0
        mov dx,word ptr ds:[9F0Eh]      ; 50FA  8B160E9F
        mov word ptr ds:[9F05h],dx      ; 50FE  8916059F
        mov es,dx                       ; 5102  8EC2
        mov dl,byte ptr es:[si]         ; 5104  268A14
        and dl,bl                       ; 5107  22D3
        pop ax                          ; 5109  58
        or al,dl                        ; 510A  0AC2
        mov dl,0h                       ; 510C  B200
        call L1F0A                      ; 510E  E8F9CD
        clc                             ; 5111  F8
        jmp short L511A                 ; 5112  EB06
L5114:
        mov al,0A3h                     ; 5114  B0A3
        call L109E                      ; 5116  E885BF
        stc                             ; 5119  F9
L511A:
        pop es                          ; 511A  07
        pop si                          ; 511B  5E
        pop dx                          ; 511C  5A
        pop bx                          ; 511D  5B
        pop ax                          ; 511E  58
        ret                             ; 511F  C3
L5120:
        push ax                         ; 5120  50
        push dx                         ; 5121  52
        push ax                         ; 5122  50
        mov al,ds:[9F16h]               ; 5123  A0169F
        mul byte ptr ds:[9F13h]         ; 5126  F626139F
        add al,byte ptr ds:[9F15h]      ; 512A  0206159F
        add ax,word ptr ds:[9F10h]      ; 512E  0306109F
        mov ds:[9F07h],ax               ; 5132  A3079F
        mov ax,ds:[9F0Eh]               ; 5135  A10E9F
        mov ds:[9F05h],ax               ; 5138  A3059F
        pop ax                          ; 513B  58
        xor dl,dl                       ; 513C  32D2
        call L1F0A                      ; 513E  E8C9CD
        clc                             ; 5141  F8
        pop dx                          ; 5142  5A
        pop ax                          ; 5143  58
        ret                             ; 5144  C3
L5145:
        cmp byte ptr ds:[9F15h],0FEh    ; 5145  803E159FFE
        jne L514F                       ; 514A  7503
        jmp near ptr L5203              ; 514C  E9B400
L514F:
        cmp byte ptr ds:[9F15h],0FFh    ; 514F  803E159FFF
        jne L5187                       ; 5154  7531
        cmp byte ptr ds:[9F16h],0FCh    ; 5156  803E169FFC
        je L516D                        ; 515B  7410
        dec byte ptr ds:[9F16h]         ; 515D  FE0E169F
        dec byte ptr ds:[8C5Ch]         ; 5161  FE0E5C8C
        sub word ptr ds:[9F0Ch],2h      ; 5165  832E0C9F02
        jmp near ptr L5208              ; 516A  E99B00
L516D:
        mov byte ptr ds:[9F15h],0FEh    ; 516D  C606159FFE
        mov byte ptr ds:[9F16h],0h      ; 5172  C606169F00
        mov di,word ptr ds:[9F0Ah]      ; 5177  8B3E0A9F
        mov word ptr ds:[9F0Ch],di      ; 517B  893E0C9F
        sub byte ptr ds:[8C5Ch],3h      ; 517F  802E5C8C03
        jmp near ptr L5208              ; 5184  E98100
L5187:
        cmp byte ptr ds:[9F15h],0h      ; 5187  803E159F00
        jne L51FE                       ; 518C  7570
        cmp byte ptr ds:[9F16h],0h      ; 518E  803E169F00
        je L51E3                        ; 5193  744E
        dec byte ptr ds:[9F16h]         ; 5195  FE0E169F
        dec byte ptr ds:[8C5Dh]         ; 5199  FE0E5D8C
        cmp byte ptr ds:[9F12h],1h      ; 519D  803E129F01
        ja L51B5                        ; 51A2  7711
        mov byte ptr ds:[9F15h],0Fh     ; 51A4  C606159F0F
        add byte ptr ds:[8C5Ch],16h     ; 51A9  80065C8C16
        sub word ptr ds:[9F0Ch],74h     ; 51AE  832E0C9F74
        jmp short L5208                 ; 51B3  EB53
L51B5:
        cmp byte ptr ds:[9F12h],2h      ; 51B5  803E129F02
        ja L51CD                        ; 51BA  7711
        mov byte ptr ds:[9F15h],1Fh     ; 51BC  C606159F1F
        add byte ptr ds:[8C5Ch],30h     ; 51C1  80065C8C30
        sub word ptr ds:[9F0Ch],40h     ; 51C6  832E0C9F40
        jmp short L5208                 ; 51CB  EB3B
L51CD:
        cmp byte ptr ds:[9F12h],3h      ; 51CD  803E129F03
        mov byte ptr ds:[9F15h],0Fh     ; 51D2  C606159F0F
        add byte ptr ds:[8C5Ch],11h     ; 51D7  80065C8C11
        sub word ptr ds:[9F0Ch],7Eh     ; 51DC  832E0C9F7E
        jmp short L5208                 ; 51E1  EB25
L51E3:
        cmp byte ptr ds:[9F12h],3h      ; 51E3  803E129F03
        je L5203                        ; 51E8  7419
        dec byte ptr ds:[9F15h]         ; 51EA  FE0E159F
        dec byte ptr ds:[9F16h]         ; 51EE  FE0E169F
        sub byte ptr ds:[8C5Ch],5h      ; 51F2  802E5C8C05
        sub word ptr ds:[9F0Ch],0Ah     ; 51F7  832E0C9F0A
        jmp short L5208                 ; 51FC  EB0A
L51FE:
        call L520B                      ; 51FE  E80A00
        jmp short L5208                 ; 5201  EB05
L5203:
        mov al,83h                      ; 5203  B083
        call L109E                      ; 5205  E896BE
L5208:
        xor ax,ax                       ; 5208  33C0
        ret                             ; 520A  C3
L520B:
        push ax                         ; 520B  50
        push cx                         ; 520C  51
        push di                         ; 520D  57
        mov di,word ptr ds:[9F0Ch]      ; 520E  8B3E0C9F
        mov cx,0h                       ; 5212  B90000
        dec byte ptr ds:[9F15h]         ; 5215  FE0E159F
L5219:
        sub di,2h                       ; 5219  83EF02
        inc cx                          ; 521C  41
        test byte ptr [di-33B5h],8h     ; 521D  F6854BCC08
        je L5219                        ; 5222  74F5
        sub byte ptr ds:[8C5Ch],cl      ; 5224  280E5C8C
        mov word ptr ds:[9F0Ch],di      ; 5228  893E0C9F
        pop di                          ; 522C  5F
        pop cx                          ; 522D  59
        pop ax                          ; 522E  58
        ret                             ; 522F  C3
L5230:
        push cx                         ; 5230  51
        push si                         ; 5231  56
        cmp byte ptr ds:[9F15h],0FEh    ; 5232  803E159FFE
        je L5281                        ; 5237  7448
        cmp byte ptr ds:[9F15h],0FFh    ; 5239  803E159FFF
        jne L5296                       ; 523E  7556
        cmp byte ptr ds:[9F16h],0FFh    ; 5240  803E169FFF
        je L5257                        ; 5245  7410
        inc byte ptr ds:[9F16h]         ; 5247  FE06169F
        inc byte ptr ds:[8C5Ch]         ; 524B  FE065C8C
        add word ptr ds:[9F0Ch],2h      ; 524F  83060C9F02
        jmp near ptr L5303              ; 5254  E9AC00
L5257:
        inc byte ptr ds:[9F15h]         ; 5257  FE06159F
        inc byte ptr ds:[9F16h]         ; 525B  FE06169F
        add byte ptr ds:[8C5Ch],5h      ; 525F  80065C8C05
        add word ptr ds:[9F0Ch],0Ah     ; 5264  83060C9F0A
        mov si,word ptr ds:[9F0Ah]      ; 5269  8B360A9F
        mov cx,1h                       ; 526D  B90100
        push es                         ; 5270  06
        call L43C8                      ; 5271  E854F1
        mov word ptr ds:[9F10h],bx      ; 5274  891E109F
        mov ax,es                       ; 5278  8CC0
        mov ds:[9F0Eh],ax               ; 527A  A30E9F
        pop es                          ; 527D  07
        jmp near ptr L5303              ; 527E  E98200
L5281:
        inc byte ptr ds:[9F15h]         ; 5281  FE06159F
        mov byte ptr ds:[9F16h],0FCh    ; 5285  C606169FFC
        add byte ptr ds:[8C5Ch],3h      ; 528A  80065C8C03
        add word ptr ds:[9F0Ch],6h      ; 528F  83060C9F06
        jmp short L5303                 ; 5294  EB6D
L5296:
        mov al,ds:[9F13h]               ; 5296  A0139F
        cmp byte ptr ds:[9F12h],3h      ; 5299  803E129F03
        je L52A2                        ; 529E  7402
        shl al,1                        ; 52A0  D0E0
L52A2:
        dec al                          ; 52A2  FEC8
        cmp byte ptr ds:[9F15h],al      ; 52A4  3806159F
        jne L52F9                       ; 52A8  754F
        mov al,ds:[9F14h]               ; 52AA  A0149F
        dec al                          ; 52AD  FEC8
        cmp byte ptr ds:[9F16h],al      ; 52AF  3806169F
        je L52FE                        ; 52B3  7449
        inc byte ptr ds:[9F16h]         ; 52B5  FE06169F
        inc byte ptr ds:[8C5Dh]         ; 52B9  FE065D8C
        mov byte ptr ds:[9F15h],0h      ; 52BD  C606159F00
        cmp byte ptr ds:[9F12h],1h      ; 52C2  803E129F01
        ja L52D5                        ; 52C7  770C
        sub byte ptr ds:[8C5Ch],16h     ; 52C9  802E5C8C16
        add word ptr ds:[9F0Ch],74h     ; 52CE  83060C9F74
        jmp short L5303                 ; 52D3  EB2E
L52D5:
        cmp byte ptr ds:[9F12h],2h      ; 52D5  803E129F02
        ja L52E8                        ; 52DA  770C
        sub byte ptr ds:[8C5Ch],30h     ; 52DC  802E5C8C30
        add word ptr ds:[9F0Ch],40h     ; 52E1  83060C9F40
        jmp short L5303                 ; 52E6  EB1B
L52E8:
        cmp byte ptr ds:[9F12h],3h      ; 52E8  803E129F03
        sub byte ptr ds:[8C5Ch],11h     ; 52ED  802E5C8C11
        add word ptr ds:[9F0Ch],7Eh     ; 52F2  83060C9F7E
        jmp short L5303                 ; 52F7  EB0A
L52F9:
        call L5308                      ; 52F9  E80C00
        jmp short L5303                 ; 52FC  EB05
L52FE:
        mov al,83h                      ; 52FE  B083
L5300:
        call L109E                      ; 5300  E89BBD
L5303:
        xor ax,ax                       ; 5303  33C0
        pop si                          ; 5305  5E
        pop cx                          ; 5306  59
        ret                             ; 5307  C3
L5308:
        push ax                         ; 5308  50
        push cx                         ; 5309  51
        push di                         ; 530A  57
        mov di,word ptr ds:[9F0Ch]      ; 530B  8B3E0C9F
        mov cx,0h                       ; 530F  B90000
        inc byte ptr ds:[9F15h]         ; 5312  FE06159F
L5316:
        add di,2h                       ; 5316  83C702
        inc cx                          ; 5319  41
        test byte ptr [di-33B5h],8h     ; 531A  F6854BCC08
        je L5316                        ; 531F  74F5
        add byte ptr ds:[8C5Ch],cl      ; 5321  000E5C8C
        mov word ptr ds:[9F0Ch],di      ; 5325  893E0C9F
        pop di                          ; 5329  5F
        pop cx                          ; 532A  59
        pop ax                          ; 532B  58
        ret                             ; 532C  C3
L532D:
        push di                         ; 532D  57
L532E:
        mov di,word ptr ds:[9F0Ch]      ; 532E  8B3E0C9F
        test byte ptr [di-33B3h],8h     ; 5332  F6854DCC08
        je L533E                        ; 5337  7405
        call L5230                      ; 5339  E8F4FE
        jmp short L532E                 ; 533C  EBF0
L533E:
        call L5230                      ; 533E  E8EFFE
        pop di                          ; 5341  5F
        ret                             ; 5342  C3
L5343:
        push di                         ; 5343  57
L5344:
        mov di,word ptr ds:[9F0Ch]      ; 5344  8B3E0C9F
        test byte ptr [di-33B7h],8h     ; 5348  F68549CC08
        je L5354                        ; 534D  7405
        call L5145                      ; 534F  E8F3FD
        jmp short L5344                 ; 5352  EBF0
L5354:
        call L5145                      ; 5354  E8EEFD
        mov di,word ptr ds:[9F0Ch]      ; 5357  8B3E0C9F
        test byte ptr [di-33B7h],8h     ; 535B  F68549CC08
        jne L5354                       ; 5360  75F2
        pop di                          ; 5362  5F
        ret                             ; 5363  C3
L5364:
        push bx                         ; 5364  53
        push cx                         ; 5365  51
        push di                         ; 5366  57
        push si                         ; 5367  56
        mov di,word ptr ds:[9F0Ch]      ; 5368  8B3E0C9F
        sub di,0A0h                     ; 536C  81EFA000
        test byte ptr [di-33B5h],8h     ; 5370  F6854BCC08
        je L5385                        ; 5375  740E
        mov word ptr ds:[9F0Ch],di      ; 5377  893E0C9F
        dec byte ptr ds:[9F16h]         ; 537B  FE0E169F
        dec byte ptr ds:[8C5Dh]         ; 537F  FE0E5D8C
        jmp short L539D                 ; 5383  EB18
L5385:
        mov cx,1h                       ; 5385  B90100
        mov si,word ptr ds:[9F0Ah]      ; 5388  8B360A9F
        push es                         ; 538C  06
        call L43C8                      ; 538D  E838F0
        pop es                          ; 5390  07
        mov al,ds:[9F13h]               ; 5391  A0139F
        xor ah,ah                       ; 5394  32E4
        sub bx,ax                       ; 5396  2BD8
        mov ax,bx                       ; 5398  8BC3
        call L5459                      ; 539A  E8BC00
L539D:
        xor ax,ax                       ; 539D  33C0
        pop si                          ; 539F  5E
        pop di                          ; 53A0  5F
        pop cx                          ; 53A1  59
        pop bx                          ; 53A2  5B
        ret                             ; 53A3  C3
L53A4:
        push bx                         ; 53A4  53
        push cx                         ; 53A5  51
        push di                         ; 53A6  57
        push si                         ; 53A7  56
        mov di,word ptr ds:[9F0Ch]      ; 53A8  8B3E0C9F
        add di,0A0h                     ; 53AC  81C7A000
        test byte ptr [di-33B5h],8h     ; 53B0  F6854BCC08
        je L53C5                        ; 53B5  740E
        mov word ptr ds:[9F0Ch],di      ; 53B7  893E0C9F
        inc byte ptr ds:[9F16h]         ; 53BB  FE06169F
        inc byte ptr ds:[8C5Dh]         ; 53BF  FE065D8C
        jmp short L53DB                 ; 53C3  EB16
L53C5:
        mov cx,1h                       ; 53C5  B90100
        mov si,word ptr ds:[9F0Ah]      ; 53C8  8B360A9F
        push es                         ; 53CC  06
        call L43C8                      ; 53CD  E8F8EF
        pop es                          ; 53D0  07
        mov al,ds:[9F13h]               ; 53D1  A0139F
        xor ah,ah                       ; 53D4  32E4
        add ax,bx                       ; 53D6  03C3
        call L5459                      ; 53D8  E87E00
L53DB:
        xor ax,ax                       ; 53DB  33C0
        pop si                          ; 53DD  5E
        pop di                          ; 53DE  5F
        pop cx                          ; 53DF  59
        pop bx                          ; 53E0  5B
        ret                             ; 53E1  C3
L53E2:
        push bx                         ; 53E2  53
        push cx                         ; 53E3  51
        push di                         ; 53E4  57
        push si                         ; 53E5  56
        mov si,word ptr ds:[9F0Ah]      ; 53E6  8B360A9F
        mov cl,byte ptr ds:[9F14h]      ; 53EA  8A0E149F
        xor ch,ch                       ; 53EE  32ED
        dec cx                          ; 53F0  49
        push es                         ; 53F1  06
        call L43C8                      ; 53F2  E8D3EF
        pop es                          ; 53F5  07
        mov al,ds:[9F13h]               ; 53F6  A0139F
        mul byte ptr ds:[9F14h]         ; 53F9  F626149F
        add ax,bx                       ; 53FD  03C3
        call L5459                      ; 53FF  E85700
        xor ax,ax                       ; 5402  33C0
        pop si                          ; 5404  5E
        pop di                          ; 5405  5F
        pop cx                          ; 5406  59
        pop bx                          ; 5407  5B
        ret                             ; 5408  C3
L5409:
        push bx                         ; 5409  53
        push cx                         ; 540A  51
        push di                         ; 540B  57
        push si                         ; 540C  56
        mov si,word ptr ds:[9F0Ah]      ; 540D  8B360A9F
        mov cl,byte ptr ds:[9F14h]      ; 5411  8A0E149F
        xor ch,ch                       ; 5415  32ED
        dec cx                          ; 5417  49
        push es                         ; 5418  06
        call L43C8                      ; 5419  E8ACEF
        pop es                          ; 541C  07
        mov al,ds:[9F13h]               ; 541D  A0139F
        mul byte ptr ds:[9F14h]         ; 5420  F626149F
        sub bx,ax                       ; 5424  2BD8
        mov ax,bx                       ; 5426  8BC3
        call L5459                      ; 5428  E82E00
        xor ax,ax                       ; 542B  33C0
        pop si                          ; 542D  5E
        pop di                          ; 542E  5F
        pop cx                          ; 542F  59
        pop bx                          ; 5430  5B
        ret                             ; 5431  C3
L5432:
        sub ah,41h                      ; 5432  80EC41
        mov bl,byte ptr ds:[9F12h]      ; 5435  8A1E129F
        dec bl                          ; 5439  FECB
        shl bl,1                        ; 543B  D0E3
        shl bl,1                        ; 543D  D0E3
        xor bh,bh                       ; 543F  32FF
        add bl,ah                       ; 5441  02DC
        mov al,byte ptr [bx-60E9h]      ; 5443  8A87179F
        mov ah,al                       ; 5447  8AE0
        cmp al,0Fh                      ; 5449  3C0F
        ja L5456                        ; 544B  7709
        je L5458                        ; 544D  7409
        mov ah,47h                      ; 544F  B447
        mov ds:[9F12h],al               ; 5451  A2129F
        jmp short L5458                 ; 5454  EB02
L5456:
        mov al,0h                       ; 5456  B000
L5458:
        ret                             ; 5458  C3
L5459:
        push di                         ; 5459  57
        mov ds:[9F10h],ax               ; 545A  A3109F
        mov di,word ptr ds:[9F0Ah]      ; 545D  8B3E0A9F
        push ax                         ; 5461  50
        db      86h,0E0h                                ; 5462  xchg   al,ah
        call L11BB                      ; 5464  E854BD
        mov byte ptr [di-33B0h],ah      ; 5467  88A550CC
        mov byte ptr [di-33AEh],al      ; 546B  888552CC
        pop ax                          ; 546F  58
        call L11BB                      ; 5470  E848BD
        mov byte ptr [di-33ACh],ah      ; 5473  88A554CC
        mov byte ptr [di-33AAh],al      ; 5477  888556CC
        call L5480                      ; 547B  E80200
        pop di                          ; 547E  5F
        ret                             ; 547F  C3
L5480:
        call L4308                      ; 5480  E885EE
        call L1113                      ; 5483  E88DBC
        ret                             ; 5486  C3
L5487:
        call L08B5                      ; 5487  E82BB4
        xor ax,ax                       ; 548A  33C0
        ret                             ; 548C  C3
L548D:
        push di                         ; 548D  57
        cld                             ; 548E  FC
        call L12C5                      ; 548F  E833BE
L5492:
        test byte ptr es:[di+1h],8h     ; 5492  26F6450108
        je L549D                        ; 5497  7404
        stosb                           ; 5499  AA
        inc di                          ; 549A  47
        jmp short L5492                 ; 549B  EBF5
L549D:
        sti                             ; 549D  FB
        pop di                          ; 549E  5F
        ret                             ; 549F  C3
L54A0:
        call L54A9                      ; 54A0  E80600
        jae L54A8                       ; 54A3  7303
        call L109E                      ; 54A5  E8F6BB
L54A8:
        ret                             ; 54A8  C3
L54A9:
        call L12C5                      ; 54A9  E819BE
        test byte ptr es:[di-1h],8h     ; 54AC  26F645FF08
        je L54D1                        ; 54B1  741E
        test byte ptr es:[di+3h],8h     ; 54B3  26F6450308
        jne L54BE                       ; 54B8  7504
        mov byte ptr es:[di],20h        ; 54BA  26C60520
L54BE:
        dec byte ptr ds:[8C5Ch]         ; 54BE  FE0E5C8C
        sub di,2h                       ; 54C2  83EF02
        mov byte ptr es:[di],20h        ; 54C5  26C60520
        call L5CB2                      ; 54C9  E8E607
        sti                             ; 54CC  FB
        xor ax,ax                       ; 54CD  33C0
        jmp short L54D5                 ; 54CF  EB04
L54D1:
        sti                             ; 54D1  FB
        mov al,83h                      ; 54D2  B083
        stc                             ; 54D4  F9
L54D5:
        ret                             ; 54D5  C3
L54D6:
        call L54DF                      ; 54D6  E80600
        jae L54DE                       ; 54D9  7303
        call L109E                      ; 54DB  E8C0BB
L54DE:
        ret                             ; 54DE  C3
L54DF:
        call L12C5                      ; 54DF  E8E3BD
        test byte ptr es:[di-1h],8h     ; 54E2  26F645FF08
        je L54F8                        ; 54E7  740F
        dec byte ptr ds:[8C5Ch]         ; 54E9  FE0E5C8C
        sub di,2h                       ; 54ED  83EF02
        call L5CB2                      ; 54F0  E8BF07
        sti                             ; 54F3  FB
        xor ax,ax                       ; 54F4  33C0
        jmp short L54FC                 ; 54F6  EB04
L54F8:
        sti                             ; 54F8  FB
        mov al,83h                      ; 54F9  B083
        stc                             ; 54FB  F9
L54FC:
        ret                             ; 54FC  C3
L54FD:
        call L5506                      ; 54FD  E80600
        jae L5505                       ; 5500  7303
        call L109E                      ; 5502  E899BB
L5505:
        ret                             ; 5505  C3
L5506:
        call L12C5                      ; 5506  E8BCBD
        test byte ptr es:[di+3h],8h     ; 5509  26F6450308
        je L551F                        ; 550E  740F
        add di,2h                       ; 5510  83C702
        inc byte ptr ds:[8C5Ch]         ; 5513  FE065C8C
        call L5CB2                      ; 5517  E89807
        sti                             ; 551A  FB
        xor ax,ax                       ; 551B  33C0
        jmp short L5523                 ; 551D  EB04
L551F:
        sti                             ; 551F  FB
        mov al,83h                      ; 5520  B083
        stc                             ; 5522  F9
L5523:
        ret                             ; 5523  C3
L5524:
        call L552D                      ; 5524  E80600
        jae L552C                       ; 5527  7303
        call L109E                      ; 5529  E872BB
L552C:
        ret                             ; 552C  C3
L552D:
        cmp al,20h                      ; 552D  3C20
        jb L5558                        ; 552F  7227
        cmp al,7Eh                      ; 5531  3C7E
        jg L5558                        ; 5533  7F23
        call L55FE                      ; 5535  E8C600
        call L12C5                      ; 5538  E88ABD
        mov byte ptr es:[di],al         ; 553B  268805
        test byte ptr es:[di+3h],8h     ; 553E  26F6450308
        je L5554                        ; 5543  740F
        add di,2h                       ; 5545  83C702
        inc byte ptr ds:[8C5Ch]         ; 5548  FE065C8C
        call L5CB2                      ; 554C  E86307
        sti                             ; 554F  FB
        xor ax,ax                       ; 5550  33C0
        jmp short L555C                 ; 5552  EB08
L5554:
        mov al,83h                      ; 5554  B083
        jmp short L555A                 ; 5556  EB02
L5558:
        mov al,85h                      ; 5558  B085
L555A:
        sti                             ; 555A  FB
        stc                             ; 555B  F9
L555C:
        ret                             ; 555C  C3
L555D:
        mov es,word ptr ds:[8C65h]      ; 555D  8E06658C
        mov byte ptr ds:[8C5Dh],5h      ; 5561  C6065D8C05
        mov cx,25h                      ; 5566  B92500
        dec cx                          ; 5569  49
        mov di,32Ch                     ; 556A  BF2C03
        add di,cx                       ; 556D  03F9
        add di,cx                       ; 556F  03F9
        add cx,2h                       ; 5571  83C102
        mov ax,0A20h                    ; 5574  B8200A
        std                             ; 5577  FD
        call L12C5                      ; 5578  E84ABD
        repe scasw                      ; 557B  F3AF
        cld                             ; 557D  FC
        jcxz L55A1                      ; 557E  E321
        add di,2h                       ; 5580  83C702
        test byte ptr es:[di+3h],8h     ; 5583  26F6450308
        je L558D                        ; 5588  7403
        add di,2h                       ; 558A  83C702
L558D:
        push di                         ; 558D  57
        sti                             ; 558E  FB
        sub di,32Ch                     ; 558F  81EF2C03
        shr di,1                        ; 5593  D1EF
        mov cx,di                       ; 5595  8BCF
        add cl,6h                       ; 5597  80C106
        mov byte ptr ds:[8C5Ch],cl      ; 559A  880E5C8C
        pop di                          ; 559E  5F
        jmp short L55AA                 ; 559F  EB09
L55A1:
        sti                             ; 55A1  FB
        mov di,32Ch                     ; 55A2  BF2C03
        mov byte ptr ds:[8C5Ch],6h      ; 55A5  C6065C8C06
L55AA:
        call L5CB2                      ; 55AA  E80507
        xor ax,ax                       ; 55AD  33C0
        ret                             ; 55AF  C3
L55B0:
        mov es,word ptr ds:[8C65h]      ; 55B0  8E06658C
        mov di,32Ch                     ; 55B4  BF2C03
        mov cx,25h                      ; 55B7  B92500
        mov byte ptr ds:[8C5Ch],6h      ; 55BA  C6065C8C06
        mov byte ptr ds:[8C5Dh],5h      ; 55BF  C6065D8C05
        call L5CB2                      ; 55C4  E8EB06
        xor ax,ax                       ; 55C7  33C0
        ret                             ; 55C9  C3
L55CA:
        test byte ptr ds:[8C62h],1h     ; 55CA  F606628C01
        je L55D6                        ; 55CF  7405
        call L55F4                      ; 55D1  E82000
        jmp short L55F1                 ; 55D4  EB1B
L55D6:
        push bx                         ; 55D6  53
        push cx                         ; 55D7  51
        mov byte ptr ds:[8C62h],1h      ; 55D8  C606628C01
        mov ah,1h                       ; 55DD  B401
        mov cx,50Bh                     ; 55DF  B90B05
        cmp word ptr ds:[8C65h],0B000h  ; 55E2  813E658C00B0
        je L55ED                        ; 55E8  7403
        mov cx,407h                     ; 55EA  B90704
L55ED:
        int 10h                         ; 55ED  CD10
        pop cx                          ; 55EF  59
        pop bx                          ; 55F0  5B
L55F1:
        xor ax,ax                       ; 55F1  33C0
        ret                             ; 55F3  C3
L55F4:
        mov byte ptr ds:[8C62h],0h      ; 55F4  C606628C00
        call L5CDE                      ; 55F9  E8E206
        clc                             ; 55FC  F8
        ret                             ; 55FD  C3
L55FE:
        test byte ptr ds:[8C62h],1h     ; 55FE  F606628C01
        je L563D                        ; 5603  7438
        push ax                         ; 5605  50
        push bx                         ; 5606  53
        push cx                         ; 5607  51
        push di                         ; 5608  57
        push si                         ; 5609  56
        push ds                         ; 560A  1E
        push es                         ; 560B  06
        mov ax,ds:[8C65h]               ; 560C  A1658C
        mov es,ax                       ; 560F  8EC0
        mov ds,ax                       ; 5611  8ED8
        mov cx,50h                      ; 5613  B95000
        mov bx,0h                       ; 5616  BB0000
        call L12C5                      ; 5619  E8A9BC
L561C:
        test byte ptr [di+3h],8h        ; 561C  F6450308
        je L5628                        ; 5620  7406
        add di,2h                       ; 5622  83C702
        inc bx                          ; 5625  43
        loop L561C                      ; 5626  E2F4
L5628:
        mov cx,bx                       ; 5628  8BCB
        jcxz L5635                      ; 562A  E309
        std                             ; 562C  FD
        mov si,di                       ; 562D  8BF7
        sub si,2h                       ; 562F  83EE02
        rep movsw                       ; 5632  F3A5
        cld                             ; 5634  FC
L5635:
        sti                             ; 5635  FB
        pop es                          ; 5636  07
        pop ds                          ; 5637  1F
        pop si                          ; 5638  5E
        pop di                          ; 5639  5F
        pop cx                          ; 563A  59
        pop bx                          ; 563B  5B
        pop ax                          ; 563C  58
L563D:
        clc                             ; 563D  F8
        ret                             ; 563E  C3
L563F:
        push cx                         ; 563F  51
        push di                         ; 5640  57
        push si                         ; 5641  56
        push es                         ; 5642  06
        push ds                         ; 5643  1E
        mov ax,ds:[8C65h]               ; 5644  A1658C
        mov es,ax                       ; 5647  8EC0
        mov ds,ax                       ; 5649  8ED8
        call L12C5                      ; 564B  E877BC
        test byte ptr [di+3h],8h        ; 564E  F6450308
        je L5662                        ; 5652  740E
        mov si,di                       ; 5654  8BF7
        add si,2h                       ; 5656  83C602
        cld                             ; 5659  FC
L565A:
        lodsw                           ; 565A  AD
        stosw                           ; 565B  AB
        test byte ptr [di+3h],8h        ; 565C  F6450308
        jne L565A                       ; 5660  75F8
L5662:
        mov byte ptr [di],20h           ; 5662  C60520
        sti                             ; 5665  FB
        pop ds                          ; 5666  1F
        pop es                          ; 5667  07
        pop si                          ; 5668  5E
        pop di                          ; 5669  5F
        pop cx                          ; 566A  59
        xor ax,ax                       ; 566B  33C0
        ret                             ; 566D  C3
L566E:
        dec cl                          ; 566E  FEC9
        je L5691                        ; 5670  741F
        call L12C5                      ; 5672  E850BC
        test byte ptr es:[di+3h],8h     ; 5675  26F6450308
        jne L5684                       ; 567A  7508
        add di,2h                       ; 567C  83C702
        add byte ptr ds:[8C5Ch],1h      ; 567F  80065C8C01
L5684:
        add di,2h                       ; 5684  83C702
        add byte ptr ds:[8C5Ch],1h      ; 5687  80065C8C01
        call L5CB2                      ; 568C  E82306
        jmp short L5694                 ; 568F  EB03
L5691:
        stc                             ; 5691  F9
        jmp short L5695                 ; 5692  EB01
L5694:
        clc                             ; 5694  F8
L5695:
        sti                             ; 5695  FB
        ret                             ; 5696  C3
L5697:
        push ax                         ; 5697  50
        cmp ch,cl                       ; 5698  3AE9
        je L56CC                        ; 569A  7430
        call L12C5                      ; 569C  E826BC
        inc cl                          ; 569F  FEC1
        test byte ptr es:[di-1h],8h     ; 56A1  26F645FF08
        jne L56B4                       ; 56A6  750C
        cmp ch,cl                       ; 56A8  3AE9
        je L56CC                        ; 56AA  7420
        sub di,2h                       ; 56AC  83EF02
        sub byte ptr ds:[8C5Ch],1h      ; 56AF  802E5C8C01
L56B4:
        sub di,2h                       ; 56B4  83EF02
        sub byte ptr ds:[8C5Ch],1h      ; 56B7  802E5C8C01
        call L5CB2                      ; 56BC  E8F305
        mov ax,ds:[8C63h]               ; 56BF  A1638C
        cmp al,8h                       ; 56C2  3C08
        jne L56CF                       ; 56C4  7509
        mov byte ptr es:[di],20h        ; 56C6  26C60520
        jmp short L56CF                 ; 56CA  EB03
L56CC:
        stc                             ; 56CC  F9
        jmp short L56D0                 ; 56CD  EB01
L56CF:
        clc                             ; 56CF  F8
L56D0:
        sti                             ; 56D0  FB
        pop ax                          ; 56D1  58
        ret                             ; 56D2  C3
L56D3:
        push ax                         ; 56D3  50
        push si                         ; 56D4  56
        cmp ch,cl                       ; 56D5  3AE9
        je L56E6                        ; 56D7  740D
        call L7320                      ; 56D9  E8441C
        mov ch,cl                       ; 56DC  8AE9
        mov al,byte ptr [bx]            ; 56DE  8A07
        mov ds:[8C5Ch],al               ; 56E0  A25C8C
        call L5CB2                      ; 56E3  E8CC05
L56E6:
        pop si                          ; 56E6  5E
        pop ax                          ; 56E7  58
        ret                             ; 56E8  C3
L56E9:
        push ax                         ; 56E9  50
        push si                         ; 56EA  56
        call L7320                      ; 56EB  E8321C
        push cx                         ; 56EE  51
        mov al,byte ptr [bx]            ; 56EF  8A07
        mov ds:[8C5Ch],al               ; 56F1  A25C8C
        mov ax,ds:[0A02Ah]              ; 56F4  A12AA0
        cmp al,0h                       ; 56F7  3C00
        jne L5702                       ; 56F9  7507
        add di,2h                       ; 56FB  83C702
        inc byte ptr ds:[8C5Ch]         ; 56FE  FE065C8C
L5702:
        cmp al,1h                       ; 5702  3C01
        je L570B                        ; 5704  7405
        mov ax,2020h                    ; 5706  B82020
        jmp short L570E                 ; 5709  EB03
L570B:
        mov ax,202Eh                    ; 570B  B82E20
L570E:
        dec cx                          ; 570E  49
        add byte ptr ds:[8C5Ch],cl      ; 570F  000E5C8C
        add di,cx                       ; 5713  03F9
        add di,cx                       ; 5715  03F9
        jcxz L5743                      ; 5717  E32A
        inc cx                          ; 5719  41
        call L12C5                      ; 571A  E8A8BB
L571D:
        cmp byte ptr es:[di],al         ; 571D  263805
        je L5727                        ; 5720  7405
        cmp byte ptr es:[di],ah         ; 5722  263825
        jne L5750                       ; 5725  7529
L5727:
        test byte ptr es:[di-1h],8h     ; 5727  26F645FF08
        jne L573A                       ; 572C  750C
        cmp cx,1h                       ; 572E  83F901
        je L5743                        ; 5731  7410
        sub di,2h                       ; 5733  83EF02
        dec byte ptr ds:[8C5Ch]         ; 5736  FE0E5C8C
L573A:
        sub di,2h                       ; 573A  83EF02
        dec byte ptr ds:[8C5Ch]         ; 573D  FE0E5C8C
        loop L571D                      ; 5741  E2DA
L5743:
        pop cx                          ; 5743  59
        call L7320                      ; 5744  E8D91B
        mov ch,cl                       ; 5747  8AE9
        mov al,byte ptr [bx]            ; 5749  8A07
        mov ds:[8C5Ch],al               ; 574B  A25C8C
        jmp short L5769                 ; 574E  EB19
L5750:
        dec cx                          ; 5750  49
        mov ax,cx                       ; 5751  8BC1
        pop cx                          ; 5753  59
        mov ch,cl                       ; 5754  8AE9
        sub cl,al                       ; 5756  2AC8
        test byte ptr es:[di+3h],8h     ; 5758  26F6450308
        je L5769                        ; 575D  740A
        add di,2h                       ; 575F  83C702
        add byte ptr ds:[8C5Ch],1h      ; 5762  80065C8C01
        dec cl                          ; 5767  FEC9
L5769:
        sti                             ; 5769  FB
        call L5CB2                      ; 576A  E84505
        pop si                          ; 576D  5E
        pop ax                          ; 576E  58
        ret                             ; 576F  C3
L5770:
        push ax                         ; 5770  50
        mov ax,ds:[0A02Ah]              ; 5771  A12AA0
        cmp al,0h                       ; 5774  3C00
        jne L5796                       ; 5776  751E
        cmp cl,4h                       ; 5778  80F904
        jbe L5796                       ; 577B  7619
        push si                         ; 577D  56
        call L7320                      ; 577E  E89F1B
        mov ch,cl                       ; 5781  8AE9
        mov cl,4h                       ; 5783  B104
        mov al,byte ptr [bx]            ; 5785  8A07
        add al,5h                       ; 5787  0405
        mov ds:[8C5Ch],al               ; 5789  A25C8C
        call L5CB2                      ; 578C  E82305
        add di,0Ah                      ; 578F  83C70A
        pop si                          ; 5792  5E
        clc                             ; 5793  F8
        jmp short L5797                 ; 5794  EB01
L5796:
        stc                             ; 5796  F9
L5797:
        pop ax                          ; 5797  58
        ret                             ; 5798  C3
L5799:
        push ax                         ; 5799  50
        mov ax,ds:[0A02Ah]              ; 579A  A12AA0
        cmp al,0h                       ; 579D  3C00
        jne L57C2                       ; 579F  7521
        cmp cl,5h                       ; 57A1  80F905
        jae L57C2                       ; 57A4  731C
        push si                         ; 57A6  56
        call L7279                      ; 57A7  E8CF1A
        mov ch,byte ptr [bx+1h]         ; 57AA  8A6F01
        mov al,ds:[0A026h]              ; 57AD  A026A0
        mov ds:[8C5Ch],al               ; 57B0  A25C8C
        call L5CB2                      ; 57B3  E8FC04
        mov di,word ptr ds:[0A027h]     ; 57B6  8B3E27A0
        mov cl,byte ptr ds:[0A029h]     ; 57BA  8A0E29A0
        pop si                          ; 57BE  5E
        clc                             ; 57BF  F8
        jmp short L57C3                 ; 57C0  EB01
L57C2:
        stc                             ; 57C2  F9
L57C3:
        pop ax                          ; 57C3  58
        ret                             ; 57C4  C3
L57C5:
        push di                         ; 57C5  57
        push es                         ; 57C6  06
        lea di,ds:[0A663h]              ; 57C7  8D3E63A6
        call L0FD8                      ; 57CB  E80AB8
        jae L57D3                       ; 57CE  7303
        jmp short L5833                 ; 57D0  EB61

        db      90h                ; 57D2
L57D3:
        call L1015                      ; 57D3  E83FB8
        jae L57DE                       ; 57D6  7306
        call L5844                      ; 57D8  E86900
        jmp short L583F                 ; 57DB  EB62

        db      90h                ; 57DD
L57DE:
        cmp byte ptr [si-63B4h],4Dh     ; 57DE  80BC4C9C4D
        jne L57F3                       ; 57E3  750E
        lea di,ds:[0A668h]              ; 57E5  8D3E68A6
        call L0FD8                      ; 57E9  E8ECB7
        jb L5833                        ; 57EC  7245
        mov ax,2h                       ; 57EE  B80200
        jmp short L5824                 ; 57F1  EB31
L57F3:
        cmp byte ptr [si-63B4h],43h     ; 57F3  80BC4C9C43
        jne L5808                       ; 57F8  750E
        lea di,ds:[0A672h]              ; 57FA  8D3E72A6
        call L0FD8                      ; 57FE  E8D7B7
        jb L5833                        ; 5801  7230
        mov ax,4h                       ; 5803  B80400
        jmp short L5824                 ; 5806  EB1C
L5808:
        cmp byte ptr [si-63B4h],41h     ; 5808  80BC4C9C41
        jne L5833                       ; 580D  7524
        lea di,ds:[0A678h]              ; 580F  8D3E78A6
        call L0FD8                      ; 5813  E8C2B7
        jb L5833                        ; 5816  721B
        mov al,0B8h                     ; 5818  B0B8
        call L1015                      ; 581A  E8F8B7
        jb L5835                        ; 581D  7216
        call L2809                      ; 581F  E8E7CF
        jb L5841                        ; 5822  721D
L5824:
        call L5887                      ; 5824  E86000
        jae L583F                       ; 5827  7316
        push ax                         ; 5829  50
        call L08B5                      ; 582A  E888B0
        pop ax                          ; 582D  58
        call L109E                      ; 582E  E86DB8
        jmp short L583F                 ; 5831  EB0C
L5833:
        mov al,82h                      ; 5833  B082
L5835:
        mov ds:[9CA1h],al               ; 5835  A2A19C
        mov word ptr ds:[9CA4h],si      ; 5838  8936A49C
        stc                             ; 583C  F9
        jmp short L5841                 ; 583D  EB02
L583F:
        xor ax,ax                       ; 583F  33C0
L5841:
        pop es                          ; 5841  07
        pop di                          ; 5842  5F
        ret                             ; 5843  C3
L5844:
        push si                         ; 5844  56
        push es                         ; 5845  06
        mov es,word ptr ds:[8C65h]      ; 5846  8E06658C
        mov di,si                       ; 584A  8BFE
        add di,di                       ; 584C  03FF
        add di,330h                     ; 584E  81C73003
        lea si,ds:[0A682h]              ; 5852  8D3682A6
        mov ah,0Ch                      ; 5856  B40C
        call L110A                      ; 5858  E8AFB8
        test byte ptr ds:[8C68h],1h     ; 585B  F606688C01
        je L5868                        ; 5860  7406
        lea si,ds:[0A678h]              ; 5862  8D3678A6
        jmp short L5879                 ; 5866  EB11
L5868:
        test byte ptr ds:[8C68h],20h    ; 5868  F606688C20
        je L5875                        ; 586D  7406
        lea si,ds:[0A672h]              ; 586F  8D3672A6
        jmp short L5879                 ; 5873  EB04
L5875:
        lea si,ds:[0A668h]              ; 5875  8D3668A6
L5879:
        call L110A                      ; 5879  E88EB8
        call L5CCB                      ; 587C  E84C04
        mov al,0F9h                     ; 587F  B0F9
        call L109E                      ; 5881  E81AB8
        pop es                          ; 5884  07
        pop si                          ; 5885  5E
        ret                             ; 5886  C3
L5887:
        push cx                         ; 5887  51
        push di                         ; 5888  57
        push si                         ; 5889  56
        push es                         ; 588A  06
        call L59AC                      ; 588B  E81E01
        and byte ptr ds:[8C68h],0FEh    ; 588E  8026688CFE
        or al,al                        ; 5893  0AC0
        jne L589F                       ; 5895  7508
        and byte ptr ds:[8C68h],0FEh    ; 5897  8026688CFE
        jmp near ptr L5944              ; 589C  E9A500
L589F:
        cmp al,1h                       ; 589F  3C01
        jne L58E7                       ; 58A1  7544
        call L5997                      ; 58A3  E8F100
        test byte ptr ds:[8C68h],10h    ; 58A6  F606688C10
        jne L58CA                       ; 58AB  751D
        test byte ptr ds:[8C68h],20h    ; 58AD  F606688C20
        jne L58BC                       ; 58B2  7508
        mov byte ptr ds:[8C68h],1h      ; 58B4  C606688C01
        jmp near ptr L5944              ; 58B9  E98800
L58BC:
        call L594E                      ; 58BC  E88F00
        mov byte ptr ds:[8C68h],1h      ; 58BF  C606688C01
        mov al,8Bh                      ; 58C4  B08B
        stc                             ; 58C6  F9
        jmp near ptr L5949              ; 58C7  E97F00
L58CA:
        test byte ptr ds:[8C68h],20h    ; 58CA  F606688C20
        je L58D9                        ; 58CF  7408
        mov byte ptr ds:[8C68h],31h     ; 58D1  C606688C31
        jmp short L5944                 ; 58D6  EB6C

        db      90h                ; 58D8
L58D9:
        call L594E                      ; 58D9  E87200
        mov byte ptr ds:[8C68h],31h     ; 58DC  C606688C31
        mov al,88h                      ; 58E1  B088
        stc                             ; 58E3  F9
        jmp short L5949                 ; 58E4  EB63

        db      90h                ; 58E6
L58E7:
        cmp al,2h                       ; 58E7  3C02
        jne L5914                       ; 58E9  7529
        test byte ptr ds:[8C68h],10h    ; 58EB  F606688C10
        jne L58F5                       ; 58F0  7503
        jmp short L5944                 ; 58F2  EB50

        db      90h                ; 58F4
L58F5:
        mov cx,0B000h                   ; 58F5  B900B0
        call L5A2C                      ; 58F8  E83101
        jb L5949                        ; 58FB  724C
        mov word ptr ds:[8C65h],0B000h  ; 58FD  C706658C00B0
        mov byte ptr ds:[8C67h],0h      ; 5903  C606678C00
        and byte ptr ds:[8C68h],0EEh    ; 5908  8026688CEE
        mov al,7h                       ; 590D  B007
        call L59C1                      ; 590F  E8AF00
        jmp short L5944                 ; 5912  EB30
L5914:
        cmp al,4h                       ; 5914  3C04
        jne L5944                       ; 5916  752C
        test byte ptr ds:[8C68h],10h    ; 5918  F606688C10
        jne L5944                       ; 591D  7525
        mov cx,0B800h                   ; 591F  B900B8
        call L5A2C                      ; 5922  E80701
        jb L5949                        ; 5925  7222
        mov word ptr ds:[8C65h],0B800h  ; 5927  C706658C00B8
        mov byte ptr ds:[8C67h],0h      ; 592D  C606678C00
        lea si,ds:[8C89h]               ; 5932  8D36898C
        mov byte ptr [si+19h],0h        ; 5936  C6441900
        or byte ptr ds:[8C68h],10h      ; 593A  800E688C10
        mov al,3h                       ; 593F  B003
        call L59C1                      ; 5941  E87D00
L5944:
        call L1113                      ; 5944  E8CCB7
        xor ax,ax                       ; 5947  33C0
L5949:
        pop es                          ; 5949  07
        pop si                          ; 594A  5E
        pop di                          ; 594B  5F
        pop cx                          ; 594C  59
        ret                             ; 594D  C3
L594E:
        push ax                         ; 594E  50
        push bx                         ; 594F  53
        push di                         ; 5950  57
        call L5AE0                      ; 5951  E88C01
        lea di,ds:[8C89h]               ; 5954  8D3E898C
        call L5C27                      ; 5958  E8CC02
        lea si,ds:[8C69h]               ; 595B  8D36698C
        call L5C48                      ; 595F  E8E602
        mov al,ds:[8C69h]               ; 5962  A0698C
        mov ah,0h                       ; 5965  B400
        int 10h                         ; 5967  CD10
        lea si,ds:[8C89h]               ; 5969  8D36898C
        call L5C48                      ; 596D  E8D802
        mov al,ds:[8C89h]               ; 5970  A0898C
        mov ah,0h                       ; 5973  B400
        int 10h                         ; 5975  CD10
        lea di,ds:[8C69h]               ; 5977  8D3E698C
        mov ax,word ptr [di+17h]        ; 597B  8B4517
        mov bx,word ptr [di+7h]         ; 597E  8B5D07
        call L5C27                      ; 5981  E8A302
        mov word ptr [di+17h],ax        ; 5984  894517
        mov word ptr [di+7h],bx         ; 5987  895D07
        mov al,ds:[8C67h]               ; 598A  A0678C
        mov byte ptr [di+19h],al        ; 598D  884519
        call L1113                      ; 5990  E880B7
        pop di                          ; 5993  5F
        pop bx                          ; 5994  5B
        pop ax                          ; 5995  58
        ret                             ; 5996  C3
L5997:
        push ax                         ; 5997  50
        push cx                         ; 5998  51
        push ds                         ; 5999  1E
        pop es                          ; 599A  07
        lea si,ds:[0A65Dh]              ; 599B  8D365DA6
        lea di,ds:[0A63Eh]              ; 599F  8D3E3EA6
        inc di                          ; 59A3  47
        mov cx,5h                       ; 59A4  B90500
        rep movsb                       ; 59A7  F3A4
        pop cx                          ; 59A9  59
        pop ax                          ; 59AA  58
        ret                             ; 59AB  C3
L59AC:
        push ax                         ; 59AC  50
        push cx                         ; 59AD  51
        mov ax,ds                       ; 59AE  8CD8
        mov es,ax                       ; 59B0  8EC0
        lea di,ds:[0A63Eh]              ; 59B2  8D3E3EA6
        inc di                          ; 59B6  47
        mov al,20h                      ; 59B7  B020
        mov cx,5h                       ; 59B9  B90500
        rep stosb                       ; 59BC  F3AA
        pop cx                          ; 59BE  59
        pop ax                          ; 59BF  58
        ret                             ; 59C0  C3
L59C1:
        push bx                         ; 59C1  53
        push cx                         ; 59C2  51
        push dx                         ; 59C3  52
        push si                         ; 59C4  56
        push di                         ; 59C5  57
        push es                         ; 59C6  06
        push ax                         ; 59C7  50
        mov al,ds:[8C68h]               ; 59C8  A0688C
        mov ah,al                       ; 59CB  8AE0
        shr ah,1                        ; 59CD  D0EC
        and ax,1010h                    ; 59CF  251010
        xor al,ah                       ; 59D2  32C4
        jne L59E9                       ; 59D4  7513
        call L5AE0                      ; 59D6  E80701
        and byte ptr ds:[8C68h],0FDh    ; 59D9  8026688CFD
        mov ax,0F00h                    ; 59DE  B8000F
        int 10h                         ; 59E1  CD10
        mov ah,0h                       ; 59E3  B400
        int 10h                         ; 59E5  CD10
        jmp short L59FB                 ; 59E7  EB12
L59E9:
        call L5B12                      ; 59E9  E82601
        call L5B2D                      ; 59EC  E83E01
        or byte ptr ds:[8C68h],2h       ; 59EF  800E688C02
        lea si,ds:[8C89h]               ; 59F4  8D36898C
        call L5C48                      ; 59F8  E84D02
L59FB:
        mov ax,40h                      ; 59FB  B84000
        mov es,ax                       ; 59FE  8EC0
        mov si,10h                      ; 5A00  BE1000
        pop ax                          ; 5A03  58
        cmp al,7h                       ; 5A04  3C07
        jne L5A0F                       ; 5A06  7507
        db      26h,81h,0Ch,30h,0h                      ; 5A08  or     WORD PTR es:[si],0x30
        jmp short L5A14                 ; 5A0D  EB05
L5A0F:
        db      26h,81h,24h,0EFh,0FFh                   ; 5A0F  and    WORD PTR es:[si],0xffef
L5A14:
        mov ah,0h                       ; 5A14  B400
        int 10h                         ; 5A16  CD10
        mov al,ds:[8C67h]               ; 5A18  A0678C
        mov ah,5h                       ; 5A1B  B405
        int 10h                         ; 5A1D  CD10
        call L5CDE                      ; 5A1F  E8BC02
        call L5CB2                      ; 5A22  E88D02
        pop es                          ; 5A25  07
        pop di                          ; 5A26  5F
        pop si                          ; 5A27  5E
        pop dx                          ; 5A28  5A
        pop cx                          ; 5A29  59
        pop bx                          ; 5A2A  5B
        ret                             ; 5A2B  C3
L5A2C:
        push cx                         ; 5A2C  51
        push es                         ; 5A2D  06
        push di                         ; 5A2E  57
        mov es,cx                       ; 5A2F  8EC1
        mov di,0F9Eh                    ; 5A31  BF9E0F
        mov cx,word ptr es:[di]         ; 5A34  268B0D
        mov word ptr es:[di],205Ah      ; 5A37  26C7055A20
        cmp word ptr es:[di],205Ah      ; 5A3C  26813D5A20
        mov word ptr es:[di],cx         ; 5A41  26890D
        je L5A4B                        ; 5A44  7405
        mov al,87h                      ; 5A46  B087
        stc                             ; 5A48  F9
        jmp short L5A4C                 ; 5A49  EB01
L5A4B:
        clc                             ; 5A4B  F8
L5A4C:
        pop di                          ; 5A4C  5F
        pop es                          ; 5A4D  07
        pop cx                          ; 5A4E  59
        ret                             ; 5A4F  C3
L5A50:
        push ax                         ; 5A50  50
        push bx                         ; 5A51  53
        push cx                         ; 5A52  51
        push dx                         ; 5A53  52
        push di                         ; 5A54  57
        push si                         ; 5A55  56
        push es                         ; 5A56  06
        call L5C90                      ; 5A57  E83602
        lea di,ds:[8C89h]               ; 5A5A  8D3E898C
        call L5C27                      ; 5A5E  E8C601
        test byte ptr ds:[8C68h],3h     ; 5A61  F606688C03
        je L5A75                        ; 5A66  740D
        call L5B12                      ; 5A68  E8A700
        test byte ptr ds:[8C68h],1h     ; 5A6B  F606688C01
        je L5A75                        ; 5A70  7403
        call L5B2D                      ; 5A72  E8B800
L5A75:
        pop es                          ; 5A75  07
        pop si                          ; 5A76  5E
        pop di                          ; 5A77  5F
        pop dx                          ; 5A78  5A
        pop cx                          ; 5A79  59
        pop bx                          ; 5A7A  5B
        pop ax                          ; 5A7B  58
        ret                             ; 5A7C  C3
L5A7D:
        push ax                         ; 5A7D  50
        push bx                         ; 5A7E  53
        push cx                         ; 5A7F  51
        push dx                         ; 5A80  52
        push di                         ; 5A81  57
        push si                         ; 5A82  56
        push es                         ; 5A83  06
        call L5C63                      ; 5A84  E8DC01
        mov al,ds:[8C68h]               ; 5A87  A0688C
        and al,3h                       ; 5A8A  2403
        je L5AA2                        ; 5A8C  7414
        lea di,ds:[8C69h]               ; 5A8E  8D3E698C
        call L5C27                      ; 5A92  E89201
        call L5BA3                      ; 5A95  E80B01
        test byte ptr ds:[8C68h],1h     ; 5A98  F606688C01
        je L5AA2                        ; 5A9D  7403
        call L5AE0                      ; 5A9F  E83E00
L5AA2:
        lea si,ds:[8C89h]               ; 5AA2  8D36898C
        call L5C48                      ; 5AA6  E89F01
        mov ah,5h                       ; 5AA9  B405
        mov al,ds:[8C67h]               ; 5AAB  A0678C
        int 10h                         ; 5AAE  CD10
        mov cx,word ptr [si+17h]        ; 5AB0  8B4C17
        mov ah,1h                       ; 5AB3  B401
        int 10h                         ; 5AB5  CD10
        test byte ptr ds:[8C68h],80h    ; 5AB7  F606688C80
        je L5AD5                        ; 5ABC  7417
        mov al,ds:[8C89h]               ; 5ABE  A0898C
        call L59C1                      ; 5AC1  E8FDFE
        mov al,8Ah                      ; 5AC4  B08A
        call L109E                      ; 5AC6  E8D5B5
        and byte ptr ds:[8C68h],7Fh     ; 5AC9  8026688C7F
        mov ah,0h                       ; 5ACE  B400
        int 16h                         ; 5AD0  CD16
        call L08B5                      ; 5AD2  E8E0AD
L5AD5:
        call L5B65                      ; 5AD5  E88D00
        pop es                          ; 5AD8  07
        pop si                          ; 5AD9  5E
        pop di                          ; 5ADA  5F
        pop dx                          ; 5ADB  5A
        pop cx                          ; 5ADC  59
        pop bx                          ; 5ADD  5B
        pop ax                          ; 5ADE  58
        ret                             ; 5ADF  C3
L5AE0:
        push cx                         ; 5AE0  51
        push di                         ; 5AE1  57
        push si                         ; 5AE2  56
        push ds                         ; 5AE3  1E
        push es                         ; 5AE4  06
        mov cx,0B000h                   ; 5AE5  B900B0
        test byte ptr ds:[8C68h],20h    ; 5AE8  F606688C20
        je L5AF6                        ; 5AED  7407
        mov cx,0B800h                   ; 5AEF  B900B8
        add ch,byte ptr ds:[8C82h]      ; 5AF2  022E828C
L5AF6:
        call L1305                      ; 5AF6  E80CB8
        push ds                         ; 5AF9  1E
        pop es                          ; 5AFA  07
        lea di,ds:[8CA9h]               ; 5AFB  8D3EA98C
        mov ds,cx                       ; 5AFF  8ED9
        xor si,si                       ; 5B01  33F6
        mov cx,7D0h                     ; 5B03  B9D007
        cld                             ; 5B06  FC
        rep movsw                       ; 5B07  F3A5
        pop es                          ; 5B09  07
        pop ds                          ; 5B0A  1F
        call L1322                      ; 5B0B  E814B8
        pop si                          ; 5B0E  5E
        pop di                          ; 5B0F  5F
        pop cx                          ; 5B10  59
        ret                             ; 5B11  C3
L5B12:
        lea si,ds:[8C69h]               ; 5B12  8D36698C
        call L5C48                      ; 5B16  E82F01
        push si                         ; 5B19  56
        mov dx,word ptr [si+7h]         ; 5B1A  8B5407
        mov bh,byte ptr [si+19h]        ; 5B1D  8A7C19
        mov ah,2h                       ; 5B20  B402
        int 10h                         ; 5B22  CD10
        pop si                          ; 5B24  5E
        mov cx,word ptr [si+17h]        ; 5B25  8B4C17
        mov ah,1h                       ; 5B28  B401
        int 10h                         ; 5B2A  CD10
        ret                             ; 5B2C  C3
L5B2D:
        mov ax,0B000h                   ; 5B2D  B800B0
        test byte ptr ds:[8C68h],20h    ; 5B30  F606688C20
        je L5B50                        ; 5B35  7419
        lea si,ds:[8C69h]               ; 5B37  8D36698C
        mov ax,0B800h                   ; 5B3B  B800B8
        cmp byte ptr [si+19h],0h        ; 5B3E  807C1900
        je L5B50                        ; 5B42  740C
        push ax                         ; 5B44  50
        mov ah,5h                       ; 5B45  B405
        mov al,byte ptr [si+19h]        ; 5B47  8A4419
        int 10h                         ; 5B4A  CD10
        pop ax                          ; 5B4C  58
        add ah,byte ptr [si+19h]        ; 5B4D  026419
L5B50:
        call L1305                      ; 5B50  E8B2B7
        mov es,ax                       ; 5B53  8EC0
        xor di,di                       ; 5B55  33FF
        lea si,ds:[8CA9h]               ; 5B57  8D36A98C
        mov cx,7D0h                     ; 5B5B  B9D007
        cld                             ; 5B5E  FC
        rep movsw                       ; 5B5F  F3A5
        call L1322                      ; 5B61  E8BEB7
        ret                             ; 5B64  C3
L5B65:
        push ds                         ; 5B65  1E
        push cs                         ; 5B66  0E
        pop ds                          ; 5B67  1F
        xor ax,ax                       ; 5B68  33C0
        mov es,ax                       ; 5B6A  8EC0
        cli                             ; 5B6C  FA
        cld                             ; 5B6D  FC
        mov di,4h                       ; 5B6E  BF0400
        lea ax,ds:[4008h]               ; 5B71  8D060840
        stosw                           ; 5B75  AB
        mov ax,cs                       ; 5B76  8CC8
        stosw                           ; 5B78  AB
        mov di,0Ch                      ; 5B79  BF0C00
        lea ax,ds:[4001h]               ; 5B7C  8D060140
        stosw                           ; 5B80  AB
        mov ax,cs                       ; 5B81  8CC8
        stosw                           ; 5B83  AB
        mov di,6Ch                      ; 5B84  BF6C00
        mov bx,word ptr es:[di]         ; 5B87  268B1D
        mov word ptr ds:[9F2Fh],bx      ; 5B8A  891E2F9F
        lea ax,ds:[4AF7h]               ; 5B8E  8D06F74A
        stosw                           ; 5B92  AB
        mov di,6Eh                      ; 5B93  BF6E00
        mov bx,word ptr es:[di]         ; 5B96  268B1D
        mov word ptr ds:[9F31h],bx      ; 5B99  891E319F
        mov ax,cs                       ; 5B9D  8CC8
        stosw                           ; 5B9F  AB
        sti                             ; 5BA0  FB
        pop ds                          ; 5BA1  1F
        ret                             ; 5BA2  C3
L5BA3:
        test byte ptr ds:[8C68h],20h    ; 5BA3  F606688C20
        je L5BE9                        ; 5BA8  743F
        test byte ptr ds:[8C68h],2h     ; 5BAA  F606688C02
        jne L5BD3                       ; 5BAF  7522
        cmp byte ptr ds:[8C69h],3h      ; 5BB1  803E698C03
        je L5C26                        ; 5BB6  746E
        and byte ptr ds:[8C68h],0FEh    ; 5BB8  8026688CFE
        call L59AC                      ; 5BBD  E8ECFD
        cmp byte ptr ds:[8C69h],7h      ; 5BC0  803E698C07
        jne L5C21                       ; 5BC5  755A
        and byte ptr ds:[8C68h],0DFh    ; 5BC7  8026688CDF
        or byte ptr ds:[8C68h],2h       ; 5BCC  800E688C02
        jmp short L5C26                 ; 5BD1  EB53
L5BD3:
        cmp byte ptr ds:[8C69h],7h      ; 5BD3  803E698C07
        jne L5C26                       ; 5BD8  754C
        and byte ptr ds:[8C68h],0DDh    ; 5BDA  8026688CDD
        or byte ptr ds:[8C68h],1h       ; 5BDF  800E688C01
        call L5997                      ; 5BE4  E8B0FD
        jmp short L5C26                 ; 5BE7  EB3D
L5BE9:
        cmp byte ptr ds:[8C69h],7h      ; 5BE9  803E698C07
        je L5C26                        ; 5BEE  7436
        or byte ptr ds:[8C68h],20h      ; 5BF0  800E688C20
        test byte ptr ds:[8C68h],2h     ; 5BF5  F606688C02
        jne L5C0B                       ; 5BFA  750F
        call L59AC                      ; 5BFC  E8ADFD
        and byte ptr ds:[8C68h],0FEh    ; 5BFF  8026688CFE
        or byte ptr ds:[8C68h],2h       ; 5C04  800E688C02
        jmp short L5C26                 ; 5C09  EB1B
L5C0B:
        and byte ptr ds:[8C68h],0FDh    ; 5C0B  8026688CFD
        cmp byte ptr ds:[8C69h],3h      ; 5C10  803E698C03
        jne L5C21                       ; 5C15  750A
        or byte ptr ds:[8C68h],21h      ; 5C17  800E688C21
        call L5997                      ; 5C1C  E878FD
        jmp short L5C26                 ; 5C1F  EB05
L5C21:
        or byte ptr ds:[8C68h],80h      ; 5C21  800E688C80
L5C26:
        ret                             ; 5C26  C3
L5C27:
        push cx                         ; 5C27  51
        push di                         ; 5C28  57
        push si                         ; 5C29  56
        push ds                         ; 5C2A  1E
        push es                         ; 5C2B  06
        mov si,49h                      ; 5C2C  BE4900
        mov cx,ds                       ; 5C2F  8CD9
        mov es,cx                       ; 5C31  8EC1
        mov cx,40h                      ; 5C33  B94000
        mov ds,cx                       ; 5C36  8ED9
        mov cx,1Eh                      ; 5C38  B91E00
        cld                             ; 5C3B  FC
        rep movsb                       ; 5C3C  F3A4
        mov si,10h                      ; 5C3E  BE1000
        movsw                           ; 5C41  A5
        pop es                          ; 5C42  07
        pop ds                          ; 5C43  1F
        pop si                          ; 5C44  5E
        pop di                          ; 5C45  5F
        pop cx                          ; 5C46  59
        ret                             ; 5C47  C3
L5C48:
        push cx                         ; 5C48  51
        push di                         ; 5C49  57
        push si                         ; 5C4A  56
        push es                         ; 5C4B  06
        mov di,49h                      ; 5C4C  BF4900
        mov cx,40h                      ; 5C4F  B94000
        mov es,cx                       ; 5C52  8EC1
        mov cx,1Eh                      ; 5C54  B91E00
        cld                             ; 5C57  FC
        rep movsb                       ; 5C58  F3A4
        mov di,10h                      ; 5C5A  BF1000
        movsw                           ; 5C5D  A5
        pop es                          ; 5C5E  07
        pop si                          ; 5C5F  5E
        pop di                          ; 5C60  5F
        pop cx                          ; 5C61  59
        ret                             ; 5C62  C3
L5C63:
        push ax                         ; 5C63  50
        push si                         ; 5C64  56
        push di                         ; 5C65  57
        push ds                         ; 5C66  1E
        push es                         ; 5C67  06
        lea di,ds:[9F4Fh]               ; 5C68  8D3E4F9F
        mov ax,ds                       ; 5C6C  8CD8
        mov es,ax                       ; 5C6E  8EC0
        xor ax,ax                       ; 5C70  33C0
        mov ds,ax                       ; 5C72  8ED8
        mov si,90h                      ; 5C74  BE9000
        cld                             ; 5C77  FC
        cli                             ; 5C78  FA
        movsw                           ; 5C79  A5
        movsw                           ; 5C7A  A5
        mov di,90h                      ; 5C7B  BF9000
        lea ax,ds:[6367h]               ; 5C7E  8D066763
        mov word ptr [di],ax            ; 5C82  8905
        mov ax,cs                       ; 5C84  8CC8
        mov word ptr [di+2h],ax         ; 5C86  894502
        sti                             ; 5C89  FB
        pop es                          ; 5C8A  07
        pop ds                          ; 5C8B  1F
        pop di                          ; 5C8C  5F
        pop si                          ; 5C8D  5E
        pop ax                          ; 5C8E  58
        ret                             ; 5C8F  C3
L5C90:
        push ax                         ; 5C90  50
        push di                         ; 5C91  57
        push si                         ; 5C92  56
        push es                         ; 5C93  06
        lea si,ds:[9F4Fh]               ; 5C94  8D364F9F
        xor ax,ax                       ; 5C98  33C0
        mov es,ax                       ; 5C9A  8EC0
        mov di,90h                      ; 5C9C  BF9000
        cld                             ; 5C9F  FC
        cli                             ; 5CA0  FA
        movsw                           ; 5CA1  A5
        movsw                           ; 5CA2  A5
        lea si,ds:[9F2Fh]               ; 5CA3  8D362F9F
        mov di,6Ch                      ; 5CA7  BF6C00
        movsw                           ; 5CAA  A5
        movsw                           ; 5CAB  A5
        sti                             ; 5CAC  FB
        pop es                          ; 5CAD  07
        pop si                          ; 5CAE  5E
        pop di                          ; 5CAF  5F
        pop ax                          ; 5CB0  58
        ret                             ; 5CB1  C3
L5CB2:
        push ax                         ; 5CB2  50
        push bx                         ; 5CB3  53
        push cx                         ; 5CB4  51
        push dx                         ; 5CB5  52
        mov ah,2h                       ; 5CB6  B402
        mov bh,byte ptr ds:[8C67h]      ; 5CB8  8A3E678C
        mov dl,byte ptr ds:[8C5Ch]      ; 5CBC  8A165C8C
        mov dh,byte ptr ds:[8C5Dh]      ; 5CC0  8A365D8C
        int 10h                         ; 5CC4  CD10
        pop dx                          ; 5CC6  5A
        pop cx                          ; 5CC7  59
        pop bx                          ; 5CC8  5B
        pop ax                          ; 5CC9  58
        ret                             ; 5CCA  C3
L5CCB:
        push ax                         ; 5CCB  50
        push bx                         ; 5CCC  53
        push dx                         ; 5CCD  52
        mov ah,2h                       ; 5CCE  B402
        mov bh,byte ptr ds:[8C67h]      ; 5CD0  8A3E678C
        mov dl,0h                       ; 5CD4  B200
        mov dh,1Ah                      ; 5CD6  B61A
        int 10h                         ; 5CD8  CD10
        pop dx                          ; 5CDA  5A
        pop bx                          ; 5CDB  5B
        pop ax                          ; 5CDC  58
        ret                             ; 5CDD  C3
L5CDE:
        push ax                         ; 5CDE  50
        push cx                         ; 5CDF  51
        mov ah,1h                       ; 5CE0  B401
        mov cx,0Dh                      ; 5CE2  B90D00
        int 10h                         ; 5CE5  CD10
        call L5CB2                      ; 5CE7  E8C8FF
        pop cx                          ; 5CEA  59
        pop ax                          ; 5CEB  58
        ret                             ; 5CEC  C3
L5CED:
        push ax                         ; 5CED  50
        push cx                         ; 5CEE  51
        push dx                         ; 5CEF  52
        push di                         ; 5CF0  57
        push es                         ; 5CF1  06
        mov es,word ptr ds:[8C65h]      ; 5CF2  8E06658C
        mov cx,7D0h                     ; 5CF6  B9D007
        mov al,20h                      ; 5CF9  B020
        mov ah,7h                       ; 5CFB  B407
        sub di,di                       ; 5CFD  2BFF
        cld                             ; 5CFF  FC
        rep stosw                       ; 5D00  F3AB
        mov ah,1h                       ; 5D02  B401
        mov cx,0Dh                      ; 5D04  B90D00
        int 10h                         ; 5D07  CD10
        pop es                          ; 5D09  07
        pop di                          ; 5D0A  5F
        pop dx                          ; 5D0B  5A
        pop cx                          ; 5D0C  59
        pop ax                          ; 5D0D  58
        ret                             ; 5D0E  C3
L5D0F:
        push bx                         ; 5D0F  53
        push cx                         ; 5D10  51
        push dx                         ; 5D11  52
        push di                         ; 5D12  57
        push ds                         ; 5D13  1E
        push es                         ; 5D14  06
        call L64F2                      ; 5D15  E8DA07
        push ds                         ; 5D18  1E
        mov ds,word ptr ds:[9EAAh]      ; 5D19  8E1EAA9E
        mov dx,80h                      ; 5D1D  BA8000
        mov ax,1A00h                    ; 5D20  B8001A
        int 21h                         ; 5D23  CD21
        pop ds                          ; 5D25  1F
        mov es,word ptr ds:[9EAAh]      ; 5D26  8E06AA9E
        mov di,5Ch                      ; 5D2A  BF5C00
        mov ax,5845h                    ; 5D2D  B84558
        mov byte ptr es:[di+9h],al      ; 5D30  26884509
        mov byte ptr es:[di+0Ah],ah     ; 5D34  2688650A
        mov byte ptr es:[di+0Bh],al     ; 5D38  2688450B
        mov al,9h                       ; 5D3C  B009
        call L6536                      ; 5D3E  E8F507
        jae L5D46                       ; 5D41  7303
        jmp near ptr L5E14              ; 5D43  E9CE00
L5D46:
        cmp byte ptr ds:[8C56h],1h      ; 5D46  803E568C01
        jne L5D5A                       ; 5D4B  750D
        call L60D1                      ; 5D4D  E88103
        jae L5D5A                       ; 5D50  7308
        mov byte ptr ds:[9CA1h],0DAh    ; 5D52  C606A19CDA
        jmp near ptr L5E10              ; 5D57  E9B600
L5D5A:
        push es                         ; 5D5A  06
        mov es,word ptr ds:[9EACh]      ; 5D5B  8E06AC9E
        mov word ptr es:[80h],0D00h     ; 5D5F  26C7068000000D
        pop es                          ; 5D66  07
        mov byte ptr ds:[9E41h],0h      ; 5D67  C606419E00
        call L102A                      ; 5D6C  E8BBB2
        jb L5DA3                        ; 5D6F  7232
        cmp byte ptr [si-63B4h],2Ch     ; 5D71  80BC4C9C2C
        je L5D84                        ; 5D76  740C
        call L5E22                      ; 5D78  E8A700
        jcxz L5DA3                      ; 5D7B  E326
        cmp byte ptr [si-63B4h],2Ch     ; 5D7D  80BC4C9C2C
        jne L5DA3                       ; 5D82  751F
L5D84:
        inc si                          ; 5D84  46
        dec cx                          ; 5D85  49
        call L1C95                      ; 5D86  E80CBF
        jae L5D8E                       ; 5D89  7303
        jmp near ptr L5E10              ; 5D8B  E98200
L5D8E:
        cmp di,0h                       ; 5D8E  83FF00
        jne L5D97                       ; 5D91  7504
        mov dx,word ptr ds:[9F70h]      ; 5D93  8B16709F
L5D97:
        mov word ptr ds:[9EB4h],dx      ; 5D97  8916B49E
        mov ds:[9EB6h],ax               ; 5D9B  A3B69E
        mov byte ptr ds:[9E41h],1h      ; 5D9E  C606419E01
L5DA3:
        call L5CCB                      ; 5DA3  E825FF
        mov byte ptr ds:[9CA1h],0E6h    ; 5DA6  C606A19CE6
        call L10C6                      ; 5DAB  E818B3
        call L5E89                      ; 5DAE  E8D800
        jb L5E14                        ; 5DB1  7261
        call L5F05                      ; 5DB3  E84F01
        jb L5E14                        ; 5DB6  725C
        call L60FF                      ; 5DB8  E84403
        je L5E09                        ; 5DBB  744C
        xor ax,ax                       ; 5DBD  33C0
        mov bx,5Ch                      ; 5DBF  BB5C00
        mov es,word ptr ds:[9EAAh]      ; 5DC2  8E06AA9E
        mov byte ptr es:[bx+20h],al     ; 5DC6  26884720
        mov word ptr es:[bx+21h],ax     ; 5DCA  26894721
        mov word ptr es:[bx+23h],ax     ; 5DCE  26894723
        cmp byte ptr ds:[9E41h],0h      ; 5DD2  803E419E00
        jne L5DE8                       ; 5DD7  750F
        mov ax,ds:[9EACh]               ; 5DD9  A1AC9E
        add ax,10h                      ; 5DDC  051000
        mov ds:[9EB4h],ax               ; 5DDF  A3B49E
        mov word ptr ds:[9EB6h],0h      ; 5DE2  C706B69E0000
L5DE8:
        call L5F4F                      ; 5DE8  E86401
        jb L5E14                        ; 5DEB  7227
        mov bx,5Ch                      ; 5DED  BB5C00
        mov es,word ptr ds:[9EAAh]      ; 5DF0  8E06AA9E
        mov cx,word ptr es:[bx+10h]     ; 5DF4  268B4F10
        mov word ptr ds:[9F78h],cx      ; 5DF8  890E789F
        mov cx,word ptr es:[bx+12h]     ; 5DFC  268B4F12
        mov word ptr ds:[9F72h],cx      ; 5E00  890E729F
        call L606C                      ; 5E04  E86502
        jmp short L5E17                 ; 5E07  EB0E
L5E09:
        call L612C                      ; 5E09  E82003
        jb L5E14                        ; 5E0C  7206
        jmp short L5E17                 ; 5E0E  EB07
L5E10:
        mov word ptr ds:[9CA4h],si      ; 5E10  8936A49C
L5E14:
        stc                             ; 5E14  F9
        jmp short L5E18                 ; 5E15  EB01
L5E17:
        clc                             ; 5E17  F8
L5E18:
        call L651D                      ; 5E18  E80207
        pop es                          ; 5E1B  07
        pop ds                          ; 5E1C  1F
        pop di                          ; 5E1D  5F
        pop dx                          ; 5E1E  5A
        pop cx                          ; 5E1F  59
        pop bx                          ; 5E20  5B
        ret                             ; 5E21  C3
L5E22:
        push ax                         ; 5E22  50
        push bx                         ; 5E23  53
        push di                         ; 5E24  57
        push es                         ; 5E25  06
        push cx                         ; 5E26  51
        mov cx,40h                      ; 5E27  B94000
        xor ax,ax                       ; 5E2A  33C0
        mov es,word ptr ds:[9EACh]      ; 5E2C  8E06AC9E
        mov di,80h                      ; 5E30  BF8000
        cld                             ; 5E33  FC
        rep stosw                       ; 5E34  F3AB
        pop cx                          ; 5E36  59
        mov di,81h                      ; 5E37  BF8100
        mov bx,di                       ; 5E3A  8BDF
        mov al,20h                      ; 5E3C  B020
        stosb                           ; 5E3E  AA
        add si,si                       ; 5E3F  03F6
L5E41:
        mov al,byte ptr [si-308Ah]      ; 5E41  8A8476CF
        cmp al,2Ch                      ; 5E45  3C2C
        je L5E54                        ; 5E47  740B
        cmp al,20h                      ; 5E49  3C20
        je L5E4F                        ; 5E4B  7402
        mov bx,di                       ; 5E4D  8BDF
L5E4F:
        stosb                           ; 5E4F  AA
        inc si                          ; 5E50  46
        inc si                          ; 5E51  46
        loop L5E41                      ; 5E52  E2ED
L5E54:
        shr si,1                        ; 5E54  D1EE
        push si                         ; 5E56  56
        push ds                         ; 5E57  1E
        sub bx,81h                      ; 5E58  81EB8100
        mov si,80h                      ; 5E5C  BE8000
        or bl,bl                        ; 5E5F  0ADB
        je L5E65                        ; 5E61  7402
        inc bl                          ; 5E63  FEC3
L5E65:
        mov byte ptr es:[si],bl         ; 5E65  26881C
        inc si                          ; 5E68  46
        mov byte ptr es:[bx+si],0Dh     ; 5E69  26C6000D
        mov ds,word ptr ds:[9EACh]      ; 5E6D  8E1EAC9E
        mov di,5Ch                      ; 5E71  BF5C00
        mov ax,2901h                    ; 5E74  B80129
        int 21h                         ; 5E77  CD21
        mov di,6Ch                      ; 5E79  BF6C00
        mov ax,2901h                    ; 5E7C  B80129
        int 21h                         ; 5E7F  CD21
        pop ds                          ; 5E81  1F
        pop si                          ; 5E82  5E
        clc                             ; 5E83  F8
        pop es                          ; 5E84  07
        pop di                          ; 5E85  5F
        pop bx                          ; 5E86  5B
        pop ax                          ; 5E87  58
        ret                             ; 5E88  C3
L5E89:
        push ds                         ; 5E89  1E
        mov dx,5Ch                      ; 5E8A  BA5C00
        mov ds,word ptr ds:[9EAAh]      ; 5E8D  8E1EAA9E
        mov ax,0F00h                    ; 5E91  B8000F
        int 21h                         ; 5E94  CD21
        pop ds                          ; 5E96  1F
        cmp byte ptr ds:[9C4Bh],0h      ; 5E97  803E4B9C00
        jne L5EF5                       ; 5E9C  7557
        or al,al                        ; 5E9E  0AC0
        je L5EA6                        ; 5EA0  7404
        mov al,0DDh                     ; 5EA2  B0DD
        jmp short L5EFD                 ; 5EA4  EB57
L5EA6:
        mov es,word ptr ds:[9EAAh]      ; 5EA6  8E06AA9E
        mov bx,5Ch                      ; 5EAA  BB5C00
        mov ax,word ptr es:[bx+10h]     ; 5EAD  268B4710
        or ax,word ptr es:[bx+12h]      ; 5EB1  260B4712
        jne L5EBB                       ; 5EB5  7504
        mov al,0DEh                     ; 5EB7  B0DE
        jmp short L5EFD                 ; 5EB9  EB42
L5EBB:
        cmp byte ptr ds:[9E38h],0h      ; 5EBB  803E389E00
        je L5EE5                        ; 5EC0  7423
        cmp byte ptr ds:[9E38h],1h      ; 5EC2  803E389E01
        je L5ED4                        ; 5EC7  740B
        mov ds:[9E38h],al               ; 5EC9  A2389E
        cmp ax,word ptr ds:[9E3Dh]      ; 5ECC  3B063D9E
        jbe L5EDA                       ; 5ED0  7608
        jmp short L5EE1                 ; 5ED2  EB0D
L5ED4:
        cmp ax,word ptr ds:[9E3Dh]      ; 5ED4  3B063D9E
        jne L5EE1                       ; 5ED8  7507
L5EDA:
        cmp word ptr es:[bx+12h],0h     ; 5EDA  26837F1200
        je L5EE5                        ; 5EDF  7404
L5EE1:
        mov al,0C7h                     ; 5EE1  B0C7
        jmp short L5EFD                 ; 5EE3  EB18
L5EE5:
        xor ax,ax                       ; 5EE5  33C0
        mov byte ptr es:[bx+20h],al     ; 5EE7  26884720
        mov word ptr es:[bx+21h],ax     ; 5EEB  26894721
        mov word ptr es:[bx+23h],ax     ; 5EEF  26894723
        jmp short L5F03                 ; 5EF3  EB0E
L5EF5:
        mov al,ds:[9C4Bh]               ; 5EF5  A04B9C
        mov byte ptr ds:[9C4Bh],0h      ; 5EF8  C6064B9C00
L5EFD:
        mov ds:[9CA1h],al               ; 5EFD  A2A19C
        stc                             ; 5F00  F9
        jmp short L5F04                 ; 5F01  EB01
L5F03:
        clc                             ; 5F03  F8
L5F04:
        ret                             ; 5F04  C3
L5F05:
        push ds                         ; 5F05  1E
        mov ds,word ptr ds:[9EAAh]      ; 5F06  8E1EAA9E
        mov dx,5Ch                      ; 5F0A  BA5C00
        mov ax,1400h                    ; 5F0D  B80014
        int 21h                         ; 5F10  CD21
        pop ds                          ; 5F12  1F
        cmp byte ptr ds:[9C4Bh],0h      ; 5F13  803E4B9C00
        jne L5F22                       ; 5F18  7508
        cmp al,1h                       ; 5F1A  3C01
        jne L5F30                       ; 5F1C  7512
        mov al,0DEh                     ; 5F1E  B0DE
        jmp short L5F2A                 ; 5F20  EB08
L5F22:
        mov al,ds:[9C4Bh]               ; 5F22  A04B9C
        mov byte ptr ds:[9C4Bh],0h      ; 5F25  C6064B9C00
L5F2A:
        mov ds:[9CA1h],al               ; 5F2A  A2A19C
        stc                             ; 5F2D  F9
        jmp short L5F31                 ; 5F2E  EB01
L5F30:
        clc                             ; 5F30  F8
L5F31:
        ret                             ; 5F31  C3
L5F32:
        push bx                         ; 5F32  53
        push cx                         ; 5F33  51
        push dx                         ; 5F34  52
        push di                         ; 5F35  57
        push si                         ; 5F36  56
        push ds                         ; 5F37  1E
        push es                         ; 5F38  06
        call L64F2                      ; 5F39  E8B605
        call L5E89                      ; 5F3C  E84AFF
        jb L5F44                        ; 5F3F  7203
        call L5F4F                      ; 5F41  E80B00
L5F44:
        call L651D                      ; 5F44  E8D605
        pop es                          ; 5F47  07
        pop ds                          ; 5F48  1F
        pop si                          ; 5F49  5E
        pop di                          ; 5F4A  5F
        pop dx                          ; 5F4B  5A
        pop cx                          ; 5F4C  59
        pop bx                          ; 5F4D  5B
        ret                             ; 5F4E  C3
L5F4F:
        push si                         ; 5F4F  56
        push ds                         ; 5F50  1E
        push es                         ; 5F51  06
        mov bx,5Ch                      ; 5F52  BB5C00
        mov es,word ptr ds:[9EAAh]      ; 5F55  8E06AA9E
        mov dx,word ptr es:[bx+12h]     ; 5F59  268B5712
        mov ax,word ptr es:[bx+10h]     ; 5F5D  268B4710
        mov cx,word ptr es:[bx+0Eh]     ; 5F61  268B4F0E
        or cx,cx                        ; 5F65  0BC9
        jne L5F70                       ; 5F67  7507
        mov cx,80h                      ; 5F69  B98000
        mov word ptr es:[bx+0Eh],cx     ; 5F6C  26894F0E
L5F70:
        div cx                          ; 5F70  F7F1
        mov word ptr ds:[9E3Fh],dx      ; 5F72  89163F9E
        mov cx,ax                       ; 5F76  8BC8
L5F78:
        mov word ptr ds:[9E3Dh],cx      ; 5F78  890E3D9E
        call L64DA                      ; 5F7C  E85B05
        jcxz L5FB9                      ; 5F7F  E338
        push ds                         ; 5F81  1E
        mov dx,5Ch                      ; 5F82  BA5C00
        mov ds,word ptr ds:[9EAAh]      ; 5F85  8E1EAA9E
        mov ax,2700h                    ; 5F89  B80027
        int 21h                         ; 5F8C  CD21
        pop ds                          ; 5F8E  1F
        cmp byte ptr ds:[9C4Bh],0h      ; 5F8F  803E4B9C00
        jne L5FC7                       ; 5F94  7531
        or al,al                        ; 5F96  0AC0
        je L5FB9                        ; 5F98  741F
        cmp al,1h                       ; 5F9A  3C01
        je L5FB9                        ; 5F9C  741B
        cmp al,2h                       ; 5F9E  3C02
        je L5FAA                        ; 5FA0  7408
        cmp al,3h                       ; 5FA2  3C03
        je L5FB9                        ; 5FA4  7413
        mov al,0D4h                     ; 5FA6  B0D4
        jmp short L5FCF                 ; 5FA8  EB25
L5FAA:
        call L6328                      ; 5FAA  E87B03
        sub word ptr ds:[9E3Dh],cx      ; 5FAD  290E3D9E
        mov cx,word ptr ds:[9E3Dh]      ; 5FB1  8B0E3D9E
        jcxz L5FB9                      ; 5FB5  E302
        jmp short L5F78                 ; 5FB7  EBBF
L5FB9:
        cmp word ptr ds:[9E3Fh],0h      ; 5FB9  833E3F9E00
        je L5FD5                        ; 5FBE  7415
        call L5FDA                      ; 5FC0  E81700
        jae L5FD5                       ; 5FC3  7310
        jb L5FCF                        ; 5FC5  7208
L5FC7:
        mov al,ds:[9C4Bh]               ; 5FC7  A04B9C
        mov byte ptr ds:[9C4Bh],0h      ; 5FCA  C6064B9C00
L5FCF:
        mov ds:[9CA1h],al               ; 5FCF  A2A19C
        stc                             ; 5FD2  F9
        jmp short L5FD6                 ; 5FD3  EB01
L5FD5:
        clc                             ; 5FD5  F8
L5FD6:
        pop es                          ; 5FD6  07
        pop ds                          ; 5FD7  1F
        pop si                          ; 5FD8  5E
        ret                             ; 5FD9  C3
L5FDA:
        mov ax,ds:[9EB6h]               ; 5FDA  A1B69E
        mov cl,4h                       ; 5FDD  B104
        shr ax,cl                       ; 5FDF  D3E8
        add word ptr ds:[9EB4h],ax      ; 5FE1  0106B49E
        and word ptr ds:[9EB6h],0Fh     ; 5FE5  8126B69E0F00
        mov bx,5Ch                      ; 5FEB  BB5C00
        mov es,word ptr ds:[9EAAh]      ; 5FEE  8E06AA9E
        mov ax,ds:[9E3Dh]               ; 5FF2  A13D9E
        mov cx,word ptr es:[bx+0Eh]     ; 5FF5  268B4F0E
        mul cx                          ; 5FF9  F7E1
        mov dx,ax                       ; 5FFB  8BD0
        mov cl,4h                       ; 5FFD  B104
        shr dx,cl                       ; 5FFF  D3EA
        add word ptr ds:[9EB4h],dx      ; 6001  0116B49E
        and ax,0Fh                      ; 6005  250F00
        add word ptr ds:[9EB6h],ax      ; 6008  0106B69E
        push ds                         ; 600C  1E
        mov ds,word ptr ds:[9EAAh]      ; 600D  8E1EAA9E
        mov dx,80h                      ; 6011  BA8000
        mov ax,1A00h                    ; 6014  B8001A
        int 21h                         ; 6017  CD21
        mov cx,1h                       ; 6019  B90100
        mov dx,5Ch                      ; 601C  BA5C00
        mov ax,2700h                    ; 601F  B80027
        int 21h                         ; 6022  CD21
        pop ds                          ; 6024  1F
        cmp byte ptr ds:[9C4Bh],0h      ; 6025  803E4B9C00
        jne L6062                       ; 602A  7536
        or al,al                        ; 602C  0AC0
        je L603C                        ; 602E  740C
        cmp al,1h                       ; 6030  3C01
        je L603C                        ; 6032  7408
        cmp al,3h                       ; 6034  3C03
        je L603C                        ; 6036  7404
        mov al,0DFh                     ; 6038  B0DF
        jmp short L606A                 ; 603A  EB2E
L603C:
        push di                         ; 603C  57
        push si                         ; 603D  56
        push ds                         ; 603E  1E
        push es                         ; 603F  06
        mov cx,word ptr ds:[9E3Fh]      ; 6040  8B0E3F9E
        mov es,word ptr ds:[9EB4h]      ; 6044  8E06B49E
        mov di,word ptr ds:[9EB6h]      ; 6048  8B3EB69E
        mov si,80h                      ; 604C  BE8000
        mov ds,word ptr ds:[9EAAh]      ; 604F  8E1EAA9E
        rep movsb                       ; 6053  F3A4
        pop es                          ; 6055  07
        pop ds                          ; 6056  1F
        pop si                          ; 6057  5E
        pop di                          ; 6058  5F
        mov word ptr ds:[9E3Fh],0h      ; 6059  C7063F9E0000
        clc                             ; 605F  F8
        jmp short L606B                 ; 6060  EB09
L6062:
        mov al,ds:[9C4Bh]               ; 6062  A04B9C
        mov byte ptr ds:[9C4Bh],0h      ; 6065  C6064B9C00
L606A:
        stc                             ; 606A  F9
L606B:
        ret                             ; 606B  C3
L606C:
        mov bx,5Ch                      ; 606C  BB5C00
        mov es,word ptr ds:[9EAAh]      ; 606F  8E06AA9E
        cmp byte ptr es:[bx+9h],43h     ; 6073  26807F0943
        jne L60D0                       ; 6078  7556
        cmp byte ptr es:[bx+0Ah],4Fh    ; 607A  26807F0A4F
        jne L60D0                       ; 607F  754F
        cmp byte ptr es:[bx+0Bh],4Dh    ; 6081  26807F0B4D
        jne L60D0                       ; 6086  7548
        mov ax,ds:[9EACh]               ; 6088  A1AC9E
        mov ds:[9F76h],ax               ; 608B  A3769F
        mov ds:[9F62h],ax               ; 608E  A3629F
        mov ds:[9F7Ch],ax               ; 6091  A37C9F
        mov ds:[9F70h],ax               ; 6094  A3709F
        mov ds:[9F5Eh],ax               ; 6097  A35E9F
        mov ds:[9F58h],ax               ; 609A  A3589F
        mov ds:[9F82h],ax               ; 609D  A3829F
        mov ds:[9F64h],ax               ; 60A0  A3649F
        mov word ptr ds:[9F84h],100h    ; 60A3  C706849F0001
        mov word ptr ds:[9F60h],100h    ; 60A9  C706609F0001
        mov word ptr ds:[9F5Ah],100h    ; 60AF  C7065A9F0001
        mov es,ax                       ; 60B5  8EC0
        mov bx,6h                       ; 60B7  BB0600
        mov di,word ptr es:[bx]         ; 60BA  268B3F
        sub di,6h                       ; 60BD  83EF06
        xor ax,ax                       ; 60C0  33C0
        mov word ptr es:[di],ax         ; 60C2  268905
        sub di,2h                       ; 60C5  83EF02
        mov word ptr ds:[9F80h],di      ; 60C8  893E809F
        mov word ptr ds:[9F66h],di      ; 60CC  893E669F
L60D0:
        ret                             ; 60D0  C3
L60D1:
        push di                         ; 60D1  57
        push es                         ; 60D2  06
        mov es,word ptr ds:[9EAAh]      ; 60D3  8E06AA9E
        mov di,5Ch                      ; 60D7  BF5C00
        cmp word ptr es:[di+9h],5845h   ; 60DA  26817D094558
        jne L60E9                       ; 60E0  7507
        cmp byte ptr es:[di+0Bh],45h    ; 60E2  26807D0B45
        je L60F8                        ; 60E7  740F
L60E9:
        cmp word ptr es:[di+9h],4F43h   ; 60E9  26817D09434F
        jne L60FB                       ; 60EF  750A
        cmp byte ptr es:[di+0Bh],4Dh    ; 60F1  26807D0B4D
        jne L60FB                       ; 60F6  7503
L60F8:
        stc                             ; 60F8  F9
        jmp short L60FC                 ; 60F9  EB01
L60FB:
        clc                             ; 60FB  F8
L60FC:
        pop es                          ; 60FC  07
        pop di                          ; 60FD  5F
        ret                             ; 60FE  C3
L60FF:
        push si                         ; 60FF  56
        mov es,word ptr ds:[9EAAh]      ; 6100  8E06AA9E
        mov bx,5Ch                      ; 6104  BB5C00
        mov ax,5845h                    ; 6107  B84558
        cmp byte ptr es:[bx+9h],al      ; 610A  26384709
        jne L612A                       ; 610E  751A
        cmp byte ptr es:[bx+0Ah],ah     ; 6110  2638670A
        jne L612A                       ; 6114  7514
        cmp byte ptr es:[bx+0Bh],al     ; 6116  2638470B
        jne L612A                       ; 611A  750E
        mov si,80h                      ; 611C  BE8000
        mov ax,word ptr es:[si]         ; 611F  268B04
        cmp ax,5A4Dh                    ; 6122  3D4D5A
        je L612A                        ; 6125  7403
        cmp ax,4D5Ah                    ; 6127  3D5A4D
L612A:
        pop si                          ; 612A  5E
        ret                             ; 612B  C3
L612C:
        push bx                         ; 612C  53
        push di                         ; 612D  57
        push si                         ; 612E  56
        push ds                         ; 612F  1E
        push es                         ; 6130  06
        mov si,80h                      ; 6131  BE8000
        mov es,word ptr ds:[9EAAh]      ; 6134  8E06AA9E
        call L61CF                      ; 6138  E89400
        jae L6140                       ; 613B  7303
        jmp near ptr L61C9              ; 613D  E98900
L6140:
        mov bx,5Ch                      ; 6140  BB5C00
        cmp word ptr es:[bx+0Eh],80h    ; 6143  26817F0E8000
        je L614F                        ; 6149  7404
        mov al,0E0h                     ; 614B  B0E0
        jmp short L61C2                 ; 614D  EB73
L614F:
        mov dx,word ptr es:[si+8h]      ; 614F  268B5408
        mov cl,3h                       ; 6153  B103
        shr dx,cl                       ; 6155  D3EA
        mov word ptr es:[bx+21h],dx     ; 6157  26895721
        mov byte ptr es:[si],0h         ; 615B  26C60400
        mov cx,word ptr es:[si+4h]      ; 615F  268B4C04
        shl cx,1                        ; 6163  D1E1
        shl cx,1                        ; 6165  D1E1
        sub cx,dx                       ; 6167  2BCA
        or cx,cx                        ; 6169  0BC9
        jne L6171                       ; 616B  7504
        mov al,0DEh                     ; 616D  B0DE
        jmp short L61C2                 ; 616F  EB51
L6171:
        mov word ptr ds:[9E3Dh],cx      ; 6171  890E3D9E
        call L64DA                      ; 6175  E86203
        push ds                         ; 6178  1E
        mov dx,5Ch                      ; 6179  BA5C00
        mov ds,word ptr ds:[9EAAh]      ; 617C  8E1EAA9E
        mov ax,2700h                    ; 6180  B80027
        int 21h                         ; 6183  CD21
        pop ds                          ; 6185  1F
        cmp byte ptr ds:[9C4Bh],0h      ; 6186  803E4B9C00
        jne L61BA                       ; 618B  752D
        or al,al                        ; 618D  0AC0
        je L61B0                        ; 618F  741F
        cmp al,1h                       ; 6191  3C01
        je L61B0                        ; 6193  741B
        cmp al,3h                       ; 6195  3C03
        je L61B0                        ; 6197  7417
        cmp al,2h                       ; 6199  3C02
        je L61A1                        ; 619B  7404
        mov al,0D4h                     ; 619D  B0D4
        jmp short L61C2                 ; 619F  EB21
L61A1:
        call L6328                      ; 61A1  E88401
        sub word ptr ds:[9E3Dh],cx      ; 61A4  290E3D9E
        mov cx,word ptr ds:[9E3Dh]      ; 61A8  8B0E3D9E
        jcxz L61B0                      ; 61AC  E302
        jmp short L6171                 ; 61AE  EBC1
L61B0:
        call L61F4                      ; 61B0  E84100
        call L626B                      ; 61B3  E8B500
        jb L61C9                        ; 61B6  7211
        jmp short L61C8                 ; 61B8  EB0E
L61BA:
        mov al,ds:[9C4Bh]               ; 61BA  A04B9C
        mov byte ptr ds:[9C4Bh],0h      ; 61BD  C6064B9C00
L61C2:
        mov ds:[9CA1h],al               ; 61C2  A2A19C
        stc                             ; 61C5  F9
        jmp short L61C9                 ; 61C6  EB01
L61C8:
        clc                             ; 61C8  F8
L61C9:
        pop es                          ; 61C9  07
        pop ds                          ; 61CA  1F
        pop si                          ; 61CB  5E
        pop di                          ; 61CC  5F
        pop bx                          ; 61CD  5B
        ret                             ; 61CE  C3
L61CF:
        mov ax,word ptr [si+0Ch]        ; 61CF  8B440C
        cmp ax,0FFFFh                   ; 61D2  3DFFFF
        je L61E0                        ; 61D5  7409
        mov byte ptr ds:[9CA1h],0E3h    ; 61D7  C606A19CE3
        stc                             ; 61DC  F9
        jmp short L61F3                 ; 61DD  EB14

        db      90h                ; 61DF
L61E0:
        mov ax,ds:[9EACh]               ; 61E0  A1AC9E
        add ax,10h                      ; 61E3  051000
        mov ds:[9EAEh],ax               ; 61E6  A3AE9E
        mov ds:[9EB4h],ax               ; 61E9  A3B49E
        mov word ptr ds:[9EB6h],0h      ; 61EC  C706B69E0000
        clc                             ; 61F2  F8
L61F3:
        ret                             ; 61F3  C3
L61F4:
        push ax                         ; 61F4  50
        push bx                         ; 61F5  53
        push cx                         ; 61F6  51
        mov bx,5Ch                      ; 61F7  BB5C00
        mov si,80h                      ; 61FA  BE8000
        mov es,word ptr ds:[9EAAh]      ; 61FD  8E06AA9E
        mov ax,word ptr es:[si+8h]      ; 6201  268B4408
        mov cx,10h                      ; 6205  B91000
        mul cx                          ; 6208  F7E1
        mov cx,word ptr es:[bx+10h]     ; 620A  268B4F10
        sub cx,ax                       ; 620E  2BC8
        mov word ptr ds:[9F78h],cx      ; 6210  890E789F
        jae L6217                       ; 6214  7301
        inc dx                          ; 6216  42
L6217:
        mov cx,word ptr es:[bx+12h]     ; 6217  268B4F12
        sub cx,dx                       ; 621B  2BCA
        mov word ptr ds:[9F72h],cx      ; 621D  890E729F
        mov cx,word ptr ds:[9EACh]      ; 6221  8B0EAC9E
        mov word ptr ds:[9F76h],cx      ; 6225  890E769F
        mov word ptr ds:[9F7Ch],cx      ; 6229  890E7C9F
        mov word ptr ds:[9F62h],cx      ; 622D  890E629F
        mov dx,word ptr ds:[9EAEh]      ; 6231  8B16AE9E
        mov ax,word ptr es:[si+0Eh]     ; 6235  268B440E
        add ax,dx                       ; 6239  03C2
        mov ds:[9F82h],ax               ; 623B  A3829F
        mov ds:[9F64h],ax               ; 623E  A3649F
        mov ax,word ptr es:[si+16h]     ; 6241  268B4416
        add ax,dx                       ; 6245  03C2
        mov ds:[9F70h],ax               ; 6247  A3709F
        mov ds:[9F5Eh],ax               ; 624A  A35E9F
        mov ds:[9F58h],ax               ; 624D  A3589F
        mov ax,word ptr es:[si+10h]     ; 6250  268B4410
        mov ds:[9F80h],ax               ; 6254  A3809F
        mov ds:[9F66h],ax               ; 6257  A3669F
        mov ax,word ptr es:[si+14h]     ; 625A  268B4414
        mov ds:[9F84h],ax               ; 625E  A3849F
        mov ds:[9F60h],ax               ; 6261  A3609F
        mov ds:[9F5Ah],ax               ; 6264  A35A9F
        pop cx                          ; 6267  59
        pop bx                          ; 6268  5B
        pop ax                          ; 6269  58
        ret                             ; 626A  C3
L626B:
        mov si,80h                      ; 626B  BE8000
        mov es,word ptr ds:[9EAAh]      ; 626E  8E06AA9E
        mov ax,word ptr es:[si+6h]      ; 6272  268B4406
        mov ds:[9E39h],ax               ; 6276  A3399E
        or ax,ax                        ; 6279  0BC0
        jne L6280                       ; 627B  7503
        jmp short L62E3                 ; 627D  EB64

        db      90h                ; 627F
L6280:
        mov bx,5Ch                      ; 6280  BB5C00
        mov word ptr es:[bx+21h],1h     ; 6283  26C747210100
        mov word ptr es:[bx+23h],0h     ; 6289  26C747230000
        mov bx,word ptr es:[si+18h]     ; 628F  268B5C18
        cmp bx,0h                       ; 6293  83FB00
        jne L629B                       ; 6296  7503
        mov bx,1Ah                      ; 6298  BB1A00
L629B:
        push dx                         ; 629B  52
        push ds                         ; 629C  1E
        mov dx,80h                      ; 629D  BA8000
        mov ds,word ptr ds:[9EAAh]      ; 62A0  8E1EAA9E
        mov ax,1A00h                    ; 62A4  B8001A
        int 21h                         ; 62A7  CD21
        pop ds                          ; 62A9  1F
        pop dx                          ; 62AA  5A
        mov cx,word ptr ds:[9E39h]      ; 62AB  8B0E399E
        jcxz L62E3                      ; 62AF  E332
L62B1:
        cmp bx,80h                      ; 62B1  81FB8000
        jb L62BC                        ; 62B5  7205
        call L62E5                      ; 62B7  E82B00
        jb L62E4                        ; 62BA  7228
L62BC:
        mov di,word ptr es:[bx+si]      ; 62BC  268B38
        add bx,2h                       ; 62BF  83C302
        cmp bx,80h                      ; 62C2  81FB8000
        jb L62CD                        ; 62C6  7205
        call L62E5                      ; 62C8  E81A00
        jb L62E4                        ; 62CB  7217
L62CD:
        mov ax,word ptr es:[bx+si]      ; 62CD  268B00
        add ax,dx                       ; 62D0  03C2
        push es                         ; 62D2  06
        mov es,ax                       ; 62D3  8EC0
        mov ax,word ptr es:[di]         ; 62D5  268B05
        add ax,dx                       ; 62D8  03C2
        mov word ptr es:[di],ax         ; 62DA  268905
        pop es                          ; 62DD  07
        add bx,2h                       ; 62DE  83C302
        loop L62B1                      ; 62E1  E2CE
L62E3:
        clc                             ; 62E3  F8
L62E4:
        ret                             ; 62E4  C3
L62E5:
        push ax                         ; 62E5  50
        push cx                         ; 62E6  51
        push dx                         ; 62E7  52
        push di                         ; 62E8  57
        push si                         ; 62E9  56
        push ds                         ; 62EA  1E
        mov cx,1h                       ; 62EB  B90100
        mov dx,5Ch                      ; 62EE  BA5C00
        mov si,80h                      ; 62F1  BE8000
        mov ds,word ptr ds:[9EAAh]      ; 62F4  8E1EAA9E
        mov byte ptr [si],0h            ; 62F8  C60400
        mov ax,2700h                    ; 62FB  B80027
        int 21h                         ; 62FE  CD21
L6300:
        cmp byte ptr ds:[9C4Bh],0h      ; 6300  803E4B9C00
        jne L630F                       ; 6305  7508
        or al,al                        ; 6307  0AC0
        je L631D                        ; 6309  7412
        mov al,0E2h                     ; 630B  B0E2
        jmp short L6317                 ; 630D  EB08
L630F:
        mov al,ds:[9C4Bh]               ; 630F  A04B9C
        mov byte ptr ds:[9C4Bh],0h      ; 6312  C6064B9C00
L6317:
        mov ds:[9CA1h],al               ; 6317  A2A19C
        stc                             ; 631A  F9
        jmp short L6321                 ; 631B  EB04
L631D:
        mov bx,0h                       ; 631D  BB0000
        clc                             ; 6320  F8
L6321:
        pop ds                          ; 6321  1F
        pop si                          ; 6322  5E
        pop di                          ; 6323  5F
        pop dx                          ; 6324  5A
        pop cx                          ; 6325  59
        pop ax                          ; 6326  58
        ret                             ; 6327  C3
L6328:
        push ax                         ; 6328  50
        push bx                         ; 6329  53
        push cx                         ; 632A  51
        push dx                         ; 632B  52
        push es                         ; 632C  06
        push cx                         ; 632D  51
        mov ax,ds:[9EB6h]               ; 632E  A1B69E
        mov cl,4h                       ; 6331  B104
        shr ax,cl                       ; 6333  D3E8
        add word ptr ds:[9EB4h],ax      ; 6335  0106B49E
        and word ptr ds:[9EB6h],0Fh     ; 6339  8126B69E0F00
        pop cx                          ; 633F  59
        mov ax,cx                       ; 6340  8BC1
        mov bx,5Ch                      ; 6342  BB5C00
        mov es,word ptr ds:[9EAAh]      ; 6345  8E06AA9E
        mov cx,word ptr es:[bx+0Eh]     ; 6349  268B4F0E
        mul cx                          ; 634D  F7E1
        mov bx,ax                       ; 634F  8BD8
        mov cl,4h                       ; 6351  B104
        shr ax,cl                       ; 6353  D3E8
        add word ptr ds:[9EB4h],ax      ; 6355  0106B49E
        db      81h,0E3h,0Fh,0h                         ; 6359  and    bx,0xf
        add word ptr ds:[9EB6h],bx      ; 635D  011EB69E
        pop es                          ; 6361  07
        pop dx                          ; 6362  5A
        pop cx                          ; 6363  59
        pop bx                          ; 6364  5B
        pop ax                          ; 6365  58
        ret                             ; 6366  C3
int24_crit:
        sti                             ; 6367  FB
        test ah,80h                     ; 6368  F6C480
        jne L6378                       ; 636B  750B
        mov ax,di                       ; 636D  8BC7
        and ax,0Eh                      ; 636F  250E00
        add al,0C8h                     ; 6372  04C8
        mov cs:[9C4Bh],al               ; 6374  2EA24B9C
L6378:
        pop ax                          ; 6378  58
        pop ax                          ; 6379  58
        pop ax                          ; 637A  58
        pop ax                          ; 637B  58
        pop bx                          ; 637C  5B
        pop cx                          ; 637D  59
        pop dx                          ; 637E  5A
        pop si                          ; 637F  5E
        pop di                          ; 6380  5F
        pop bp                          ; 6381  5D
        pop ds                          ; 6382  1F
        pop es                          ; 6383  07
        iret                            ; 6384  CF
L6385:
        push bx                         ; 6385  53
        push di                         ; 6386  57
        push ds                         ; 6387  1E
        push es                         ; 6388  06
        mov al,1h                       ; 6389  B001
        call L6536                      ; 638B  E8A801
        jae L6393                       ; 638E  7303
        jmp near ptr L641A              ; 6390  E98700
L6393:
        call L102A                      ; 6393  E894AC
        jb L639F                        ; 6396  7207
        cmp byte ptr [si-63B4h],2Ch     ; 6398  80BC4C9C2C
        je L63A6                        ; 639D  7407
L639F:
        mov byte ptr ds:[9CA1h],0EEh    ; 639F  C606A19CEE
        jmp short L6416                 ; 63A4  EB70
L63A6:
        inc si                          ; 63A6  46
        dec cx                          ; 63A7  49
        call L102A                      ; 63A8  E87FAC
        jae L63B4                       ; 63AB  7307
        mov byte ptr ds:[9CA1h],0C0h    ; 63AD  C606A19CC0
        jmp short L6416                 ; 63B2  EB62
L63B4:
        call L1C95                      ; 63B4  E8DEB8
        jb L6416                        ; 63B7  725D
        cmp di,0h                       ; 63B9  83FF00
        jne L63C2                       ; 63BC  7504
        mov dx,word ptr ds:[9F76h]      ; 63BE  8B16769F
L63C2:
        mov word ptr ds:[9EB4h],dx      ; 63C2  8916B49E
        mov ds:[9EB6h],ax               ; 63C6  A3B69E
        call L102A                      ; 63C9  E85EAC
        jb L63D5                        ; 63CC  7207
        cmp byte ptr [si-63B4h],2Ch     ; 63CE  80BC4C9C2C
        je L63DC                        ; 63D3  7407
L63D5:
        mov byte ptr ds:[9CA1h],0EEh    ; 63D5  C606A19CEE
        jmp short L6416                 ; 63DA  EB3A
L63DC:
        inc si                          ; 63DC  46
        dec cx                          ; 63DD  49
        call L102A                      ; 63DE  E849AC
        jae L63EA                       ; 63E1  7307
        mov byte ptr ds:[9CA1h],0C4h    ; 63E3  C606A19CC4
        jmp short L6416                 ; 63E8  EB2C
L63EA:
        call L1D22                      ; 63EA  E835B9
        jb L6416                        ; 63ED  7227
        mov ds:[9E3Dh],ax               ; 63EF  A33D9E
        call L102A                      ; 63F2  E835AC
        jb L63FE                        ; 63F5  7207
        mov byte ptr ds:[9CA1h],86h     ; 63F7  C606A19C86
        jmp short L6416                 ; 63FC  EB18
L63FE:
        call L5CCB                      ; 63FE  E8CAF8
        mov byte ptr ds:[9CA1h],0E5h    ; 6401  C606A19CE5
        call L10C6                      ; 6406  E8BDAC
        call L6423                      ; 6409  E81700
        jb L641A                        ; 640C  720C
        call L4241                      ; 640E  E830DE
        call L1113                      ; 6411  E8FFAC
        jmp short L641D                 ; 6414  EB07
L6416:
        mov word ptr ds:[9CA4h],si      ; 6416  8936A49C
L641A:
        stc                             ; 641A  F9
        jmp short L641E                 ; 641B  EB01
L641D:
        clc                             ; 641D  F8
L641E:
        pop es                          ; 641E  07
        pop ds                          ; 641F  1F
        pop di                          ; 6420  5F
        pop bx                          ; 6421  5B
        ret                             ; 6422  C3
L6423:
        push bx                         ; 6423  53
        push cx                         ; 6424  51
        push dx                         ; 6425  52
        push di                         ; 6426  57
        push si                         ; 6427  56
        push ds                         ; 6428  1E
        push es                         ; 6429  06
        call L64F2                      ; 642A  E8C500
        mov ax,ds:[9E3Dh]               ; 642D  A13D9E
        xor dx,dx                       ; 6430  33D2
        mov cx,80h                      ; 6432  B98000
        div cx                          ; 6435  F7F1
        or dx,dx                        ; 6437  0BD2
        je L643C                        ; 6439  7401
        inc ax                          ; 643B  40
L643C:
        mov ds:[9E3Bh],ax               ; 643C  A33B9E
        or ax,ax                        ; 643F  0BC0
        jne L6446                       ; 6441  7503
        jmp near ptr L64CC              ; 6443  E98600
L6446:
        call L64DA                      ; 6446  E89100
        push ds                         ; 6449  1E
        mov dx,5Ch                      ; 644A  BA5C00
        mov ds,word ptr ds:[9EAAh]      ; 644D  8E1EAA9E
        mov ax,1600h                    ; 6451  B80016
        int 21h                         ; 6454  CD21
        pop ds                          ; 6456  1F
        cmp byte ptr ds:[9C4Bh],0h      ; 6457  803E4B9C00
        je L6461                        ; 645C  7403
        jmp short L64BE                 ; 645E  EB5E

        db      90h                ; 6460
L6461:
        mov bx,5Ch                      ; 6461  BB5C00
        xor ax,ax                       ; 6464  33C0
        mov byte ptr [bx+20h],al        ; 6466  884720
        mov word ptr [bx+21h],ax        ; 6469  894721
        mov word ptr [bx+23h],ax        ; 646C  894723
        mov cx,word ptr ds:[9E3Bh]      ; 646F  8B0E3B9E
        push ds                         ; 6473  1E
        mov ds,word ptr ds:[9EAAh]      ; 6474  8E1EAA9E
        mov dx,5Ch                      ; 6478  BA5C00
        mov ax,2800h                    ; 647B  B80028
        int 21h                         ; 647E  CD21
        pop ds                          ; 6480  1F
        cmp byte ptr ds:[9C4Bh],0h      ; 6481  803E4B9C00
        jne L64BE                       ; 6486  7536
        cmp al,0h                       ; 6488  3C00
        je L6494                        ; 648A  7408
        cmp al,2h                       ; 648C  3C02
        je L6494                        ; 648E  7404
        mov al,0E1h                     ; 6490  B0E1
        jmp short L64C6                 ; 6492  EB32
L6494:
        push ds                         ; 6494  1E
        mov bx,5Ch                      ; 6495  BB5C00
        mov ax,ds:[9E3Dh]               ; 6498  A13D9E
        mov word ptr [bx+10h],ax        ; 649B  894710
        mov word ptr [bx+12h],0h        ; 649E  C747120000
        mov dx,bx                       ; 64A3  8BD3
        mov ds,word ptr ds:[9EAAh]      ; 64A5  8E1EAA9E
        mov ax,1000h                    ; 64A9  B80010
        int 21h                         ; 64AC  CD21
        pop ds                          ; 64AE  1F
        cmp byte ptr ds:[9C4Bh],0h      ; 64AF  803E4B9C00
        jne L64BE                       ; 64B4  7508
        cmp al,0h                       ; 64B6  3C00
        je L64CC                        ; 64B8  7412
        mov al,0D4h                     ; 64BA  B0D4
        jmp short L64C6                 ; 64BC  EB08
L64BE:
        mov al,ds:[9C4Bh]               ; 64BE  A04B9C
        mov byte ptr ds:[9C4Bh],0h      ; 64C1  C6064B9C00
L64C6:
        mov ds:[9CA1h],al               ; 64C6  A2A19C
        stc                             ; 64C9  F9
        jb L64CD                        ; 64CA  7201
L64CC:
        clc                             ; 64CC  F8
L64CD:
        pushf                           ; 64CD  9C
        call L651D                      ; 64CE  E84C00
        popf                            ; 64D1  9D
        pop es                          ; 64D2  07
        pop ds                          ; 64D3  1F
        pop si                          ; 64D4  5E
        pop di                          ; 64D5  5F
        pop dx                          ; 64D6  5A
        pop cx                          ; 64D7  59
        pop bx                          ; 64D8  5B
        ret                             ; 64D9  C3
L64DA:
        push ax                         ; 64DA  50
        push bx                         ; 64DB  53
        push cx                         ; 64DC  51
        push dx                         ; 64DD  52
        push ds                         ; 64DE  1E
        mov dx,word ptr ds:[9EB6h]      ; 64DF  8B16B69E
        mov ds,word ptr ds:[9EB4h]      ; 64E3  8E1EB49E
        mov ax,1A00h                    ; 64E7  B8001A
        int 21h                         ; 64EA  CD21
        pop ds                          ; 64EC  1F
        pop dx                          ; 64ED  5A
        pop cx                          ; 64EE  59
        pop bx                          ; 64EF  5B
        pop ax                          ; 64F0  58
        ret                             ; 64F1  C3
L64F2:
        push ax                         ; 64F2  50
        push bx                         ; 64F3  53
        push cx                         ; 64F4  51
        push es                         ; 64F5  06
        cmp byte ptr ds:[8C5Bh],2h      ; 64F6  803E5B8C02
        jb L650C                        ; 64FB  720F
        mov ah,2Fh                      ; 64FD  B42F
        int 21h                         ; 64FF  CD21
        mov ax,es                       ; 6501  8CC0
        mov ds:[9EB0h],ax               ; 6503  A3B09E
        mov word ptr ds:[9EB2h],bx      ; 6506  891EB29E
        jmp short L6518                 ; 650A  EB0C
L650C:
        mov ax,ds:[9EACh]               ; 650C  A1AC9E
        mov ds:[9EB0h],ax               ; 650F  A3B09E
        mov word ptr ds:[9EB2h],80h     ; 6512  C706B29E8000
L6518:
        pop es                          ; 6518  07
        pop cx                          ; 6519  59
        pop bx                          ; 651A  5B
        pop ax                          ; 651B  58
        ret                             ; 651C  C3
L651D:
        pushf                           ; 651D  9C
        push ax                         ; 651E  50
        push cx                         ; 651F  51
        push dx                         ; 6520  52
        push ds                         ; 6521  1E
        mov ax,ds:[9EB0h]               ; 6522  A1B09E
        mov dx,word ptr ds:[9EB2h]      ; 6525  8B16B29E
        mov ds,ax                       ; 6529  8ED8
        mov ax,1A00h                    ; 652B  B8001A
        int 21h                         ; 652E  CD21
        pop ds                          ; 6530  1F
        pop dx                          ; 6531  5A
        pop cx                          ; 6532  59
        pop ax                          ; 6533  58
        popf                            ; 6534  9D
        ret                             ; 6535  C3
L6536:
        inc si                          ; 6536  46
        dec cx                          ; 6537  49
        call L102A                      ; 6538  E8EFAA
        jae L6544                       ; 653B  7307
        mov byte ptr ds:[9CA1h],0DBh    ; 653D  C606A19CDB
        jmp short L6567                 ; 6542  EB23
L6544:
        mov word ptr ds:[9C72h],si      ; 6544  8936729C
        lea si,ds:[9C4Ch]               ; 6548  8D364C9C
        add si,word ptr ds:[9C72h]      ; 654C  0336729C
        call L656D                      ; 6550  E81A00
        pushf                           ; 6553  9C
        sub si,9C4Ch                    ; 6554  81EE4C9C
        mov ax,si                       ; 6558  8BC6
        sub ax,word ptr ds:[9C72h]      ; 655A  2B06729C
        sub cx,ax                       ; 655E  2BC8
        mov word ptr ds:[9CA4h],si      ; 6560  8936A49C
        popf                            ; 6564  9D
        jae L656C                       ; 6565  7305
L6567:
        mov word ptr ds:[9CA4h],si      ; 6567  8936A49C
        stc                             ; 656B  F9
L656C:
        ret                             ; 656C  C3
L656D:
        push ax                         ; 656D  50
        push di                         ; 656E  57
        push es                         ; 656F  06
        mov es,word ptr ds:[9EAAh]      ; 6570  8E06AA9E
        mov di,5Ch                      ; 6574  BF5C00
        mov ah,29h                      ; 6577  B429
        int 21h                         ; 6579  CD21
        cmp al,0h                       ; 657B  3C00
        je L6587                        ; 657D  7408
        mov byte ptr ds:[9CA1h],0DCh    ; 657F  C606A19CDC
        stc                             ; 6584  F9
        jmp short L6588                 ; 6585  EB01
L6587:
        clc                             ; 6587  F8
L6588:
        pop es                          ; 6588  07
        pop di                          ; 6589  5F
        pop ax                          ; 658A  58
        ret                             ; 658B  C3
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

T6EED:
        dw      L6902                ; 6EED
        dw      L6903                ; 6EEF
        dw      L6909                ; 6EF1
        dw      L692C                ; 6EF3
        dw      L6932                ; 6EF5
        dw      L6933                ; 6EF7
        dw      L6949                ; 6EF9
        dw      L6950                ; 6EFB
        dw      L6961                ; 6EFD
        dw      L6967                ; 6EFF
        dw      L698A                ; 6F01
        dw      L6999                ; 6F03
        dw      L69BB                ; 6F05
        dw      L69C3                ; 6F07
        dw      L69DE                ; 6F09
        dw      L69E1                ; 6F0B
        dw      L6A0A                ; 6F0D
        dw      L6A3D                ; 6F0F
        dw      L6A54                ; 6F11
        dw      L6A83                ; 6F13
        dw      L6AB2                ; 6F15
        dw      L6AC8                ; 6F17
        dw      L6AD8                ; 6F19
        dw      L6AEE                ; 6F1B
        dw      L6B00                ; 6F1D
        dw      L6B1F                ; 6F1F
        dw      L6B45                ; 6F21
        dw      L6B4C                ; 6F23
        dw      L6B61                ; 6F25
        dw      L6B6E                ; 6F27
        dw      L6B71                ; 6F29
        dw      L6B75                ; 6F2B
        dw      L6B91                ; 6F2D
        dw      L6BAC                ; 6F2F
        dw      L6BFA                ; 6F31
        dw      L6C15                ; 6F33
        dw      L6C54                ; 6F35
        dw      L6C73                ; 6F37
        dw      L6CA1                ; 6F39
        dw      L6CC9                ; 6F3B
        dw      9F6Eh                ; 6F3D
        dw      9F74h                ; 6F3F
        dw      9F7Ah                ; 6F41
        dw      9F72h                ; 6F43
        db      53h                ; 6F45
        push cx                         ; 6F46  51
        push dx                         ; 6F47  52
        push di                         ; 6F48  57
        push si                         ; 6F49  56
        push es                         ; 6F4A  06
        call L0E4F                      ; 6F4B  E8019F
        call L0E74                      ; 6F4E  E8239F
        call L7873                      ; 6F51  E81F09
        mov word ptr ds:[9CA2h],6F4h    ; 6F54  C706A29CF406
L6F5A:
        call L1305                      ; 6F5A  E8A8A3
        call L6FAB                      ; 6F5D  E84B00
        call L782D                      ; 6F60  E8CA08
        call L702F                      ; 6F63  E8C900
L6F66:
        call L70AC                      ; 6F66  E84301
        mov ax,ds:[8C63h]               ; 6F69  A1638C
        cmp ah,3Fh                      ; 6F6C  80FC3F
        je L6F90                        ; 6F6F  741F
        cmp ah,3Bh                      ; 6F71  80FC3B
        je L6F80                        ; 6F74  740A
        cmp ah,41h                      ; 6F76  80FC41
        jne L6F66                       ; 6F79  75EB
        call L7B54                      ; 6F7B  E8D60B
        jmp short L6F66                 ; 6F7E  EBE6
L6F80:
        call L833B                      ; 6F80  E8B813
        jae L6F5A                       ; 6F83  73D5
        call L106B                      ; 6F85  E8E3A0
        call L0EF7                      ; 6F88  E86C9F
        call L702F                      ; 6F8B  E8A100
        jmp short L6F66                 ; 6F8E  EBD6
L6F90:
        mov word ptr ds:[9CA2h],468h    ; 6F90  C706A29C6804
        call L78B2                      ; 6F96  E81909
        call L0E85                      ; 6F99  E8E99E
        call L5CB2                      ; 6F9C  E813ED
        call L1113                      ; 6F9F  E871A1
        xor ax,ax                       ; 6FA2  33C0
        pop es                          ; 6FA4  07
        pop si                          ; 6FA5  5E
        pop di                          ; 6FA6  5F
        pop dx                          ; 6FA7  5A
        pop cx                          ; 6FA8  59
        pop bx                          ; 6FA9  5B
        ret                             ; 6FAA  C3
L6FAB:
        call L5CED                      ; 6FAB  E83FED
        mov es,word ptr ds:[8C65h]      ; 6FAE  8E06658C
        lea si,ds:[0A6A3h]              ; 6FB2  8D36A3A6
        mov di,14h                      ; 6FB6  BF1400
        mov ah,0Eh                      ; 6FB9  B40E
        call L110A                      ; 6FBB  E84CA1
        call L6FC9                      ; 6FBE  E80800
        lea si,ds:[0AC45h]              ; 6FC1  8D3645AC
        call L1043                      ; 6FC5  E87BA0
        ret                             ; 6FC8  C3
L6FC9:
        mov es,word ptr ds:[8C65h]      ; 6FC9  8E06658C
        call L709A                      ; 6FCD  E8CA00
        mov di,780h                     ; 6FD0  BF8007
        push di                         ; 6FD3  57
        mov ax,720h                     ; 6FD4  B82007
        mov cx,370h                     ; 6FD7  B97003
        rep stosw                       ; 6FDA  F3AB
        pop di                          ; 6FDC  5F
        lea si,ds:[0A7F3h]              ; 6FDD  8D36F3A7
        call L110A                      ; 6FE1  E826A1
        mov cx,820h                     ; 6FE4  B92008
        sub cx,di                       ; 6FE7  2BCF
        shr cx,1                        ; 6FE9  D1E9
        dec cx                          ; 6FEB  49
        push cx                         ; 6FEC  51
        cmp cx,14h                      ; 6FED  83F914
        jbe L6FF5                       ; 6FF0  7603
        mov cx,14h                      ; 6FF2  B91400
L6FF5:
        mov ax,0A20h                    ; 6FF5  B8200A
        rep stosw                       ; 6FF8  F3AB
        mov ah,7h                       ; 6FFA  B407
        pop cx                          ; 6FFC  59
        sub cx,14h                      ; 6FFD  83E914
        jbe L7004                       ; 7000  7602
        rep stosw                       ; 7002  F3AB
L7004:
        mov al,0BAh                     ; 7004  B0BA
        stosw                           ; 7006  AB
        mov al,0C7h                     ; 7007  B0C7
        stosw                           ; 7009  AB
        mov al,0C4h                     ; 700A  B0C4
        mov cx,4Eh                      ; 700C  B94E00
        rep stosw                       ; 700F  F3AB
        mov al,0B6h                     ; 7011  B0B6
        stosw                           ; 7013  AB
        mov al,0BAh                     ; 7014  B0BA
        mov cx,9h                       ; 7016  B90900
L7019:
        stosw                           ; 7019  AB
        add di,9Ch                      ; 701A  81C79C00
        stosw                           ; 701E  AB
        loop L7019                      ; 701F  E2F8
        mov al,0C8h                     ; 7021  B0C8
        stosw                           ; 7023  AB
        mov al,0CDh                     ; 7024  B0CD
        mov cx,4Eh                      ; 7026  B94E00
        rep stosw                       ; 7029  F3AB
        mov al,0BCh                     ; 702B  B0BC
        stosw                           ; 702D  AB
        ret                             ; 702E  C3
L702F:
        push ax                         ; 702F  50
        push bx                         ; 7030  53
        push cx                         ; 7031  51
        push di                         ; 7032  57
        push si                         ; 7033  56
        call L1305                      ; 7034  E8CEA2
        mov di,140h                     ; 7037  BF4001
        lea si,ds:[0A6CFh]              ; 703A  8D36CFA6
        mov cx,4Fh                      ; 703E  B94F00
        mov ah,7h                       ; 7041  B407
        mov es,word ptr ds:[8C65h]      ; 7043  8E06658C
        cld                             ; 7047  FC
L7048:
        lodsb                           ; 7048  AC
        stosw                           ; 7049  AB
        loop L7048                      ; 704A  E2FC
        mov cx,8h                       ; 704C  B90800
        mov di,1EBh                     ; 704F  BFEB01
L7052:
        push cx                         ; 7052  51
        push di                         ; 7053  57
        mov cx,4Bh                      ; 7054  B94B00
        lea si,ds:[9FDBh]               ; 7057  8D36DB9F
L705B:
        lodsb                           ; 705B  AC
        stosb                           ; 705C  AA
        inc di                          ; 705D  47
        loop L705B                      ; 705E  E2FB
        pop di                          ; 7060  5F
        add di,0A0h                     ; 7061  81C7A000
        pop cx                          ; 7065  59
        loop L7052                      ; 7066  E2EA
        mov ah,31h                      ; 7068  B431
        mov cx,8h                       ; 706A  B90800
        mov di,1E4h                     ; 706D  BFE401
        lea si,ds:[0A053h]              ; 7070  8D3653A0
L7074:
        push cx                         ; 7074  51
        push di                         ; 7075  57
        mov al,ah                       ; 7076  8AC4
        stosb                           ; 7078  AA
        add di,5h                       ; 7079  83C705
        mov cx,4Bh                      ; 707C  B94B00
L707F:
        lodsb                           ; 707F  AC
        stosb                           ; 7080  AA
        inc di                          ; 7081  47
        loop L707F                      ; 7082  E2FB
        pop di                          ; 7084  5F
        pop cx                          ; 7085  59
        add di,0A0h                     ; 7086  81C7A000
        inc ah                          ; 708A  FEC4
        loop L7074                      ; 708C  E2E6
        call L709A                      ; 708E  E80900
        call L1322                      ; 7091  E88EA2
        pop si                          ; 7094  5E
        pop di                          ; 7095  5F
        pop cx                          ; 7096  59
        pop bx                          ; 7097  5B
        pop ax                          ; 7098  58
        ret                             ; 7099  C3
L709A:
        mov di,6E0h                     ; 709A  BFE006
        mov cx,4Eh                      ; 709D  B94E00
        mov ax,7C9h                     ; 70A0  B8C907
        stosw                           ; 70A3  AB
        mov al,0CDh                     ; 70A4  B0CD
        rep stosw                       ; 70A6  F3AB
        mov al,0BBh                     ; 70A8  B0BB
        stosw                           ; 70AA  AB
        ret                             ; 70AB  C3
L70AC:
        mov ax,ds:[0A02Ah]              ; 70AC  A12AA0
        push ax                         ; 70AF  50
        mov bl,7h                       ; 70B0  B307
        mul bl                          ; 70B2  F6E3
        mov bl,al                       ; 70B4  8AD8
        xor bh,bh                       ; 70B6  32FF
        add bx,740Eh                    ; 70B8  81C30E74
        mov al,ds:[0A026h]              ; 70BC  A026A0
        mov ds:[8C5Ch],al               ; 70BF  A25C8C
        pop ax                          ; 70C2  58
        mov byte ptr ds:[8C5Dh],3h      ; 70C3  C6065D8C03
        add byte ptr ds:[8C5Dh],ah      ; 70C8  00265D8C
        call L5CB2                      ; 70CC  E8E3EB
        mov di,word ptr ds:[0A027h]     ; 70CF  8B3E27A0
        mov cl,byte ptr ds:[0A029h]     ; 70D3  8A0E29A0
        mov ch,byte ptr [bx+1h]         ; 70D7  8A6F01
L70DA:
        call L0EF7                      ; 70DA  E81A9E
        cmp al,20h                      ; 70DD  3C20
        jb L70F7                        ; 70DF  7216
        call L55FE                      ; 70E1  E81AE5
        call L0FAA                      ; 70E4  E8C39E
        mov ah,0Eh                      ; 70E7  B40E
        call L12E3                      ; 70E9  E8F7A1
        call L566E                      ; 70EC  E87FE5
        jae L70DA                       ; 70EF  73E9
        mov ax,0Dh                      ; 70F1  B80D00
        jmp short L7148                 ; 70F4  EB52

        db      90h                ; 70F6
L70F7:
        mov word ptr ds:[0A027h],di     ; 70F7  893E27A0
        mov byte ptr ds:[0A029h],cl     ; 70FB  880E29A0
        lea dx,ds:[73AAh]               ; 70FF  8D16AA73
        call L0FB5                      ; 7103  E8AF9E
        jb L710D                        ; 7106  7205
        mov ds:[8C63h],ax               ; 7108  A3638C
        jmp dx                          ; 710B  FFE2
L710D:
        lea dx,ds:[73E0h]               ; 710D  8D16E073
        call L0FB5                      ; 7111  E8A19E
        jb L7141                        ; 7114  722B
        mov ds:[8C63h],ax               ; 7116  A3638C
        call dx                         ; 7119  FFD2
        jmp short L70DA                 ; 711B  EBBD
L711D:
        call L5697                      ; 711D  E877E5
        jae L70DA                       ; 7120  73B8
        mov ax,0F00h                    ; 7122  B8000F
        jmp short L7148                 ; 7125  EB21

        db      90h                ; 7127
L7128:
        call L566E                      ; 7128  E843E5
        jae L70DA                       ; 712B  73AD
        mov ax,0Dh                      ; 712D  B80D00
        jmp short L7148                 ; 7130  EB16

        db      90h                ; 7132
L7133:
        call L5770                      ; 7133  E83AE6
        jb L7146                        ; 7136  720E
        jmp short L70DA                 ; 7138  EBA0
L713A:
        call L5799                      ; 713A  E85CE6
        jb L7148                        ; 713D  7209
        jmp short L70DA                 ; 713F  EB99
L7141:
        call L126F                      ; 7141  E82BA1
        jmp short L70DA                 ; 7144  EB94
L7146:
        mov ah,0h                       ; 7146  B400
L7148:
        mov ds:[8C63h],ax               ; 7148  A3638C
        mov al,ds:[8C5Ch]               ; 714B  A05C8C
        mov ds:[0A026h],al              ; 714E  A226A0
        call L55F4                      ; 7151  E8A0E4
        call L1305                      ; 7154  E8AEA1
        call L7163                      ; 7157  E80900
        call L1322                      ; 715A  E8C5A1
        jae L7162                       ; 715D  7303
        jmp near ptr L70DA              ; 715F  E978FF
L7162:
        ret                             ; 7162  C3
L7163:
        mov byte ptr ds:[9CA1h],0FFh    ; 7163  C606A19CFF
        mov ax,ds:[8C63h]               ; 7168  A1638C
        call L72D1                      ; 716B  E86301
        call L7320                      ; 716E  E8AF01
        mov dx,word ptr [bx+5h]         ; 7171  8B5705
        call dx                         ; 7174  FFD2
        jae L7198                       ; 7176  7320
        call L7320                      ; 7178  E8A501
        mov ch,cl                       ; 717B  8AE9
        mov ah,byte ptr [bx]            ; 717D  8A27
        add ah,al                       ; 717F  02E0
        mov byte ptr ds:[8C5Ch],ah      ; 7181  88265C8C
        call L735D                      ; 7185  E8D501
        call L5CB2                      ; 7188  E827EB
        call L702F                      ; 718B  E8A1FE
        call L106B                      ; 718E  E8DA9E
        call L702F                      ; 7191  E89BFE
        stc                             ; 7194  F9
        jmp short L719C                 ; 7195  EB05

        db      90h                ; 7197
L7198:
        call L71B8                      ; 7198  E81D00
        clc                             ; 719B  F8
L719C:
        ret                             ; 719C  C3
L719D:
        push ax                         ; 719D  50
        db      86h,0C4h                                ; 719E  xchg   ah,al
        call L11BB                      ; 71A0  E818A0
        db      86h,0C4h                                ; 71A3  xchg   ah,al
        stosb                           ; 71A5  AA
        inc di                          ; 71A6  47
        db      86h,0C4h                                ; 71A7  xchg   ah,al
        stosb                           ; 71A9  AA
        inc di                          ; 71AA  47
        pop ax                          ; 71AB  58
        call L11BB                      ; 71AC  E80CA0
        db      86h,0C4h                                ; 71AF  xchg   ah,al
        stosb                           ; 71B1  AA
        inc di                          ; 71B2  47
        db      86h,0C4h                                ; 71B3  xchg   ah,al
        stosb                           ; 71B5  AA
        inc di                          ; 71B6  47
        ret                             ; 71B7  C3
L71B8:
        push ax                         ; 71B8  50
        push bx                         ; 71B9  53
        push cx                         ; 71BA  51
        push di                         ; 71BB  57
        push si                         ; 71BC  56
        mov ax,ds:[8C63h]               ; 71BD  A1638C
        cmp al,1Bh                      ; 71C0  3C1B
        jne L71D7                       ; 71C2  7513
        call L7320                      ; 71C4  E85901
        mov word ptr ds:[0A027h],di     ; 71C7  893E27A0
        mov byte ptr ds:[0A029h],cl     ; 71CB  880E29A0
        mov al,byte ptr [bx]            ; 71CF  8A07
        mov ds:[0A026h],al              ; 71D1  A226A0
        jmp near ptr L7273              ; 71D4  E99C00
L71D7:
        cmp ah,77h                      ; 71D7  80FC77
        jne L71E5                       ; 71DA  7509
        mov word ptr ds:[0A02Ah],0h     ; 71DC  C7062AA00000
        jmp near ptr L726D              ; 71E2  E98800
L71E5:
        cmp ah,0Fh                      ; 71E5  80FC0F
        jne L720A                       ; 71E8  7520
        mov bx,word ptr ds:[0A02Ah]     ; 71EA  8B1E2AA0
        cmp bl,0h                       ; 71EE  80FB00
        je L71F7                        ; 71F1  7404
        dec bl                          ; 71F3  FECB
        jmp short L7204                 ; 71F5  EB0D
L71F7:
        mov bl,3h                       ; 71F7  B303
        cmp bh,0h                       ; 71F9  80FF00
        je L7202                        ; 71FC  7404
        dec bh                          ; 71FE  FECF
        jmp short L7204                 ; 7200  EB02
L7202:
        mov bh,7h                       ; 7202  B707
L7204:
        mov word ptr ds:[0A02Ah],bx     ; 7204  891E2AA0
        jmp short L726D                 ; 7208  EB63
L720A:
        cmp ah,48h                      ; 720A  80FC48
        jne L7225                       ; 720D  7516
        mov bx,word ptr ds:[0A02Ah]     ; 720F  8B1E2AA0
        cmp bh,0h                       ; 7213  80FF00
        je L721C                        ; 7216  7404
        dec bh                          ; 7218  FECF
        jmp short L721E                 ; 721A  EB02
L721C:
        mov bh,7h                       ; 721C  B707
L721E:
        mov word ptr ds:[0A02Ah],bx     ; 721E  891E2AA0
        jmp short L726D                 ; 7222  EB49

        db      90h                ; 7224
L7225:
        cmp ah,50h                      ; 7225  80FC50
        jne L7240                       ; 7228  7516
        mov bx,word ptr ds:[0A02Ah]     ; 722A  8B1E2AA0
        cmp bh,7h                       ; 722E  80FF07
        je L7237                        ; 7231  7404
        inc bh                          ; 7233  FEC7
        jmp short L7239                 ; 7235  EB02
L7237:
        mov bh,0h                       ; 7237  B700
L7239:
        mov word ptr ds:[0A02Ah],bx     ; 7239  891E2AA0
        jmp short L726D                 ; 723D  EB2E

        db      90h                ; 723F
L7240:
        cmp ah,3Fh                      ; 7240  80FC3F
        je L7273                        ; 7243  742E
        cmp ah,41h                      ; 7245  80FC41
        je L7273                        ; 7248  7429
        cmp ah,3Bh                      ; 724A  80FC3B
        je L7273                        ; 724D  7424
        mov bx,word ptr ds:[0A02Ah]     ; 724F  8B1E2AA0
        cmp bl,3h                       ; 7253  80FB03
        jae L725C                       ; 7256  7304
        inc bl                          ; 7258  FEC3
        jmp short L7269                 ; 725A  EB0D
L725C:
        mov bl,0h                       ; 725C  B300
        cmp bh,7h                       ; 725E  80FF07
        jae L7267                       ; 7261  7304
        inc bh                          ; 7263  FEC7
        jmp short L7269                 ; 7265  EB02
L7267:
        mov bh,0h                       ; 7267  B700
L7269:
        mov word ptr ds:[0A02Ah],bx     ; 7269  891E2AA0
L726D:
        call L702F                      ; 726D  E8BFFD
        call L7279                      ; 7270  E80600
L7273:
        pop si                          ; 7273  5E
        pop di                          ; 7274  5F
        pop cx                          ; 7275  59
        pop bx                          ; 7276  5B
        pop ax                          ; 7277  58
        ret                             ; 7278  C3
L7279:
        push ax                         ; 7279  50
        push bx                         ; 727A  53
        push es                         ; 727B  06
        call L7320                      ; 727C  E8A100
        mov word ptr ds:[0A027h],di     ; 727F  893E27A0
        mov byte ptr ds:[0A029h],cl     ; 7283  880E29A0
        mov al,byte ptr [bx]            ; 7287  8A07
        mov ds:[0A026h],al              ; 7289  A226A0
        mov es,word ptr ds:[8C65h]      ; 728C  8E06658C
        mov bx,word ptr ds:[0A02Ah]     ; 7290  8B1E2AA0
        cmp bl,1h                       ; 7294  80FB01
        jne L729E                       ; 7297  7505
        mov bx,202Eh                    ; 7299  BB2E20
        jmp short L72A1                 ; 729C  EB03
L729E:
        mov bx,2020h                    ; 729E  BB2020
L72A1:
        cmp bl,byte ptr es:[di]         ; 72A1  263A1D
        je L72AB                        ; 72A4  7405
        cmp bh,byte ptr es:[di]         ; 72A6  263A3D
        jne L72C2                       ; 72A9  7517
L72AB:
        dec cl                          ; 72AB  FEC9
        je L72CD                        ; 72AD  741E
        test byte ptr es:[di+3h],8h     ; 72AF  26F6450308
        jne L72BB                       ; 72B4  7505
        add di,2h                       ; 72B6  83C702
        add al,1h                       ; 72B9  0401
L72BB:
        add di,2h                       ; 72BB  83C702
        add al,1h                       ; 72BE  0401
        jmp short L72A1                 ; 72C0  EBDF
L72C2:
        mov word ptr ds:[0A027h],di     ; 72C2  893E27A0
        mov byte ptr ds:[0A029h],cl     ; 72C6  880E29A0
        mov ds:[0A026h],al              ; 72CA  A226A0
L72CD:
        pop es                          ; 72CD  07
        pop bx                          ; 72CE  5B
        pop ax                          ; 72CF  58
        ret                             ; 72D0  C3
L72D1:
        push ax                         ; 72D1  50
        push ds                         ; 72D2  1E
        push es                         ; 72D3  06
        cmp al,1Bh                      ; 72D4  3C1B
        jne L72DB                       ; 72D6  7503
        call L72FF                      ; 72D8  E82400
L72DB:
        call L7320                      ; 72DB  E84200
        db      87h,0F7h                                ; 72DE  xchg   di,si
        jcxz L72FB                      ; 72E0  E319
        mov ax,ds                       ; 72E2  8CD8
        mov es,ax                       ; 72E4  8EC0
        mov ax,ds:[8C65h]               ; 72E6  A1658C
        mov ds,ax                       ; 72E9  8ED8
        cld                             ; 72EB  FC
L72EC:
        test byte ptr [si+1h],8h        ; 72EC  F6440108
        jne L72F6                       ; 72F0  7504
        add si,2h                       ; 72F2  83C602
        inc di                          ; 72F5  47
L72F6:
        lodsb                           ; 72F6  AC
        stosb                           ; 72F7  AA
        inc si                          ; 72F8  46
        loop L72EC                      ; 72F9  E2F1
L72FB:
        pop es                          ; 72FB  07
        pop ds                          ; 72FC  1F
        pop ax                          ; 72FD  58
        ret                             ; 72FE  C3
L72FF:
        call L7320                      ; 72FF  E81E00
        jcxz L731F                      ; 7302  E31B
        mov ax,ds:[0A02Ah]              ; 7304  A12AA0
        cmp al,1h                       ; 7307  3C01
        je L730F                        ; 7309  7404
        mov al,20h                      ; 730B  B020
        jmp short L7311                 ; 730D  EB02
L730F:
        mov al,2Eh                      ; 730F  B02E
L7311:
        test byte ptr es:[di+1h],8h     ; 7311  26F6450108
        jne L731B                       ; 7316  7503
        add di,2h                       ; 7318  83C702
L731B:
        stosb                           ; 731B  AA
        inc di                          ; 731C  47
        loop L7311                      ; 731D  E2F2
L731F:
        ret                             ; 731F  C3
L7320:
        push ax                         ; 7320  50
        mov ax,ds:[0A02Ah]              ; 7321  A12AA0
        mov bl,7h                       ; 7324  B307
        mul bl                          ; 7326  F6E3
        xchg bx,ax                      ; 7328  93
        add bx,740Eh                    ; 7329  81C30E74
        mov di,word ptr [bx+3h]         ; 732D  8B7F03
        mov ax,ds:[0A02Ah]              ; 7330  A12AA0
        db      86h,0E0h                                ; 7333  xchg   al,ah
        xor ah,ah                       ; 7335  32E4
        mov cl,0A0h                     ; 7337  B1A0
        mul cl                          ; 7339  F6E1
        add di,ax                       ; 733B  03F8
        mov cl,byte ptr [bx+1h]         ; 733D  8A4F01
        xor ch,ch                       ; 7340  32ED
        mov si,4Bh                      ; 7342  BE4B00
        mov ax,ds:[0A02Ah]              ; 7345  A12AA0
        db      86h,0C4h                                ; 7348  xchg   ah,al
        xor ah,ah                       ; 734A  32E4
        mul si                          ; 734C  F7E6
        lea si,ds:[0A053h]              ; 734E  8D3653A0
        add si,ax                       ; 7352  03F0
        mov al,byte ptr [bx+2h]         ; 7354  8A4702
        xor ah,ah                       ; 7357  32E4
        add si,ax                       ; 7359  03F0
        pop ax                          ; 735B  58
        ret                             ; 735C  C3
L735D:
        push ax                         ; 735D  50
        mov ax,ds:[0A02Ah]              ; 735E  A12AA0
        mov di,word ptr [bx+3h]         ; 7361  8B7F03
        mov al,ah                       ; 7364  8AC4
        mov ah,0A0h                     ; 7366  B4A0
        mul ah                          ; 7368  F6E4
        add di,ax                       ; 736A  03F8
        pop ax                          ; 736C  58
        push ax                         ; 736D  50
        push cx                         ; 736E  51
        mov ah,ch                       ; 736F  8AE5
        mov cl,al                       ; 7371  8AC8
        or cl,cl                        ; 7373  0AC9
        je L7389                        ; 7375  7412
        xor ch,ch                       ; 7377  32ED
        jcxz L7389                      ; 7379  E30E
L737B:
        test byte ptr es:[di+1h],8h     ; 737B  26F6450108
        je L7384                        ; 7380  7402
        dec ah                          ; 7382  FECC
L7384:
        add di,2h                       ; 7384  83C702
        loop L737B                      ; 7387  E2F2
L7389:
        pop cx                          ; 7389  59
        mov cl,ah                       ; 738A  8ACC
        mov word ptr ds:[0A027h],di     ; 738C  893E27A0
        mov byte ptr ds:[0A029h],cl     ; 7390  880E29A0
        pop ax                          ; 7394  58
        ret                             ; 7395  C3
L7396:
        push ax                         ; 7396  50
        mov ax,ds:[0A02Ah]              ; 7397  A12AA0
        cmp al,1h                       ; 739A  3C01
        jne L73A2                       ; 739C  7504
        mov al,2Eh                      ; 739E  B02E
        jmp short L73A4                 ; 73A0  EB02
L73A2:
        mov al,20h                      ; 73A2  B020
L73A4:
        call L548D                      ; 73A4  E8E6E0
        clc                             ; 73A7  F8
        pop ax                          ; 73A8  58
        ret                             ; 73A9  C3

T73AA:
        dw      8h                ; 73AA
        dw      L711D                ; 73AC
        dw      9h                ; 73AE
        dw      L7133                ; 73B0
        dw      0Dh                ; 73B2
        dw      L7146                ; 73B4
        dw      1Bh                ; 73B6
        dw      L7146                ; 73B8
        dw      L4D00                ; 73BA
        dw      L7128                ; 73BC
        dw      L4B00                ; 73BE
        dw      L711D                ; 73C0
        dw      L3B00                ; 73C2
        dw      L7148                ; 73C4
        dw      L3F00                ; 73C6
        dw      L7148                ; 73C8
        dw      4100h                ; 73CA
        dw      L7148                ; 73CC
        dw      L7700                ; 73CE
        dw      L7148                ; 73D0
        dw      0F00h                ; 73D2
        dw      L713A                ; 73D4
        dw      L4800                ; 73D6
        dw      L7148                ; 73D8
        dw      L5000                ; 73DA
        dw      L7148                ; 73DC
        dw      0h                ; 73DE

T73E0:
        dw      5200h                ; 73E0
        dw      L55CA                ; 73E2
        dw      L5300                ; 73E4
        dw      L563F                ; 73E6
        dw      3D00h                ; 73E8
        dw      L7B77                ; 73EA
        dw      L3E00                ; 73EC
        dw      L79B3                ; 73EE
        dw      L4200                ; 73F0
        dw      L7720                ; 73F2
        dw      4300h                ; 73F4
        dw      L766C                ; 73F6
        dw      L6300                ; 73F8
        dw      L7396                ; 73FA
        dw      4700h                ; 73FC
        dw      L56D3                ; 73FE
        dw      4F00h                ; 7400
        dw      L56E9                ; 7402
        dw      L4900                ; 7404
        dw      L78E4                ; 7406
        dw      5100h                ; 7408
        dw      L790C                ; 740A
        dw      0h                ; 740C

        db      5h                ; 740E
        or byte ptr [bx+si],al          ; 740F  0800
        jmp 1074h:2A01h                 ; 7411  EA012A7410

        db      24h,0Bh,0h,2h,84h,7Ch,36h,5h,31h,4Ch,2h,0C9h,75h,44h,0Ch,3Fh                ; 7416
        db      68h,2h,0F9h,80h                ; 7426
        db      'SQRWV'                ; 742A
        db      6h,89h,36h,41h,0A0h,0A1h,2Ah,0A0h,86h,0C4h,0B4h,6Ch,0F6h,0E4h,8Dh,1Eh                ; 742F
        db      0ABh,0A2h,3h,0D8h,80h,27h,0FBh,80h,67h,1h,8Fh,0B9h,4h,0h,0E8h,0AEh                ; 743F
        db      2h,73h,2Fh,46h,0B9h,4h,0h,0E8h,0A5h,2h,73h,0Bh                ; 744F
        or byte ptr [bx],4h             ; 745B  800F04
        mov dl,0h                       ; 745E  B200
        call L757B                      ; 7460  E81801
        jmp near ptr L750A              ; 7463  E9A400
        push di                         ; 7466  57
        mov di,word ptr ds:[0A041h]     ; 7467  8B3E41A0
        mov ax,ds:[9F70h]               ; 746B  A1709F
        call L758D                      ; 746E  E81C01
        pop di                          ; 7471  5F
        mov ax,ds:[9F70h]               ; 7472  A1709F
        push dx                         ; 7475  52
        mov dl,10h                      ; 7476  B210
        call L757B                      ; 7478  E80001
        pop dx                          ; 747B  5A
        mov word ptr [bx+3h],ax         ; 747C  894703
        jmp short L74B8                 ; 747F  EB37
        call L770C                      ; 7481  E88802
        cmp byte ptr [si+1h],53h        ; 7484  807C0153
        je L74AA                        ; 7488  7420
        push si                         ; 748A  56
        push dx                         ; 748B  52
        mov si,0h                       ; 748C  BE0000
        call L1F4E                      ; 748F  E8BCAA
        pop dx                          ; 7492  5A
        pop di                          ; 7493  5F
        jae L749E                       ; 7494  7308
        mov byte ptr ds:[9CA1h],8Ch     ; 7496  C606A19C8C
        jmp short L74FF                 ; 749B  EB62

        db      90h                ; 749D
L749E:
        mov word ptr [bx+3h],ax         ; 749E  894703
        mov di,word ptr ds:[0A041h]     ; 74A1  8B3E41A0
        call L758D                      ; 74A5  E8E500
        jmp short L74B8                 ; 74A8  EB0E
L74AA:
        call L7514                      ; 74AA  E86700
        jae L74B8                       ; 74AD  7309
        sub si,word ptr ds:[0A041h]     ; 74AF  2B3641A0
        mov ax,si                       ; 74B3  8BC6
        stc                             ; 74B5  F9
        jmp short L750D                 ; 74B6  EB55
L74B8:
        mov si,word ptr ds:[0A041h]     ; 74B8  8B3641A0
        add si,5h                       ; 74BC  83C605
        mov di,si                       ; 74BF  8BFE
        mov cx,4h                       ; 74C1  B90400
        xor ax,ax                       ; 74C4  33C0
        call L76FE                      ; 74C6  E83502
        jae L74D2                       ; 74C9  7307
        mov byte ptr ds:[9CA1h],8Dh     ; 74CB  C606A19C8D
        jmp short L7501                 ; 74D0  EB2F
L74D2:
        call L770C                      ; 74D2  E83702
        push si                         ; 74D5  56
        push dx                         ; 74D6  52
        mov si,0h                       ; 74D7  BE0000
        call L1F4E                      ; 74DA  E871AA
        pop dx                          ; 74DD  5A
        pop di                          ; 74DE  5F
        jae L74E8                       ; 74DF  7307
        mov byte ptr ds:[9CA1h],0A3h    ; 74E1  C606A19CA3
        jmp short L74FF                 ; 74E6  EB17
L74E8:
        mov word ptr [bx+5h],ax         ; 74E8  894705
        mov di,word ptr ds:[0A041h]     ; 74EB  8B3E41A0
        add di,5h                       ; 74EF  83C705
        call L758D                      ; 74F2  E89800
        call L75A1                      ; 74F5  E8A900
        jae L750A                       ; 74F8  7310
        mov ax,5h                       ; 74FA  B80500
        jmp short L750D                 ; 74FD  EB0E
L74FF:
        mov ax,si                       ; 74FF  8BC6
L7501:
        sub di,word ptr ds:[0A041h]     ; 7501  2B3E41A0
        add ax,di                       ; 7505  03C7
        stc                             ; 7507  F9
        jmp short L750D                 ; 7508  EB03
L750A:
        xor ax,ax                       ; 750A  33C0
        clc                             ; 750C  F8
L750D:
        pop es                          ; 750D  07
        pop si                          ; 750E  5E
        pop di                          ; 750F  5F
        pop dx                          ; 7510  5A
        pop cx                          ; 7511  59
        pop bx                          ; 7512  5B
        ret                             ; 7513  C3
L7514:
        push dx                         ; 7514  52
        mov di,si                       ; 7515  8BFE
        mov al,byte ptr [si]            ; 7517  8A04
        cmp al,43h                      ; 7519  3C43
        jne L7524                       ; 751B  7507
        mov dl,10h                      ; 751D  B210
        mov ax,ds:[9F70h]               ; 751F  A1709F
        jmp short L7559                 ; 7522  EB35
L7524:
        cmp al,44h                      ; 7524  3C44
        jne L752F                       ; 7526  7507
        mov dl,20h                      ; 7528  B220
        mov ax,ds:[9F76h]               ; 752A  A1769F
        jmp short L7559                 ; 752D  EB2A
L752F:
        cmp al,45h                      ; 752F  3C45
        jne L753A                       ; 7531  7507
        mov dl,30h                      ; 7533  B230
        mov ax,ds:[9F7Ch]               ; 7535  A17C9F
        jmp short L7559                 ; 7538  EB1F
L753A:
        cmp al,53h                      ; 753A  3C53
        jne L7545                       ; 753C  7507
        mov dl,40h                      ; 753E  B240
        mov ax,ds:[9F82h]               ; 7540  A1829F
        jmp short L7559                 ; 7543  EB14
L7545:
        cmp al,48h                      ; 7545  3C48
        jne L7550                       ; 7547  7507
        mov dl,60h                      ; 7549  B260
        mov ax,ds:[9F6Ah]               ; 754B  A16A9F
        jmp short L7559                 ; 754E  EB09
L7550:
        cmp al,46h                      ; 7550  3C46
        jne L7573                       ; 7552  751F
        mov dl,50h                      ; 7554  B250
        mov ax,ds:[9F68h]               ; 7556  A1689F
L7559:
        call L757B                      ; 7559  E81F00
        mov word ptr [bx+3h],ax         ; 755C  894703
        push ax                         ; 755F  50
        push di                         ; 7560  57
        mov di,word ptr ds:[0A041h]     ; 7561  8B3E41A0
        call L758D                      ; 7565  E82500
        pop di                          ; 7568  5F
        pop ax                          ; 7569  58
        add si,2h                       ; 756A  83C602
        sub cx,2h                       ; 756D  83E902
        clc                             ; 7570  F8
        jmp short L7579                 ; 7571  EB06
L7573:
        mov byte ptr ds:[9CA1h],0A6h    ; 7573  C606A19CA6
        stc                             ; 7578  F9
L7579:
        pop dx                          ; 7579  5A
        ret                             ; 757A  C3
L757B:
        or byte ptr [bx+1h],dl          ; 757B  085701
        push bx                         ; 757E  53
        mov bx,word ptr ds:[0A02Ah]     ; 757F  8B1E2AA0
        db      86h,0DFh                                ; 7583  xchg   bh,bl
        xor bh,bh                       ; 7585  32FF
        mov byte ptr [bx-5FB5h],dl      ; 7587  88974BA0
        pop bx                          ; 758B  5B
        ret                             ; 758C  C3
L758D:
        push ax                         ; 758D  50
        db      86h,0C4h                                ; 758E  xchg   ah,al
        call L11BB                      ; 7590  E8289C
        db      86h,0C4h                                ; 7593  xchg   ah,al
        mov word ptr [di],ax            ; 7595  8905
        pop ax                          ; 7597  58
        call L11BB                      ; 7598  E8209C
        db      86h,0C4h                                ; 759B  xchg   ah,al
        mov word ptr [di+2h],ax         ; 759D  894502
        ret                             ; 75A0  C3
L75A1:
        push ax                         ; 75A1  50
        push di                         ; 75A2  57
        push es                         ; 75A3  06
        mov es,word ptr [bx+3h]         ; 75A4  8E4703
        mov di,word ptr [bx+5h]         ; 75A7  8B7F05
        mov al,byte ptr es:[di]         ; 75AA  268A05
        cli                             ; 75AD  FA
        mov byte ptr es:[di],0AAh       ; 75AE  26C605AA
        cmp byte ptr es:[di],0AAh       ; 75B2  26803DAA
        mov byte ptr es:[di],al         ; 75B6  268805
        sti                             ; 75B9  FB
        je L75C4                        ; 75BA  7408
        mov byte ptr ds:[9CA1h],8Eh     ; 75BC  C606A19C8E
        stc                             ; 75C1  F9
        jmp short L75C5                 ; 75C2  EB01
L75C4:
        clc                             ; 75C4  F8
L75C5:
        pop es                          ; 75C5  07
        pop di                          ; 75C6  5F
        pop ax                          ; 75C7  58
        ret                             ; 75C8  C3
        push bx                         ; 75C9  53
        push cx                         ; 75CA  51
        push dx                         ; 75CB  52
        push di                         ; 75CC  57
        push si                         ; 75CD  56
        push es                         ; 75CE  06
        mov word ptr ds:[0A041h],si     ; 75CF  893641A0
        mov ax,ds:[0A02Ah]              ; 75D3  A12AA0
        db      86h,0C4h                                ; 75D6  xchg   ah,al
        mov ah,6Ch                      ; 75D8  B46C
        mul ah                          ; 75DA  F6E4
        lea di,ds:[0A2ABh]              ; 75DC  8D3EABA2
        add di,ax                       ; 75E0  03F8
        mov ax,0h                       ; 75E2  B80000
        mov cx,5h                       ; 75E5  B90500
        call L76FE                      ; 75E8  E81301
        jae L75F6                       ; 75EB  7309
        mov byte ptr [si-1h],30h        ; 75ED  C644FF30
        mov word ptr [di+8h],ax         ; 75F1  894508
        jmp short L764D                 ; 75F4  EB57
L75F6:
        call L765C                      ; 75F6  E86300
        jcxz L7618                      ; 75F9  E31D
L75FB:
        mov bx,0Ah                      ; 75FB  BB0A00
        mul bx                          ; 75FE  F7E3
        jb L7624                        ; 7600  7222
        mov bl,byte ptr [si]            ; 7602  8A1C
        cmp bl,30h                      ; 7604  80FB30
        jb L763F                        ; 7607  7236
        cmp bl,39h                      ; 7609  80FB39
        ja L763F                        ; 760C  7731
        and bl,0Fh                      ; 760E  80E30F
        add ax,bx                       ; 7611  03C3
        jb L7624                        ; 7613  720F
        inc si                          ; 7615  46
        loop L75FB                      ; 7616  E2E3
L7618:
        mov word ptr [di+8h],ax         ; 7618  894508
        mov si,word ptr ds:[0A041h]     ; 761B  8B3641A0
        call L11DB                      ; 761F  E8B99B
        jmp short L764D                 ; 7622  EB29
L7624:
        mov cx,5h                       ; 7624  B90500
        mov si,word ptr ds:[0A041h]     ; 7627  8B3641A0
        lea di,ds:[7657h]               ; 762B  8D3E5776
        push ds                         ; 762F  1E
        pop es                          ; 7630  07
        cld                             ; 7631  FC
L7632:
        cmpsb                           ; 7632  A6
        ja L7637                        ; 7633  7702
        loop L7632                      ; 7635  E2FB
L7637:
        dec si                          ; 7637  4E
        mov byte ptr ds:[9CA1h],92h     ; 7638  C606A19C92
        jmp short L7644                 ; 763D  EB05
L763F:
        mov byte ptr ds:[9CA1h],91h     ; 763F  C606A19C91
L7644:
        mov ax,si                       ; 7644  8BC6
        sub ax,word ptr ds:[0A041h]     ; 7646  2B0641A0
        stc                             ; 764A  F9
        jmp short L7650                 ; 764B  EB03
L764D:
        xor ax,ax                       ; 764D  33C0
        clc                             ; 764F  F8
L7650:
        pop es                          ; 7650  07
        pop si                          ; 7651  5E
        pop di                          ; 7652  5F
        pop dx                          ; 7653  5A
        pop cx                          ; 7654  59
        pop bx                          ; 7655  5B
        ret                             ; 7656  C3

        db      '65535'                ; 7657
L765C:
        push si                         ; 765C  56
        jcxz L766A                      ; 765D  E30B
        add si,cx                       ; 765F  03F1
L7661:
        cmp byte ptr [si-1h],20h        ; 7661  807CFF20
        jne L766A                       ; 7665  7503
        dec si                          ; 7667  4E
        loop L7661                      ; 7668  E2F7
L766A:
        pop si                          ; 766A  5E
        ret                             ; 766B  C3
L766C:
        push si                         ; 766C  56
        call L7688                      ; 766D  E81800
        call L702F                      ; 7670  E8BCF9
        call L7279                      ; 7673  E803FC
        mov byte ptr ds:[8C5Dh],3h      ; 7676  C6065D8C03
        mov al,ds:[0A026h]              ; 767B  A026A0
        mov ds:[8C5Ch],al               ; 767E  A25C8C
        call L5CB2                      ; 7681  E82EE6
        xor ax,ax                       ; 7684  33C0
        pop si                          ; 7686  5E
        ret                             ; 7687  C3
L7688:
        push ax                         ; 7688  50
        push cx                         ; 7689  51
        push di                         ; 768A  57
        push es                         ; 768B  06
        mov ax,ds                       ; 768C  8CD8
        mov es,ax                       ; 768E  8EC0
        lea di,ds:[0A053h]              ; 7690  8D3E53A0
        mov cx,8h                       ; 7694  B90800
        cld                             ; 7697  FC
L7698:
        push cx                         ; 7698  51
        mov word ptr es:[di],2020h      ; 7699  26C7052020
        mov word ptr es:[di+2h],5343h   ; 769E  26C745024353
        mov word ptr es:[di+5h],2030h   ; 76A4  26C745053020
        mov word ptr es:[di+7h],2020h   ; 76AA  26C745072020
        mov cx,24h                      ; 76B0  B92400
        mov al,2Eh                      ; 76B3  B02E
        add di,0Bh                      ; 76B5  83C70B
        rep stosb                       ; 76B8  F3AA
        add di,2h                       ; 76BA  83C702
        mov ax,2020h                    ; 76BD  B82020
        stosb                           ; 76C0  AA
        stosw                           ; 76C1  AB
        mov ax,3020h                    ; 76C2  B82030
        stosw                           ; 76C5  AB
        add di,2h                       ; 76C6  83C702
        mov ax,2020h                    ; 76C9  B82020
        stosb                           ; 76CC  AA
        stosw                           ; 76CD  AB
        mov ax,3020h                    ; 76CE  B82030
        stosw                           ; 76D1  AB
        mov cx,0Eh                      ; 76D2  B90E00
        mov al,20h                      ; 76D5  B020
        rep stosb                       ; 76D7  F3AA
        pop cx                          ; 76D9  59
        loop L7698                      ; 76DA  E2BC
        lea di,ds:[0A2ABh]              ; 76DC  8D3EABA2
        xor ax,ax                       ; 76E0  33C0
        mov cx,360h                     ; 76E2  B96003
        rep stosb                       ; 76E5  F3AA
        lea di,ds:[0A049h]              ; 76E7  8D3E49A0
        add di,2h                       ; 76EB  83C702
        mov cx,8h                       ; 76EE  B90800
        rep stosb                       ; 76F1  F3AA
        mov word ptr ds:[0A02Ah],0h     ; 76F3  C7062AA00000
        pop es                          ; 76F9  07
        pop di                          ; 76FA  5F
        pop cx                          ; 76FB  59
        pop ax                          ; 76FC  58
        ret                             ; 76FD  C3
L76FE:
        jcxz L7708                      ; 76FE  E308
L7700:
        cmp byte ptr [si],20h           ; 7700  803C20
        jne L770A                       ; 7703  7505
        inc si                          ; 7705  46
        loop L7700                      ; 7706  E2F8
L7708:
        stc                             ; 7708  F9
        ret                             ; 7709  C3
L770A:
        clc                             ; 770A  F8
        ret                             ; 770B  C3
L770C:
        push cx                         ; 770C  51
        push di                         ; 770D  57
        push si                         ; 770E  56
        push es                         ; 770F  06
        push cs                         ; 7710  0E
        pop es                          ; 7711  07
        lea di,ds:[9C4Ch]               ; 7712  8D3E4C9C
        rep movsb                       ; 7716  F3A4
        mov byte ptr [di],20h           ; 7718  C60520
        pop es                          ; 771B  07
        pop si                          ; 771C  5E
        pop di                          ; 771D  5F
        pop cx                          ; 771E  59
        ret                             ; 771F  C3
L7720:
        push bx                         ; 7720  53
        push cx                         ; 7721  51
        push dx                         ; 7722  52
        push di                         ; 7723  57
        push si                         ; 7724  56
        push es                         ; 7725  06
        mov al,ds:[8C5Ch]               ; 7726  A05C8C
        mov ah,byte ptr ds:[8C5Dh]      ; 7729  8A265D8C
        push ax                         ; 772D  50
        mov di,0F00h                    ; 772E  BF000F
        mov ah,70h                      ; 7731  B470
        mov dx,50h                      ; 7733  BA5000
        mov cx,1h                       ; 7736  B90100
        lea si,ds:[0ABE8h]              ; 7739  8D36E8AB
        call L7A21                      ; 773D  E8E102
        mov di,781h                     ; 7740  BF8107
        mov byte ptr ds:[8C5Dh],0Ch     ; 7743  C6065D8C0C
        mov al,0Ah                      ; 7748  B00A
        xor ah,ah                       ; 774A  32E4
L774C:
        cmp al,byte ptr es:[di]         ; 774C  263A05
        je L7758                        ; 774F  7407
        inc ah                          ; 7751  FEC4
        add di,2h                       ; 7753  83C702
        jmp short L774C                 ; 7756  EBF4
L7758:
        dec di                          ; 7758  4F
        mov word ptr ds:[9F91h],di      ; 7759  893E919F
        mov byte ptr ds:[9F90h],ah      ; 775D  8826909F
        mov byte ptr ds:[8C5Ch],ah      ; 7761  88265C8C
        call L5CB2                      ; 7765  E84AE5
L7768:
        call L0EF7                      ; 7768  E88C97
        cmp al,20h                      ; 776B  3C20
        jb L777C                        ; 776D  720D
        call L0FAA                      ; 776F  E83898
        call L552D                      ; 7772  E8B8DD
        jae L7768                       ; 7775  73F1
        call L7997                      ; 7777  E81D02
        jmp short L7768                 ; 777A  EBEC
L777C:
        lea dx,ds:[7AABh]               ; 777C  8D16AB7A
        call L0FB5                      ; 7780  E83298
        jb L7792                        ; 7783  720D
        call dx                         ; 7785  FFD2
        jae L7768                       ; 7787  73DF
        cmp al,0Dh                      ; 7789  3C0D
        je L7797                        ; 778B  740A
        call L7997                      ; 778D  E80702
        jmp short L7768                 ; 7790  EBD6
L7792:
        call L126F                      ; 7792  E8DA9A
        jmp short L7768                 ; 7795  EBD1
L7797:
        call L55F4                      ; 7797  E85ADE
        lea si,ds:[0AC45h]              ; 779A  8D3645AC
        call L1043                      ; 779E  E8A298
        pop ax                          ; 77A1  58
        mov byte ptr ds:[8C5Dh],ah      ; 77A2  88265D8C
        mov ds:[8C5Ch],al               ; 77A6  A25C8C
        call L5CB2                      ; 77A9  E806E5
        pop es                          ; 77AC  07
        pop si                          ; 77AD  5E
        pop di                          ; 77AE  5F
        pop dx                          ; 77AF  5A
        pop cx                          ; 77B0  59
        pop bx                          ; 77B1  5B
        ret                             ; 77B2  C3
L77B3:
        call L7A43                      ; 77B3  E88D02
        mov al,0Dh                      ; 77B6  B00D
        stc                             ; 77B8  F9
        ret                             ; 77B9  C3
L77BA:
        push es                         ; 77BA  06
        push di                         ; 77BB  57
        mov cx,14h                      ; 77BC  B91400
        lea di,ds:[9C4Ch]               ; 77BF  8D3E4C9C
        mov si,word ptr ds:[9F91h]      ; 77C3  8B36919F
        cld                             ; 77C7  FC
        call L12C5                      ; 77C8  E8FA9A
        push es                         ; 77CB  06
        pop ds                          ; 77CC  1F
        push cs                         ; 77CD  0E
        pop es                          ; 77CE  07
        push cx                         ; 77CF  51
L77D0:
        lodsw                           ; 77D0  AD
        stosb                           ; 77D1  AA
        loop L77D0                      ; 77D2  E2FC
        sti                             ; 77D4  FB
        push cs                         ; 77D5  0E
        pop ds                          ; 77D6  1F
        pop cx                          ; 77D7  59
        mov si,0h                       ; 77D8  BE0000
        call L102A                      ; 77DB  E84C98
        jb L7827                        ; 77DE  7247
        call L1C95                      ; 77E0  E8B2A4
        jb L780B                        ; 77E3  7226
        call L102A                      ; 77E5  E84298
        jb L77F1                        ; 77E8  7207
        mov byte ptr ds:[9CA1h],86h     ; 77EA  C606A19C86
        jmp short L780B                 ; 77EF  EB1A
L77F1:
        cmp di,0h                       ; 77F1  83FF00
        je L77FA                        ; 77F4  7404
        mov word ptr ds:[9F93h],dx      ; 77F6  8916939F
L77FA:
        mov ds:[9F95h],ax               ; 77FA  A3959F
        mov es,word ptr ds:[8C65h]      ; 77FD  8E06658C
        call L7970                      ; 7801  E86C01
        pop di                          ; 7804  5F
        call L7A43                      ; 7805  E83B02
        push di                         ; 7808  57
        jmp short L782A                 ; 7809  EB1F
L780B:
        mov bl,byte ptr ds:[9F90h]      ; 780B  8A1E909F
        xor bh,bh                       ; 780F  32FF
        add bx,si                       ; 7811  03DE
        mov byte ptr ds:[8C5Ch],bl      ; 7813  881E5C8C
        shl si,1                        ; 7817  D1E6
        add si,word ptr ds:[9F91h]      ; 7819  0336919F
        pop bx                          ; 781D  5B
        push si                         ; 781E  56
        call L5CB2                      ; 781F  E890E4
        mov al,ds:[9CA1h]               ; 7822  A0A19C
        jmp short L7829                 ; 7825  EB02
L7827:
        mov al,0Dh                      ; 7827  B00D
L7829:
        stc                             ; 7829  F9
L782A:
        pop di                          ; 782A  5F
        pop es                          ; 782B  07
        ret                             ; 782C  C3
L782D:
        push ax                         ; 782D  50
        push cx                         ; 782E  51
        push di                         ; 782F  57
        push si                         ; 7830  56
        push es                         ; 7831  06
        call L1305                      ; 7832  E8D09A
        cld                             ; 7835  FC
        mov es,word ptr ds:[8C65h]      ; 7836  8E06658C
        mov di,8CAh                     ; 783A  BFCA08
        mov ax,ds:[9F93h]               ; 783D  A1939F
        call L719D                      ; 7840  E85AF9
        mov al,3Ah                      ; 7843  B03A
        stosb                           ; 7845  AA
        inc di                          ; 7846  47
        mov cx,9h                       ; 7847  B90900
        lea si,ds:[0CC4Ah]              ; 784A  8D364ACC
        add si,460h                     ; 784E  81C66004
L7852:
        push si                         ; 7852  56
        push di                         ; 7853  57
        push cx                         ; 7854  51
        mov cx,2Ch                      ; 7855  B92C00
L7858:
        movsb                           ; 7858  A4
        inc di                          ; 7859  47
        inc si                          ; 785A  46
        loop L7858                      ; 785B  E2FB
        pop cx                          ; 785D  59
        pop di                          ; 785E  5F
        pop si                          ; 785F  5E
        add di,0A0h                     ; 7860  81C7A000
        add si,0A0h                     ; 7864  81C6A000
        loop L7852                      ; 7868  E2E8
        call L1322                      ; 786A  E8B59A
        pop es                          ; 786D  07
        pop si                          ; 786E  5E
        pop di                          ; 786F  5F
        pop cx                          ; 7870  59
        pop ax                          ; 7871  58
        ret                             ; 7872  C3
L7873:
        push ax                         ; 7873  50
        push bx                         ; 7874  53
        push cx                         ; 7875  51
        push di                         ; 7876  57
        push si                         ; 7877  56
        push es                         ; 7878  06
        mov ax,ds                       ; 7879  8CD8
        mov es,ax                       ; 787B  8EC0
        mov cx,2Ch                      ; 787D  B92C00
        lea di,ds:[9F9Bh]               ; 7880  8D3E9B9F
        lea si,ds:[0CC4Ah]              ; 7884  8D364ACC
        add si,460h                     ; 7888  81C66004
        cld                             ; 788C  FC
L788D:
        movsb                           ; 788D  A4
        inc si                          ; 788E  46
        loop L788D                      ; 788F  E2FC
        mov ax,ds:[9F70h]               ; 7891  A1709F
        mov ds:[9F97h],ax               ; 7894  A3979F
        mov ds:[9F93h],ax               ; 7897  A3939F
        mov si,500h                     ; 789A  BE0005
        call L1252                      ; 789D  E8B299
        mov word ptr ds:[9F99h],bx      ; 78A0  891E999F
        mov word ptr ds:[9F95h],bx      ; 78A4  891E959F
        call L0C4D                      ; 78A8  E8A293
        pop es                          ; 78AB  07
        pop si                          ; 78AC  5E
        pop di                          ; 78AD  5F
        pop cx                          ; 78AE  59
        pop bx                          ; 78AF  5B
        pop ax                          ; 78B0  58
        ret                             ; 78B1  C3
L78B2:
        push ax                         ; 78B2  50
        push cx                         ; 78B3  51
        push di                         ; 78B4  57
        push si                         ; 78B5  56
        push es                         ; 78B6  06
        mov ax,ds                       ; 78B7  8CD8
        mov es,ax                       ; 78B9  8EC0
        mov cx,2Ch                      ; 78BB  B92C00
        lea si,ds:[9F9Bh]               ; 78BE  8D369B9F
        lea di,ds:[0CC4Ah]              ; 78C2  8D3E4ACC
        add di,460h                     ; 78C6  81C76004
        cld                             ; 78CA  FC
L78CB:
        movsb                           ; 78CB  A4
        inc di                          ; 78CC  47
        loop L78CB                      ; 78CD  E2FC
        mov ax,ds:[9F97h]               ; 78CF  A1979F
        mov ds:[9F70h],ax               ; 78D2  A3709F
        mov ax,ds:[9F99h]               ; 78D5  A1999F
        mov ds:[9ED5h],ax               ; 78D8  A3D59E
        call L44BF                      ; 78DB  E8E1CB
        pop es                          ; 78DE  07
        pop si                          ; 78DF  5E
        pop di                          ; 78E0  5F
        pop cx                          ; 78E1  59
        pop ax                          ; 78E2  58
        ret                             ; 78E3  C3
L78E4:
        push bx                         ; 78E4  53
        push cx                         ; 78E5  51
        push di                         ; 78E6  57
        push si                         ; 78E7  56
        push es                         ; 78E8  06
        push word ptr ds:[9F70h]        ; 78E9  FF36709F
        mov ax,ds:[9F93h]               ; 78ED  A1939F
        mov ds:[9F70h],ax               ; 78F0  A3709F
        call L0CC0                      ; 78F3  E8CA93
        jb L78FD                        ; 78F6  7205
        call L782D                      ; 78F8  E832FF
        jmp short L7900                 ; 78FB  EB03
L78FD:
        call L7997                      ; 78FD  E89700
L7900:
        xor ax,ax                       ; 7900  33C0
        pop word ptr ds:[9F70h]         ; 7902  8F06709F
        pop es                          ; 7906  07
        pop si                          ; 7907  5E
        pop di                          ; 7908  5F
        pop cx                          ; 7909  59
        pop bx                          ; 790A  5B
        ret                             ; 790B  C3
L790C:
        push bx                         ; 790C  53
        push di                         ; 790D  57
        push si                         ; 790E  56
        push es                         ; 790F  06
        push word ptr ds:[9F70h]        ; 7910  FF36709F
        mov ax,ds:[9F93h]               ; 7914  A1939F
        mov ds:[9F70h],ax               ; 7917  A3709F
        call L0C74                      ; 791A  E85793
        call L782D                      ; 791D  E80DFF
        clc                             ; 7920  F8
        pop word ptr ds:[9F70h]         ; 7921  8F06709F
        pop es                          ; 7925  07
        pop si                          ; 7926  5E
        pop di                          ; 7927  5F
        pop bx                          ; 7928  5B
        ret                             ; 7929  C3
L792A:
        push bx                         ; 792A  53
        push cx                         ; 792B  51
        push di                         ; 792C  57
        push si                         ; 792D  56
        push es                         ; 792E  06
        push word ptr ds:[9F70h]        ; 792F  FF36709F
        mov ax,ds:[9F93h]               ; 7933  A1939F
        mov ds:[9F70h],ax               ; 7936  A3709F
        call L0D0B                      ; 7939  E8CF93
        jb L7943                        ; 793C  7205
        call L782D                      ; 793E  E8ECFE
        jmp short L7946                 ; 7941  EB03
L7943:
        call L7997                      ; 7943  E85100
L7946:
        xor ax,ax                       ; 7946  33C0
        pop word ptr ds:[9F70h]         ; 7948  8F06709F
        pop es                          ; 794C  07
        pop si                          ; 794D  5E
        pop di                          ; 794E  5F
        pop cx                          ; 794F  59
        pop bx                          ; 7950  5B
        ret                             ; 7951  C3
L7952:
        push bx                         ; 7952  53
        push di                         ; 7953  57
        push si                         ; 7954  56
        push es                         ; 7955  06
        push word ptr ds:[9F70h]        ; 7956  FF36709F
        mov ax,ds:[9F93h]               ; 795A  A1939F
        mov ds:[9F70h],ax               ; 795D  A3709F
        call L0C4D                      ; 7960  E8EA92
        call L782D                      ; 7963  E8C7FE
        clc                             ; 7966  F8
        pop word ptr ds:[9F70h]         ; 7967  8F06709F
        pop es                          ; 796B  07
        pop si                          ; 796C  5E
        pop di                          ; 796D  5F
        pop bx                          ; 796E  5B
        ret                             ; 796F  C3
L7970:
        push bx                         ; 7970  53
        push di                         ; 7971  57
        push si                         ; 7972  56
        push es                         ; 7973  06
        push word ptr ds:[9F70h]        ; 7974  FF36709F
        mov ax,ds:[9F93h]               ; 7978  A1939F
        mov ds:[9F70h],ax               ; 797B  A3709F
        mov ax,ds:[9F95h]               ; 797E  A1959F
        mov ds:[9ED5h],ax               ; 7981  A3D59E
        call L44BF                      ; 7984  E838CB
        call L0C4D                      ; 7987  E8C392
        call L782D                      ; 798A  E8A0FE
        clc                             ; 798D  F8
        pop word ptr ds:[9F70h]         ; 798E  8F06709F
        pop es                          ; 7992  07
        pop si                          ; 7993  5E
        pop di                          ; 7994  5F
        pop bx                          ; 7995  5B
        ret                             ; 7996  C3
L7997:
        push cx                         ; 7997  51
        push di                         ; 7998  57
        mov ds:[9CA1h],al               ; 7999  A2A19C
        call L106B                      ; 799C  E8CC96
        mov di,word ptr ds:[9CA2h]      ; 799F  8B3EA29C
        mov es,word ptr ds:[8C65h]      ; 79A3  8E06658C
        mov cx,28h                      ; 79A7  B92800
        mov ah,7h                       ; 79AA  B407
        mov al,0CDh                     ; 79AC  B0CD
        rep stosw                       ; 79AE  F3AB
        pop di                          ; 79B0  5F
        pop cx                          ; 79B1  59
        ret                             ; 79B2  C3
L79B3:
        push bx                         ; 79B3  53
        push cx                         ; 79B4  51
        push dx                         ; 79B5  52
        push di                         ; 79B6  57
        push si                         ; 79B7  56
        push es                         ; 79B8  06
        call L1305                      ; 79B9  E84999
        mov es,word ptr ds:[8C65h]      ; 79BC  8E06658C
        cld                             ; 79C0  FC
        mov di,6E0h                     ; 79C1  BFE006
        mov ah,0Eh                      ; 79C4  B40E
        mov cx,50h                      ; 79C6  B95000
        mov al,20h                      ; 79C9  B020
        rep stosw                       ; 79CB  F3AB
        lea si,ds:[0AC17h]              ; 79CD  8D3617AC
        mov cx,0Ch                      ; 79D1  B90C00
        mov dx,0Ah                      ; 79D4  BA0A00
        call L7A21                      ; 79D7  E84700
        mov di,794h                     ; 79DA  BF9407
        mov ah,6h                       ; 79DD  B406
        lea si,ds:[0A8A4h]              ; 79DF  8D36A4A8
        mov cx,0Ch                      ; 79E3  B90C00
        mov dx,46h                      ; 79E6  BA4600
        call L7A21                      ; 79E9  E83500
        mov di,0F00h                    ; 79EC  BF000F
        mov ah,70h                      ; 79EF  B470
        lea si,ds:[0ABBDh]              ; 79F1  8D36BDAB
        mov cx,1h                       ; 79F5  B90100
        mov dx,50h                      ; 79F8  BA5000
        call L7A21                      ; 79FB  E82300
        call L1322                      ; 79FE  E82199
        call L5CCB                      ; 7A01  E8C7E2
        call L0EF7                      ; 7A04  E8F094
        call L1305                      ; 7A07  E8FB98
        call L6FC9                      ; 7A0A  E8BCF5
        call L782D                      ; 7A0D  E81DFE
        lea si,ds:[0AC45h]              ; 7A10  8D3645AC
        call L1043                      ; 7A14  E82C96
        call L5CDE                      ; 7A17  E8C4E2
        pop es                          ; 7A1A  07
        pop si                          ; 7A1B  5E
        pop di                          ; 7A1C  5F
        pop dx                          ; 7A1D  5A
        pop cx                          ; 7A1E  59
        pop bx                          ; 7A1F  5B
        ret                             ; 7A20  C3
L7A21:
        push cx                         ; 7A21  51
        push di                         ; 7A22  57
        mov bx,di                       ; 7A23  8BDF
        call L110A                      ; 7A25  E8E296
        mov cx,di                       ; 7A28  8BCF
        sub cx,bx                       ; 7A2A  2BCB
        shr cx,1                        ; 7A2C  D1E9
        mov bx,dx                       ; 7A2E  8BDA
        sub bx,cx                       ; 7A30  2BD9
        mov cx,bx                       ; 7A32  8BCB
        jcxz L7A3A                      ; 7A34  E304
        mov al,20h                      ; 7A36  B020
        rep stosw                       ; 7A38  F3AB
L7A3A:
        pop di                          ; 7A3A  5F
        pop cx                          ; 7A3B  59
        add di,0A0h                     ; 7A3C  81C7A000
        loop L7A21                      ; 7A40  E2DF
        ret                             ; 7A42  C3
L7A43:
        call L7A8E                      ; 7A43  E84800
        push di                         ; 7A46  57
        cld                             ; 7A47  FC
        mov al,20h                      ; 7A48  B020
L7A4A:
        test byte ptr es:[di+1h],8h     ; 7A4A  26F6450108
        je L7A55                        ; 7A4F  7404
        stosb                           ; 7A51  AA
        inc di                          ; 7A52  47
        jmp short L7A4A                 ; 7A53  EBF5
L7A55:
        pop di                          ; 7A55  5F
        xor ax,ax                       ; 7A56  33C0
        ret                             ; 7A58  C3
L7A59:
        push bx                         ; 7A59  53
        push si                         ; 7A5A  56
        cld                             ; 7A5B  FC
        call L12C5                      ; 7A5C  E86698
        call L7A9A                      ; 7A5F  E83800
        mov ax,0A20h                    ; 7A62  B8200A
        mov bl,byte ptr ds:[8C5Ch]      ; 7A65  8A1E5C8C
        mov bh,bl                       ; 7A69  8AFB
        mov si,di                       ; 7A6B  8BF7
L7A6D:
        test byte ptr es:[di+3h],8h     ; 7A6D  26F6450308
        je L7A7F                        ; 7A72  740B
        inc bl                          ; 7A74  FEC3
        scasw                           ; 7A76  AF
        je L7A6D                        ; 7A77  74F4
        mov si,di                       ; 7A79  8BF7
        mov bh,bl                       ; 7A7B  8AFB
        jmp short L7A6D                 ; 7A7D  EBEE
L7A7F:
        sti                             ; 7A7F  FB
        mov byte ptr ds:[8C5Ch],bh      ; 7A80  883E5C8C
        mov di,si                       ; 7A84  8BFE
        call L5CB2                      ; 7A86  E829E2
        xor ax,ax                       ; 7A89  33C0
        pop si                          ; 7A8B  5E
        pop bx                          ; 7A8C  5B
        ret                             ; 7A8D  C3
L7A8E:
        call L12C5                      ; 7A8E  E83498
        call L7A9A                      ; 7A91  E80600
        call L5CB2                      ; 7A94  E81BE2
        xor ax,ax                       ; 7A97  33C0
        ret                             ; 7A99  C3
L7A9A:
        test byte ptr es:[di-1h],8h     ; 7A9A  26F645FF08
        je L7AAA                        ; 7A9F  7409
        sub di,2h                       ; 7AA1  83EF02
        dec byte ptr ds:[8C5Ch]         ; 7AA4  FE0E5C8C
        jne L7A9A                       ; 7AA8  75F0
L7AAA:
        ret                             ; 7AAA  C3

T7AAB:
        dw      0Dh                ; 7AAB
        dw      L77BA                ; 7AAD
        dw      8h                ; 7AAF
        dw      L54A9                ; 7AB1
        dw      1Bh                ; 7AB3
        dw      L7A43                ; 7AB5
        dw      L4D00                ; 7AB7
        dw      L5506                ; 7AB9
        dw      L4B00                ; 7ABB
        dw      L54DF                ; 7ABD
        dw      4700h                ; 7ABF
        dw      L7A8E                ; 7AC1
        dw      4F00h                ; 7AC3
        dw      L7A59                ; 7AC5
        dw      5200h                ; 7AC7
        dw      L55CA                ; 7AC9
        dw      L5300                ; 7ACB
        dw      L563F                ; 7ACD
        dw      L4800                ; 7ACF
        dw      L792A                ; 7AD1
        dw      L5000                ; 7AD3
        dw      L7952                ; 7AD5
        dw      L4900                ; 7AD7
        dw      L78E4                ; 7AD9
        dw      5100h                ; 7ADB
        dw      L790C                ; 7ADD
        dw      L6300                ; 7ADF
        dw      L2AA3                ; 7AE1
        dw      L4200                ; 7AE3
        dw      L77B3                ; 7AE5
        dw      0h                ; 7AE7
L7AE9:
        push di                         ; 7AE9  57
        push si                         ; 7AEA  56
        push es                         ; 7AEB  06
        inc si                          ; 7AEC  46
        dec cx                          ; 7AED  49
        cmp byte ptr [si-63B4h],4Ch     ; 7AEE  80BC4C9C4C
        jne L7B17                       ; 7AF3  7522
        mov al,1h                       ; 7AF5  B001
        call L6536                      ; 7AF7  E83CEA
        jb L7B50                        ; 7AFA  7254
        call L102A                      ; 7AFC  E82B95
        jb L7B05                        ; 7AFF  7204
        mov al,86h                      ; 7B01  B086
        jmp short L7B42                 ; 7B03  EB3D
L7B05:
        call L20C1                      ; 7B05  E8B9A5
        mov byte ptr ds:[9CA1h],0E6h    ; 7B08  C606A19CE6
        call L10C6                      ; 7B0D  E8B695
        call L7BA1                      ; 7B10  E88E00
        jae L7B4C                       ; 7B13  7337
        jb L7B45                        ; 7B15  722E
L7B17:
        cmp byte ptr [si-63B4h],57h     ; 7B17  80BC4C9C57
        jne L7B40                       ; 7B1C  7522
        mov al,1h                       ; 7B1E  B001
        call L6536                      ; 7B20  E813EA
        jb L7B50                        ; 7B23  722B
        call L102A                      ; 7B25  E80295
        jb L7B2E                        ; 7B28  7204
        mov al,86h                      ; 7B2A  B086
        jmp short L7B42                 ; 7B2C  EB14
L7B2E:
        call L20C1                      ; 7B2E  E890A5
        mov byte ptr ds:[9CA1h],0E5h    ; 7B31  C606A19CE5
        call L10C6                      ; 7B36  E88D95
        call L7B9A                      ; 7B39  E85E00
        jae L7B4C                       ; 7B3C  730E
        jb L7B45                        ; 7B3E  7205
L7B40:
        mov al,0FEh                     ; 7B40  B0FE
L7B42:
        mov ds:[9CA1h],al               ; 7B42  A2A19C
L7B45:
        mov word ptr ds:[9CA4h],si      ; 7B45  8936A49C
        stc                             ; 7B49  F9
        jmp short L7B50                 ; 7B4A  EB04
L7B4C:
        call L1113                      ; 7B4C  E8C495
        clc                             ; 7B4F  F8
L7B50:
        pop es                          ; 7B50  07
        pop si                          ; 7B51  5E
        pop di                          ; 7B52  5F
        ret                             ; 7B53  C3
L7B54:
        push si                         ; 7B54  56
        lea si,ds:[9E0Bh]               ; 7B55  8D360B9E
        mov al,1h                       ; 7B59  B001
        call L656D                      ; 7B5B  E80FEA
        jb L7B6D                        ; 7B5E  720D
        mov byte ptr ds:[9CA1h],0E5h    ; 7B60  C606A19CE5
        call L10C6                      ; 7B65  E85E95
        call L7B9A                      ; 7B68  E82F00
        jae L7B70                       ; 7B6B  7303
L7B6D:
        call L106B                      ; 7B6D  E8FB94
L7B70:
        call L702F                      ; 7B70  E8BCF4
        xor ax,ax                       ; 7B73  33C0
        pop si                          ; 7B75  5E
        ret                             ; 7B76  C3
L7B77:
        push si                         ; 7B77  56
        lea si,ds:[9E0Bh]               ; 7B78  8D360B9E
        mov al,1h                       ; 7B7C  B001
        call L656D                      ; 7B7E  E8ECE9
        jb L7B90                        ; 7B81  720D
        mov byte ptr ds:[9CA1h],0E6h    ; 7B83  C606A19CE6
        call L10C6                      ; 7B88  E83B95
        call L7BA1                      ; 7B8B  E81300
        jae L7B93                       ; 7B8E  7303
L7B90:
        call L106B                      ; 7B90  E8D894
L7B93:
        call L702F                      ; 7B93  E899F4
        xor ax,ax                       ; 7B96  33C0
        pop si                          ; 7B98  5E
        ret                             ; 7B99  C3
L7B9A:
        call L7C6B                      ; 7B9A  E8CE00
        call L6423                      ; 7B9D  E883E8
        ret                             ; 7BA0  C3
L7BA1:
        push ax                         ; 7BA1  50
        push bx                         ; 7BA2  53
        push cx                         ; 7BA3  51
        push dx                         ; 7BA4  52
        push di                         ; 7BA5  57
        push si                         ; 7BA6  56
        push es                         ; 7BA7  06
        call L7C6B                      ; 7BA8  E8C000
        mov byte ptr ds:[9E38h],1h      ; 7BAB  C606389E01
        call L5F32                      ; 7BB0  E87FE3
        mov byte ptr ds:[9E38h],0h      ; 7BB3  C606389E00
        jb L7C22                        ; 7BB8  7268
        mov ah,byte ptr ds:[0A049h]     ; 7BBA  8A2649A0
        mov al,ds:[0A04Ah]              ; 7BBE  A04AA0
        cmp ax,6270h                    ; 7BC1  3D7062
        je L7BDB                        ; 7BC4  7415
        mov byte ptr ds:[0A049h],62h    ; 7BC6  C60649A062
        mov byte ptr ds:[0A04Ah],70h    ; 7BCB  C6064AA070
        call L7688                      ; 7BD0  E8B5FA
        mov byte ptr ds:[9CA1h],0C7h    ; 7BD3  C606A19CC7
        stc                             ; 7BD8  F9
        jmp short L7C22                 ; 7BD9  EB47
L7BDB:
        mov cx,8h                       ; 7BDB  B90800
        mov ax,ds                       ; 7BDE  8CD8
        mov es,ax                       ; 7BE0  8EC0
        cld                             ; 7BE2  FC
        lea di,ds:[0A053h]              ; 7BE3  8D3E53A0
        lea si,ds:[0A049h]              ; 7BE7  8D3649A0
        add si,2h                       ; 7BEB  83C602
        mov ax,2020h                    ; 7BEE  B82020
L7BF1:
        push di                         ; 7BF1  57
        mov bl,byte ptr [si]            ; 7BF2  8A1C
        and bl,70h                      ; 7BF4  80E370
        je L7C0E                        ; 7BF7  7415
        push ax                         ; 7BF9  50
        push di                         ; 7BFA  57
        shr bl,1                        ; 7BFB  D0EB
        shr bl,1                        ; 7BFD  D0EB
        shr bl,1                        ; 7BFF  D0EB
        xor bh,bh                       ; 7C01  32FF
        mov di,word ptr [bx+7C2Ah]      ; 7C03  8BBF2A7C
        mov ax,word ptr [di]            ; 7C07  8B05
        pop di                          ; 7C09  5F
        call L758D                      ; 7C0A  E880F9
        pop ax                          ; 7C0D  58
L7C0E:
        add di,38h                      ; 7C0E  83C738
        stosw                           ; 7C11  AB
        stosw                           ; 7C12  AB
        mov byte ptr es:[di],30h        ; 7C13  26C60530
        pop di                          ; 7C17  5F
        add di,4Bh                      ; 7C18  83C74B
        inc si                          ; 7C1B  46
        loop L7BF1                      ; 7C1C  E2D3
        call L7C38                      ; 7C1E  E81700
        clc                             ; 7C21  F8
L7C22:
        pop es                          ; 7C22  07
        pop si                          ; 7C23  5E
        pop di                          ; 7C24  5F
        pop dx                          ; 7C25  5A
        pop cx                          ; 7C26  59
        pop bx                          ; 7C27  5B
        pop ax                          ; 7C28  58
        ret                             ; 7C29  C3

        db      70h,9Fh,70h,9Fh,76h,9Fh,7Ch,9Fh,82h,9Fh,68h,9Fh,6Ah,9Fh                ; 7C2A
L7C38:
        push word ptr ds:[0A02Ah]       ; 7C38  FF362AA0
        mov word ptr ds:[0A02Ah],0h     ; 7C3C  C7062AA00000
        mov cx,8h                       ; 7C42  B90800
L7C45:
        push cx                         ; 7C45  51
        mov cx,4h                       ; 7C46  B90400
L7C49:
        push cx                         ; 7C49  51
        call L7320                      ; 7C4A  E8D3F6
        mov dx,word ptr [bx+5h]         ; 7C4D  8B5705
        call dx                         ; 7C50  FFD2
        inc word ptr ds:[0A02Ah]        ; 7C52  FF062AA0
        pop cx                          ; 7C56  59
        loop L7C49                      ; 7C57  E2F0
        pop cx                          ; 7C59  59
        mov ax,ds:[0A02Ah]              ; 7C5A  A12AA0
        inc ah                          ; 7C5D  FEC4
        xor al,al                       ; 7C5F  32C0
        mov ds:[0A02Ah],ax              ; 7C61  A32AA0
        loop L7C45                      ; 7C64  E2DF
        pop word ptr ds:[0A02Ah]        ; 7C66  8F062AA0
        ret                             ; 7C6A  C3
L7C6B:
        push bx                         ; 7C6B  53
        mov ax,ds                       ; 7C6C  8CD8
        mov ds:[9EB4h],ax               ; 7C6E  A3B49E
        lea ax,ds:[0A049h]              ; 7C71  8D0649A0
        mov ds:[9EB6h],ax               ; 7C75  A3B69E
        lea bx,ds:[0A2ABh]              ; 7C78  8D1EABA2
        sub bx,ax                       ; 7C7C  2BD8
        mov word ptr ds:[9E3Dh],bx      ; 7C7E  891E3D9E
        pop bx                          ; 7C82  5B
        ret                             ; 7C83  C3
        push bx                         ; 7C84  53
        push cx                         ; 7C85  51
        push dx                         ; 7C86  52
        push di                         ; 7C87  57
        push si                         ; 7C88  56
        push es                         ; 7C89  06
        mov word ptr ds:[0A041h],si     ; 7C8A  893641A0
        mov ax,ds:[0A02Ah]              ; 7C8E  A12AA0
        db      86h,0C4h                                ; 7C91  xchg   ah,al
        mov ah,6Ch                      ; 7C93  B46C
        mul ah                          ; 7C95  F6E4
        lea bx,ds:[0A2ABh]              ; 7C97  8D1EABA2
        add bx,ax                       ; 7C9B  03D8
        add bx,0Ch                      ; 7C9D  83C30C
        call L80DE                      ; 7CA0  E83B04
        mov byte ptr ds:[0A043h],8h     ; 7CA3  C60643A008
        call L770C                      ; 7CA8  E861FA
        mov si,0h                       ; 7CAB  BE0000
L7CAE:
        call L7E84                      ; 7CAE  E8D301
        jae L7CB6                       ; 7CB1  7303
        jmp near ptr L7D57              ; 7CB3  E9A100
L7CB6:
        cmp word ptr [si-63B4h],5242h   ; 7CB6  81BC4C9C4252
        jne L7CC6                       ; 7CBC  7508
        call L7E9F                      ; 7CBE  E8DE01
        jae L7D18                       ; 7CC1  7355
        jmp near ptr L7D52              ; 7CC3  E98C00
L7CC6:
        call L7D5F                      ; 7CC6  E89600
        jae L7CCE                       ; 7CC9  7303
        jmp near ptr L7D52              ; 7CCB  E98400
L7CCE:
        call L100A                      ; 7CCE  E83993
        jb L7CDC                        ; 7CD1  7209
        push cx                         ; 7CD3  51
        push si                         ; 7CD4  56
        call L7E84                      ; 7CD5  E8AC01
        jae L7CE3                       ; 7CD8  7309
        pop si                          ; 7CDA  5E
        pop cx                          ; 7CDB  59
L7CDC:
        mov byte ptr ds:[9CA1h],99h     ; 7CDC  C606A19C99
        jmp short L7D52                 ; 7CE1  EB6F
L7CE3:
        pop ax                          ; 7CE3  58
        pop ax                          ; 7CE4  58
        mov al,10h                      ; 7CE5  B010
        mov ah,byte ptr [si-63B4h]      ; 7CE7  8AA44C9C
        cmp ah,3Dh                      ; 7CEB  80FC3D
        je L7D05                        ; 7CEE  7415
        shl al,1                        ; 7CF0  D0E0
        cmp ah,3Eh                      ; 7CF2  80FC3E
        je L7D05                        ; 7CF5  740E
        shl al,1                        ; 7CF7  D0E0
        cmp ah,3Ch                      ; 7CF9  80FC3C
        je L7D05                        ; 7CFC  7407
        mov byte ptr ds:[9CA1h],9Ah     ; 7CFE  C606A19C9A
        jmp short L7D52                 ; 7D03  EB4D
L7D05:
        or byte ptr [bx],al             ; 7D05  0807
        call L100A                      ; 7D07  E80093
        jae L7D13                       ; 7D0A  7307
        mov byte ptr ds:[9CA1h],9Bh     ; 7D0C  C606A19C9B
        jmp short L7D52                 ; 7D11  EB3F
L7D13:
        call L7DCA                      ; 7D13  E8B400
        jb L7D52                        ; 7D16  723A
L7D18:
        dec byte ptr ds:[0A043h]        ; 7D18  FE0E43A0
        je L7D42                        ; 7D1C  7424
        add bx,0Ch                      ; 7D1E  83C30C
        call L80DE                      ; 7D21  E8BA03
        call L100A                      ; 7D24  E8E392
        jb L7D57                        ; 7D27  722E
        call L7E84                      ; 7D29  E85801
        jb L7D57                        ; 7D2C  7229
        cmp byte ptr [si-63B4h],2Ch     ; 7D2E  80BC4C9C2C
        jne L7D3A                       ; 7D33  7505
        call L100A                      ; 7D35  E8D292
        jb L7D57                        ; 7D38  721D
L7D3A:
        call L7E84                      ; 7D3A  E84701
        jb L7D57                        ; 7D3D  7218
        jmp near ptr L7CAE              ; 7D3F  E96CFF
L7D42:
        push cx                         ; 7D42  51
        push si                         ; 7D43  56
        call L7E84                      ; 7D44  E83D01
        pop si                          ; 7D47  5E
        pop cx                          ; 7D48  59
        jb L7D57                        ; 7D49  720C
        mov byte ptr ds:[9CA1h],98h     ; 7D4B  C606A19C98
        jmp short L7D52                 ; 7D50  EB00
L7D52:
        mov ax,si                       ; 7D52  8BC6
        stc                             ; 7D54  F9
        jmp short L7D58                 ; 7D55  EB01
L7D57:
        clc                             ; 7D57  F8
L7D58:
        pop es                          ; 7D58  07
        pop si                          ; 7D59  5E
        pop di                          ; 7D5A  5F
        pop dx                          ; 7D5B  5A
        pop cx                          ; 7D5C  59
        pop bx                          ; 7D5D  5B
        ret                             ; 7D5E  C3
L7D5F:
        push ax                         ; 7D5F  50
        push dx                         ; 7D60  52
        mov byte ptr ds:[0A044h],0h     ; 7D61  C60644A000
        mov word ptr ds:[0A045h],0h     ; 7D66  C70645A00000
        cmp byte ptr [si-63B4h],5Bh     ; 7D6C  80BC4C9C5B
        jne L7D7B                       ; 7D71  7508
        call L7EEF                      ; 7D73  E87901
        jb L7DC3                        ; 7D76  724B
        jmp short L7DB0                 ; 7D78  EB36

        db      90h                ; 7D7A
L7D7B:
        call L8030                      ; 7D7B  E8B202
        jae L7D9A                       ; 7D7E  731A
        call L8044                      ; 7D80  E8C102
        push cx                         ; 7D83  51
        push si                         ; 7D84  56
        call L1F4E                      ; 7D85  E8C6A1
        pop si                          ; 7D88  5E
        pop cx                          ; 7D89  59
        jb L7D93                        ; 7D8A  7207
        mov byte ptr ds:[9CA1h],0A7h    ; 7D8C  C606A19CA7
        jmp short L7DC3                 ; 7D91  EB30
L7D93:
        mov byte ptr ds:[9CA1h],0A6h    ; 7D93  C606A19CA6
        jmp short L7DC3                 ; 7D98  EB29
L7D9A:
        mov word ptr ds:[0A047h],di     ; 7D9A  893E47A0
        and al,1h                       ; 7D9E  2401
        ror al,1                        ; 7DA0  D0C8
        or al,2h                        ; 7DA2  0C02
        mov ds:[0A044h],al              ; 7DA4  A244A0
        mov word ptr ds:[0A045h],0h     ; 7DA7  C70645A00000
        call L100A                      ; 7DAD  E85A92
L7DB0:
        mov ax,ds:[0A045h]              ; 7DB0  A145A0
        mov word ptr [bx+2h],ax         ; 7DB3  894702
        mov ax,ds:[0A047h]              ; 7DB6  A147A0
        mov word ptr [bx+4h],ax         ; 7DB9  894704
        mov al,ds:[0A044h]              ; 7DBC  A044A0
        mov byte ptr [bx],al            ; 7DBF  8807
        jmp short L7DC6                 ; 7DC1  EB03
L7DC3:
        stc                             ; 7DC3  F9
        jmp short L7DC7                 ; 7DC4  EB01
L7DC6:
        clc                             ; 7DC6  F8
L7DC7:
        pop dx                          ; 7DC7  5A
        pop ax                          ; 7DC8  58
        ret                             ; 7DC9  C3
L7DCA:
        push ax                         ; 7DCA  50
        push dx                         ; 7DCB  52
        mov byte ptr ds:[0A044h],0h     ; 7DCC  C60644A000
        mov word ptr ds:[0A045h],0h     ; 7DD1  C70645A00000
        mov word ptr [bx+6h],0FFFFh     ; 7DD7  C74706FFFF
        push cx                         ; 7DDC  51
        push si                         ; 7DDD  56
        call L7E84                      ; 7DDE  E8A300
        jae L7DED                       ; 7DE1  730A
        pop si                          ; 7DE3  5E
        pop cx                          ; 7DE4  59
        mov byte ptr ds:[9CA1h],9Bh     ; 7DE5  C606A19C9B
        jmp near ptr L7E7D              ; 7DEA  E99000
L7DED:
        pop ax                          ; 7DED  58
        pop ax                          ; 7DEE  58
        cmp byte ptr [si-63B4h],5Bh     ; 7DEF  80BC4C9C5B
        jne L7DFE                       ; 7DF4  7508
        call L7EEF                      ; 7DF6  E8F600
        jae L7E67                       ; 7DF9  736C
        jmp near ptr L7E7D              ; 7DFB  E97F00
L7DFE:
        call L8030                      ; 7DFE  E82F02
        jb L7E15                        ; 7E01  7212
        mov word ptr ds:[0A047h],di     ; 7E03  893E47A0
        and al,1h                       ; 7E07  2401
        ror al,1                        ; 7E09  D0C8
        or al,2h                        ; 7E0B  0C02
        mov ds:[0A044h],al              ; 7E0D  A244A0
        call L100A                      ; 7E10  E8F791
        jmp short L7E67                 ; 7E13  EB52
L7E15:
        call L8044                      ; 7E15  E82C02
        mov word ptr [bx+6h],ax         ; 7E18  894706
        call L1F4E                      ; 7E1B  E830A1
        pushf                           ; 7E1E  9C
        cmp dl,2h                       ; 7E1F  80FA02
        jbe L7E29                       ; 7E22  7605
        mov byte ptr ds:[0A044h],80h    ; 7E24  C60644A080
L7E29:
        popf                            ; 7E29  9D
        jae L7E33                       ; 7E2A  7307
        mov byte ptr ds:[9CA1h],9Dh     ; 7E2C  C606A19C9D
        jmp short L7E7D                 ; 7E31  EB4A
L7E33:
        mov ds:[0A047h],ax              ; 7E33  A347A0
        or byte ptr ds:[0A044h],1h      ; 7E36  800E44A001
        push cx                         ; 7E3B  51
        push si                         ; 7E3C  56
        call L7E84                      ; 7E3D  E84400
        jb L7E57                        ; 7E40  7215
        cmp byte ptr [si-63B4h],26h     ; 7E42  80BC4C9C26
        je L7E5E                        ; 7E47  7415
        cmp byte ptr [si-63B4h],2Bh     ; 7E49  80BC4C9C2B
        je L7E5E                        ; 7E4E  740E
        cmp byte ptr [si-63B4h],2Dh     ; 7E50  80BC4C9C2D
        je L7E5E                        ; 7E55  7407
L7E57:
        clc                             ; 7E57  F8
        pop si                          ; 7E58  5E
        pop cx                          ; 7E59  59
        inc cx                          ; 7E5A  41
        dec si                          ; 7E5B  4E
        jmp short L7E6C                 ; 7E5C  EB0E
L7E5E:
        pop ax                          ; 7E5E  58
        pop ax                          ; 7E5F  58
        mov byte ptr ds:[9CA1h],0A8h    ; 7E60  C606A19CA8
        jmp short L7E7D                 ; 7E65  EB16
L7E67:
        call L7FCF                      ; 7E67  E86501
        jb L7E7D                        ; 7E6A  7211
L7E6C:
        mov ax,ds:[0A045h]              ; 7E6C  A145A0
        mov word ptr [bx+8h],ax         ; 7E6F  894708
        mov ax,ds:[0A047h]              ; 7E72  A147A0
        mov word ptr [bx+0Ah],ax        ; 7E75  89470A
        call L809D                      ; 7E78  E82202
        jae L7E80                       ; 7E7B  7303
L7E7D:
        stc                             ; 7E7D  F9
        jmp short L7E81                 ; 7E7E  EB01
L7E80:
        clc                             ; 7E80  F8
L7E81:
        pop dx                          ; 7E81  5A
        pop ax                          ; 7E82  58
        ret                             ; 7E83  C3
L7E84:
        cmp cx,1h                       ; 7E84  83F901
        jb L7E9A                        ; 7E87  7211
L7E89:
        call L102A                      ; 7E89  E89E91
        jb L7E98                        ; 7E8C  720A
        cmp byte ptr [si-63B4h],2Eh     ; 7E8E  80BC4C9C2E
        jne L7E9D                       ; 7E93  7508
        inc si                          ; 7E95  46
        loop L7E89                      ; 7E96  E2F1
L7E98:
        dec si                          ; 7E98  4E
        inc cx                          ; 7E99  41
L7E9A:
        stc                             ; 7E9A  F9
        jmp short L7E9E                 ; 7E9B  EB01
L7E9D:
        clc                             ; 7E9D  F8
L7E9E:
        ret                             ; 7E9E  C3
L7E9F:
        push ax                         ; 7E9F  50
        call L100A                      ; 7EA0  E86791
        jb L7EE4                        ; 7EA3  723F
        call L100A                      ; 7EA5  E86291
        jb L7EE4                        ; 7EA8  723A
        push cx                         ; 7EAA  51
        push si                         ; 7EAB  56
        call L7E84                      ; 7EAC  E8D5FF
        jae L7EB5                       ; 7EAF  7304
        pop si                          ; 7EB1  5E
        pop cx                          ; 7EB2  59
        jmp short L7EE4                 ; 7EB3  EB2F
L7EB5:
        pop ax                          ; 7EB5  58
        pop ax                          ; 7EB6  58
        mov ax,ds:[0A02Ah]              ; 7EB7  A12AA0
        or ah,30h                       ; 7EBA  80CC30
        inc ah                          ; 7EBD  FEC4
        mov al,byte ptr [si-63B4h]      ; 7EBF  8A844C9C
        cmp al,ah                       ; 7EC3  3AC4
        je L7EDD                        ; 7EC5  7416
        sub al,30h                      ; 7EC7  2C30
        jbe L7EDD                       ; 7EC9  7612
        cmp al,8h                       ; 7ECB  3C08
        ja L7EDD                        ; 7ECD  770E
        mov byte ptr [bx],1h            ; 7ECF  C60701
        dec al                          ; 7ED2  FEC8
        mov ah,6Ch                      ; 7ED4  B46C
        mul ah                          ; 7ED6  F6E4
        mov word ptr [bx+4h],ax         ; 7ED8  894704
        jmp short L7EEC                 ; 7EDB  EB0F
L7EDD:
        mov byte ptr ds:[9CA1h],97h     ; 7EDD  C606A19C97
        jmp short L7EE9                 ; 7EE2  EB05
L7EE4:
        mov byte ptr ds:[9CA1h],96h     ; 7EE4  C606A19C96
L7EE9:
        stc                             ; 7EE9  F9
        jmp short L7EED                 ; 7EEA  EB01
L7EEC:
        clc                             ; 7EEC  F8
L7EED:
        pop ax                          ; 7EED  58
        ret                             ; 7EEE  C3
L7EEF:
        call L100A                      ; 7EEF  E81891
        jb L7EFD                        ; 7EF2  7209
        push cx                         ; 7EF4  51
        push si                         ; 7EF5  56
        call L7E84                      ; 7EF6  E88BFF
        jae L7F02                       ; 7EF9  7307
        pop si                          ; 7EFB  5E
        pop cx                          ; 7EFC  59
L7EFD:
        mov al,0F3h                     ; 7EFD  B0F3
        jmp near ptr L7FC7              ; 7EFF  E9C500
L7F02:
        pop ax                          ; 7F02  58
        pop ax                          ; 7F03  58
        lea ax,ds:[9F76h]               ; 7F04  8D06769F
        mov ds:[0A045h],ax              ; 7F08  A345A0
        push bx                         ; 7F0B  53
        push cx                         ; 7F0C  51
        cmp cx,8h                       ; 7F0D  83F908
        jb L7F15                        ; 7F10  7203
        mov cx,8h                       ; 7F12  B90800
L7F15:
        mov bx,1h                       ; 7F15  BB0100
L7F18:
        mov al,byte ptr [bx+si-63B4h]   ; 7F18  8A804C9C
        cmp al,3Ah                      ; 7F1C  3C3A
        je L7F28                        ; 7F1E  7408
        cmp al,5Dh                      ; 7F20  3C5D
        je L7F27                        ; 7F22  7403
        inc bx                          ; 7F24  43
        loop L7F18                      ; 7F25  E2F1
L7F27:
        stc                             ; 7F27  F9
L7F28:
        pop cx                          ; 7F28  59
        pop bx                          ; 7F29  5B
        jb L7F70                        ; 7F2A  7244
        cmp byte ptr [si-63B3h],53h     ; 7F2C  80BC4D9C53
        jne L7F38                       ; 7F31  7505
        call L8030                      ; 7F33  E8FA00
        jae L7F3D                       ; 7F36  7305
L7F38:
        mov al,9Fh                      ; 7F38  B09F
        jmp near ptr L7FC7              ; 7F3A  E98A00
L7F3D:
        mov word ptr ds:[0A045h],di     ; 7F3D  893E45A0
        call L100A                      ; 7F41  E8C690
        call L100A                      ; 7F44  E8C390
        cmp byte ptr [si-63B4h],3Ah     ; 7F47  80BC4C9C3A
        je L7F53                        ; 7F4C  7405
        mov al,0ECh                     ; 7F4E  B0EC
        jmp short L7FC7                 ; 7F50  EB75

        db      90h                ; 7F52
L7F53:
        call L100A                      ; 7F53  E8B490
        jb L7F6C                        ; 7F56  7214
        push cx                         ; 7F58  51
        push si                         ; 7F59  56
        call L102A                      ; 7F5A  E8CD90
        jae L7F63                       ; 7F5D  7304
        pop si                          ; 7F5F  5E
        pop cx                          ; 7F60  59
        jmp short L7F6C                 ; 7F61  EB09
L7F63:
        pop ax                          ; 7F63  58
        pop ax                          ; 7F64  58
        cmp byte ptr [si-63B4h],5Dh     ; 7F65  80BC4C9C5D
        jne L7F70                       ; 7F6A  7504
L7F6C:
        mov al,0A0h                     ; 7F6C  B0A0
        jmp short L7FC7                 ; 7F6E  EB57
L7F70:
        mov al,byte ptr [si-63B3h]      ; 7F70  8A844D9C
        cmp al,53h                      ; 7F74  3C53
        jne L7F7C                       ; 7F76  7504
        mov al,0A1h                     ; 7F78  B0A1
        jmp short L7FC7                 ; 7F7A  EB4B
L7F7C:
        cmp al,4Ch                      ; 7F7C  3C4C
        je L7F84                        ; 7F7E  7404
        cmp al,48h                      ; 7F80  3C48
        jne L7F88                       ; 7F82  7504
L7F84:
        mov al,0A2h                     ; 7F84  B0A2
        jmp short L7FC7                 ; 7F86  EB3F
L7F88:
        call L8030                      ; 7F88  E8A500
        jb L7F9B                        ; 7F8B  720E
        mov word ptr ds:[0A047h],di     ; 7F8D  893E47A0
        mov byte ptr ds:[0A044h],0Ah    ; 7F91  C60644A00A
        call L100A                      ; 7F96  E87190
        jmp short L7FAC                 ; 7F99  EB11
L7F9B:
        push dx                         ; 7F9B  52
        call L1F4E                      ; 7F9C  E8AF9F
        pop dx                          ; 7F9F  5A
        jb L7FCE                        ; 7FA0  722C
        dec si                          ; 7FA2  4E
        inc cx                          ; 7FA3  41
        mov ds:[0A047h],ax              ; 7FA4  A347A0
        mov byte ptr ds:[0A044h],4h     ; 7FA7  C60644A004
L7FAC:
        call L100A                      ; 7FAC  E85B90
        jb L7FC5                        ; 7FAF  7214
        push cx                         ; 7FB1  51
        push si                         ; 7FB2  56
        call L7E84                      ; 7FB3  E8CEFE
        jae L7FBC                       ; 7FB6  7304
        pop si                          ; 7FB8  5E
        pop cx                          ; 7FB9  59
        jmp short L7FC5                 ; 7FBA  EB09
L7FBC:
        pop ax                          ; 7FBC  58
        pop ax                          ; 7FBD  58
        cmp byte ptr [si-63B4h],5Dh     ; 7FBE  80BC4C9C5D
        je L7FCD                        ; 7FC3  7408
L7FC5:
        mov al,9Ch                      ; 7FC5  B09C
L7FC7:
        mov ds:[9CA1h],al               ; 7FC7  A2A19C
        stc                             ; 7FCA  F9
        jmp short L7FCE                 ; 7FCB  EB01
L7FCD:
        clc                             ; 7FCD  F8
L7FCE:
        ret                             ; 7FCE  C3
L7FCF:
        push cx                         ; 7FCF  51
        push si                         ; 7FD0  56
        and word ptr [bx],0FFFh         ; 7FD1  8127FF0F
        call L100A                      ; 7FD5  E83290
        jb L7FFB                        ; 7FD8  7221
        call L7E84                      ; 7FDA  E8A7FE
        jb L7FFB                        ; 7FDD  721C
        mov al,byte ptr [si-63B4h]      ; 7FDF  8A844C9C
        cmp al,2Bh                      ; 7FE3  3C2B
        jne L7FED                       ; 7FE5  7506
        or word ptr [bx],1000h          ; 7FE7  810F0010
        jmp short L7FFF                 ; 7FEB  EB12
L7FED:
        cmp al,2Dh                      ; 7FED  3C2D
        jne L7FF7                       ; 7FEF  7506
        or word ptr [bx],2000h          ; 7FF1  810F0020
        jmp short L7FFF                 ; 7FF5  EB08
L7FF7:
        cmp al,26h                      ; 7FF7  3C26
        je L7FFF                        ; 7FF9  7404
L7FFB:
        pop si                          ; 7FFB  5E
        pop cx                          ; 7FFC  59
        jmp short L802E                 ; 7FFD  EB2F
L7FFF:
        pop ax                          ; 7FFF  58
        pop ax                          ; 8000  58
        call L100A                      ; 8001  E80690
        jb L800F                        ; 8004  7209
        push cx                         ; 8006  51
        push si                         ; 8007  56
        call L7E84                      ; 8008  E879FE
        jae L8016                       ; 800B  7309
        pop si                          ; 800D  5E
        pop cx                          ; 800E  59
L800F:
        mov byte ptr ds:[9CA1h],0A4h    ; 800F  C606A19CA4
        jmp short L802B                 ; 8014  EB15
L8016:
        pop ax                          ; 8016  58
        pop ax                          ; 8017  58
        call L1F4E                      ; 8018  E8339F
        jae L8024                       ; 801B  7307
        mov byte ptr ds:[9CA1h],0A3h    ; 801D  C606A19CA3
        jmp short L802B                 ; 8022  EB07
L8024:
        inc cx                          ; 8024  41
        dec si                          ; 8025  4E
        mov word ptr [bx+6h],ax         ; 8026  894706
        jmp short L802E                 ; 8029  EB03
L802B:
        stc                             ; 802B  F9
        jmp short L802F                 ; 802C  EB01
L802E:
        clc                             ; 802E  F8
L802F:
        ret                             ; 802F  C3
L8030:
        push bx                         ; 8030  53
        push cx                         ; 8031  51
        push si                         ; 8032  56
        call L1E1A                      ; 8033  E8E49D
        mov di,bx                       ; 8036  8BFB
        jae L8040                       ; 8038  7306
        mov byte ptr ds:[9CA1h],0A6h    ; 803A  C606A19CA6
        stc                             ; 803F  F9
L8040:
        pop si                          ; 8040  5E
        pop cx                          ; 8041  59
        pop bx                          ; 8042  5B
        ret                             ; 8043  C3
L8044:
        push bx                         ; 8044  53
        push cx                         ; 8045  51
        push dx                         ; 8046  52
        push si                         ; 8047  56
        jcxz L8097                      ; 8048  E34D
        mov ax,0FFFFh                   ; 804A  B8FFFF
        mov dx,0FFFh                    ; 804D  BAFF0F
        mov bh,4h                       ; 8050  B704
        cmp cx,4h                       ; 8052  83F904
        jbe L805A                       ; 8055  7603
        mov cx,4h                       ; 8057  B90400
L805A:
        mov bl,byte ptr [si-63B4h]      ; 805A  8A9C4C9C
        cmp bl,58h                      ; 805E  80FB58
        jne L806C                       ; 8061  7509
        and ax,dx                       ; 8063  23C2
        mov byte ptr [si-63B4h],30h     ; 8065  C6844C9C30
        jmp short L8080                 ; 806A  EB14
L806C:
        cmp bl,30h                      ; 806C  80FB30
        jb L808C                        ; 806F  721B
        cmp bl,39h                      ; 8071  80FB39
        jbe L8080                       ; 8074  760A
        cmp bl,46h                      ; 8076  80FB46
        ja L808C                        ; 8079  7711
        cmp bl,41h                      ; 807B  80FB41
        jb L808C                        ; 807E  720C
L8080:
        push cx                         ; 8080  51
        mov cl,4h                       ; 8081  B104
        stc                             ; 8083  F9
        rcr dx,cl                       ; 8084  D3DA
        pop cx                          ; 8086  59
        inc si                          ; 8087  46
        dec bh                          ; 8088  FECF
        loop L805A                      ; 808A  E2CE
L808C:
        mov cl,bh                       ; 808C  8ACF
        stc                             ; 808E  F9
        rcr ax,cl                       ; 808F  D3D8
        rcr ax,cl                       ; 8091  D3D8
        rcr ax,cl                       ; 8093  D3D8
        rcr ax,cl                       ; 8095  D3D8
L8097:
        pop si                          ; 8097  5E
        pop dx                          ; 8098  5A
        pop cx                          ; 8099  59
        pop bx                          ; 809A  5B
        clc                             ; 809B  F8
        ret                             ; 809C  C3
L809D:
        push ax                         ; 809D  50
        mov al,ds:[0A044h]              ; 809E  A044A0
        mov ah,byte ptr [bx]            ; 80A1  8A27
        and ax,8F8Fh                    ; 80A3  258F8F
        cmp ah,2h                       ; 80A6  80FC02
        je L80B7                        ; 80A9  740C
        cmp al,2h                       ; 80AB  3C02
        je L80BD                        ; 80AD  740E
        or al,ah                        ; 80AF  0AC4
        and al,80h                      ; 80B1  2480
        or byte ptr [bx],al             ; 80B3  0807
        jmp short L80C4                 ; 80B5  EB0D
L80B7:
        test al,80h                     ; 80B7  A880
        jne L80D2                       ; 80B9  7517
        jmp short L80C4                 ; 80BB  EB07
L80BD:
        test ah,80h                     ; 80BD  F6C480
        jne L80D2                       ; 80C0  7510
        jmp short L80C4                 ; 80C2  EB00
L80C4:
        mov al,ds:[0A044h]              ; 80C4  A044A0
        and al,0Fh                      ; 80C7  240F
        and byte ptr [bx+1h],0F0h       ; 80C9  806701F0
        or byte ptr [bx+1h],al          ; 80CD  084701
        jmp short L80DB                 ; 80D0  EB09
L80D2:
        dec si                          ; 80D2  4E
        mov byte ptr ds:[9CA1h],9Eh     ; 80D3  C606A19C9E
        stc                             ; 80D8  F9
        jmp short L80DC                 ; 80D9  EB01
L80DB:
        clc                             ; 80DB  F8
L80DC:
        pop ax                          ; 80DC  58
        ret                             ; 80DD  C3
L80DE:
        push ax                         ; 80DE  50
        push bx                         ; 80DF  53
        push cx                         ; 80E0  51
        mov cx,0Ch                      ; 80E1  B90C00
        xor ax,ax                       ; 80E4  33C0
L80E6:
        mov word ptr [bx],ax            ; 80E6  8907
        inc bx                          ; 80E8  43
        inc bx                          ; 80E9  43
        loop L80E6                      ; 80EA  E2FA
        mov ds:[0A044h],al              ; 80EC  A244A0
        mov ds:[0A045h],ax              ; 80EF  A345A0
        mov ds:[0A047h],ax              ; 80F2  A347A0
        pop cx                          ; 80F5  59
        pop bx                          ; 80F6  5B
        pop ax                          ; 80F7  58
        ret                             ; 80F8  C3
        push bx                         ; 80F9  53
        push cx                         ; 80FA  51
        push dx                         ; 80FB  52
        push di                         ; 80FC  57
        push si                         ; 80FD  56
        push es                         ; 80FE  06
        mov word ptr ds:[0A041h],si     ; 80FF  893641A0
        mov ax,ds:[0A02Ah]              ; 8103  A12AA0
        db      86h,0C4h                                ; 8106  xchg   ah,al
        mov ah,6Ch                      ; 8108  B46C
        mul ah                          ; 810A  F6E4
        lea bx,ds:[0A2ABh]              ; 810C  8D1EABA2
        add bx,ax                       ; 8110  03D8
        and byte ptr [bx],7h            ; 8112  802707
        and byte ptr [bx+1h],0FEh       ; 8115  806701FE
        mov byte ptr [bx+2h],0h         ; 8119  C6470200
        call L76FE                      ; 811D  E8DEF5
        jae L8125                       ; 8120  7303
        jmp near ptr L81C4              ; 8122  E99F00
L8125:
        cmp byte ptr [si],43h           ; 8125  803C43
        jne L8140                       ; 8128  7516
        test byte ptr [bx],10h          ; 812A  F60710
        je L8132                        ; 812D  7403
        jmp near ptr L81B3              ; 812F  E98100
L8132:
        or byte ptr [bx],10h            ; 8132  800F10
        lea di,ds:[0A02Ch]              ; 8135  8D3E2CA0
        call L81CC                      ; 8139  E89000
        jb L81B8                        ; 813C  727A
        jmp short L8195                 ; 813E  EB55
L8140:
        cmp byte ptr [si],53h           ; 8140  803C53
        jne L8158                       ; 8143  7513
        test byte ptr [bx],20h          ; 8145  F60720
        jne L81B3                       ; 8148  7569
        or byte ptr [bx],20h            ; 814A  800F20
        lea di,ds:[0A032h]              ; 814D  8D3E32A0
        call L81CC                      ; 8151  E87800
        jb L81B8                        ; 8154  7262
        jmp short L8195                 ; 8156  EB3D
L8158:
        cmp byte ptr [si],52h           ; 8158  803C52
        jne L8175                       ; 815B  7518
        test byte ptr [bx],40h          ; 815D  F60740
        jne L81B3                       ; 8160  7551
        or byte ptr [bx],40h            ; 8162  800F40
        lea di,ds:[0A037h]              ; 8165  8D3E37A0
        call L81CC                      ; 8169  E86000
        jb L81B8                        ; 816C  724A
        call L81F9                      ; 816E  E88800
        jb L81B8                        ; 8171  7245
        jmp short L8195                 ; 8173  EB20
L8175:
        cmp byte ptr [si],54h           ; 8175  803C54
        jne L81AC                       ; 8178  7532
        test byte ptr [bx],80h          ; 817A  F60780
        jne L81B3                       ; 817D  7534
        or byte ptr [bx],80h            ; 817F  800F80
        lea di,ds:[0A03Bh]              ; 8182  8D3E3BA0
        call L81CC                      ; 8186  E84300
        jb L81B8                        ; 8189  722D
        call L8258                      ; 818B  E8CA00
        jb L81B8                        ; 818E  7228
        call L829B                      ; 8190  E80801
        jb L81B8                        ; 8193  7223
L8195:
        cmp cx,1h                       ; 8195  83F901
        jbe L81C4                       ; 8198  762A
L819A:
        call L100A                      ; 819A  E86D8E
        jb L81C4                        ; 819D  7225
        cmp byte ptr [si],20h           ; 819F  803C20
        je L819A                        ; 81A2  74F6
        cmp byte ptr [si],2Ch           ; 81A4  803C2C
        je L819A                        ; 81A7  74F1
        jmp near ptr L8125              ; 81A9  E979FF
L81AC:
        mov byte ptr ds:[9CA1h],0B5h    ; 81AC  C606A19CB5
        jmp short L81B8                 ; 81B1  EB05
L81B3:
        mov byte ptr ds:[9CA1h],0B4h    ; 81B3  C606A19CB4
L81B8:
        mov ax,si                       ; 81B8  8BC6
        sub ax,word ptr ds:[0A041h]     ; 81BA  2B0641A0
        and byte ptr [bx],7h            ; 81BE  802707
        stc                             ; 81C1  F9
        jmp short L81C5                 ; 81C2  EB01
L81C4:
        clc                             ; 81C4  F8
L81C5:
        pop es                          ; 81C5  07
        pop si                          ; 81C6  5E
        pop di                          ; 81C7  5F
        pop dx                          ; 81C8  5A
        pop cx                          ; 81C9  59
        pop bx                          ; 81CA  5B
        ret                             ; 81CB  C3
L81CC:
        push ax                         ; 81CC  50
L81CD:
        inc di                          ; 81CD  47
        call L100A                      ; 81CE  E8398E
        jb L81F6                        ; 81D1  7223
        cmp byte ptr [si],20h           ; 81D3  803C20
        je L81F6                        ; 81D6  741E
        cmp byte ptr [si],2Ch           ; 81D8  803C2C
        je L81F6                        ; 81DB  7419
        mov al,byte ptr [di]            ; 81DD  8A05
        or al,al                        ; 81DF  0AC0
        je L81F6                        ; 81E1  7413
        cmp al,byte ptr [si]            ; 81E3  3A04
        je L81CD                        ; 81E5  74E6
        jmp short L81EE                 ; 81E7  EB05
        call L100A                      ; 81E9  E81E8E
        jmp short L81F6                 ; 81EC  EB08
L81EE:
        mov byte ptr ds:[9CA1h],82h     ; 81EE  C606A19C82
        stc                             ; 81F3  F9
        jmp short L81F7                 ; 81F4  EB01
L81F6:
        clc                             ; 81F6  F8
L81F7:
        pop ax                          ; 81F7  58
        ret                             ; 81F8  C3
L81F9:
        push ax                         ; 81F9  50
        push cx                         ; 81FA  51
        push si                         ; 81FB  56
        call L76FE                      ; 81FC  E8FFF4
        jae L820F                       ; 81FF  730E
        pop si                          ; 8201  5E
        pop cx                          ; 8202  59
        call L100A                      ; 8203  E8048E
        mov byte ptr ds:[9CA1h],0B6h    ; 8206  C606A19CB6
        stc                             ; 820B  F9
        jmp short L8244                 ; 820C  EB36

        db      90h                ; 820E
L820F:
        pop ax                          ; 820F  58
        pop ax                          ; 8210  58
        mov al,byte ptr [si]            ; 8211  8A04
        cmp al,30h                      ; 8213  3C30
        jbe L823B                       ; 8215  7624
        cmp al,38h                      ; 8217  3C38
        ja L823B                        ; 8219  7720
L821B:
        call L8246                      ; 821B  E82800
L821E:
        call L100A                      ; 821E  E8E98D
        jb L8243                        ; 8221  7220
        mov al,byte ptr [si]            ; 8223  8A04
        cmp al,2Ch                      ; 8225  3C2C
        je L821E                        ; 8227  74F5
        cmp al,20h                      ; 8229  3C20
        je L821E                        ; 822B  74F1
        cmp al,30h                      ; 822D  3C30
        jbe L8237                       ; 822F  7606
        cmp al,38h                      ; 8231  3C38
        ja L8237                        ; 8233  7702
        jmp short L821B                 ; 8235  EBE4
L8237:
        dec si                          ; 8237  4E
        inc cx                          ; 8238  41
        jmp short L8243                 ; 8239  EB08
L823B:
        mov byte ptr ds:[9CA1h],97h     ; 823B  C606A19C97
        stc                             ; 8240  F9
        jmp short L8244                 ; 8241  EB01
L8243:
        clc                             ; 8243  F8
L8244:
        pop ax                          ; 8244  58
        ret                             ; 8245  C3
L8246:
        push ax                         ; 8246  50
        push cx                         ; 8247  51
        mov cl,byte ptr [si]            ; 8248  8A0C
        sub cl,30h                      ; 824A  80E930
        xor al,al                       ; 824D  32C0
        stc                             ; 824F  F9
        rcl al,cl                       ; 8250  D2D0
        or byte ptr [bx+2h],al          ; 8252  084702
        pop cx                          ; 8255  59
        pop ax                          ; 8256  58
        ret                             ; 8257  C3
L8258:
        push ax                         ; 8258  50
        push cx                         ; 8259  51
        push si                         ; 825A  56
        call L76FE                      ; 825B  E8A0F4
        jae L8264                       ; 825E  7304
        pop si                          ; 8260  5E
        pop cx                          ; 8261  59
        jb L828D                        ; 8262  7229
L8264:
        pop ax                          ; 8264  58
        pop ax                          ; 8265  58
        mov ax,word ptr [si]            ; 8266  8B04
        cmp ax,4E4Fh                    ; 8268  3D4F4E
        jne L8274                       ; 826B  7507
        or byte ptr [bx],8h             ; 826D  800F08
        dec cx                          ; 8270  49
        inc si                          ; 8271  46
        jmp short L8298                 ; 8272  EB24
L8274:
        cmp ax,464Fh                    ; 8274  3D4F46
        jne L828D                       ; 8277  7514
        dec cx                          ; 8279  49
        inc si                          ; 827A  46
        cmp byte ptr [si+1h],46h        ; 827B  807C0146
        je L8289                        ; 827F  7408
        cmp byte ptr [si+1h],20h        ; 8281  807C0120
        jne L828D                       ; 8285  7506
        je L8298                        ; 8287  740F
L8289:
        dec cx                          ; 8289  49
        inc si                          ; 828A  46
        jmp short L8298                 ; 828B  EB0B
L828D:
        call L100A                      ; 828D  E87A8D
        stc                             ; 8290  F9
        mov byte ptr ds:[9CA1h],0B8h    ; 8291  C606A19CB8
        jmp short L8299                 ; 8296  EB01
L8298:
        clc                             ; 8298  F8
L8299:
        pop ax                          ; 8299  58
        ret                             ; 829A  C3
L829B:
        push ax                         ; 829B  50
        push cx                         ; 829C  51
        push si                         ; 829D  56
        call L100A                      ; 829E  E8698D
        jb L82AD                        ; 82A1  720A
        call L76FE                      ; 82A3  E858F4
        jb L82AD                        ; 82A6  7205
        cmp byte ptr [si],4Eh           ; 82A8  803C4E
        je L82B1                        ; 82AB  7404
L82AD:
        pop si                          ; 82AD  5E
        pop cx                          ; 82AE  59
        jmp short L82CD                 ; 82AF  EB1C
L82B1:
        pop ax                          ; 82B1  58
        pop ax                          ; 82B2  58
        mov al,0B9h                     ; 82B3  B0B9
        call L100A                      ; 82B5  E8528D
        jb L82C5                        ; 82B8  720B
        cmp byte ptr [si],49h           ; 82BA  803C49
        jne L82C5                       ; 82BD  7506
        or byte ptr [bx+1h],1h          ; 82BF  804F0101
        jmp short L82CD                 ; 82C3  EB08
L82C5:
        mov byte ptr ds:[9CA1h],0B9h    ; 82C5  C606A19CB9
        stc                             ; 82CA  F9
        jmp short L82CE                 ; 82CB  EB01
L82CD:
        clc                             ; 82CD  F8
L82CE:
        pop ax                          ; 82CE  58
        ret                             ; 82CF  C3
L82D0:
        push cx                         ; 82D0  51
        push di                         ; 82D1  57
        push si                         ; 82D2  56
        push es                         ; 82D3  06
        push ds                         ; 82D4  1E
        pop es                          ; 82D5  07
        mov di,word ptr ds:[0E118h]     ; 82D6  8B3E18E1
        mov word ptr ds:[0E11Ah],di     ; 82DA  893E1AE1
        mov word ptr [di],0h            ; 82DE  C7050000
        add di,2h                       ; 82E2  83C702
        lea si,ds:[9F6Ch]               ; 82E5  8D366C9F
        mov cx,12h                      ; 82E9  B91200
        rep movsw                       ; 82EC  F3A5
        test byte ptr ds:[9FD3h],1h     ; 82EE  F606D39F01
        je L8311                        ; 82F3  741C
        push cx                         ; 82F5  51
        push di                         ; 82F6  57
        push es                         ; 82F7  06
        mov cx,word ptr ds:[9FD0h]      ; 82F8  8B0ED09F
        mov es,cx                       ; 82FC  8EC1
        mov di,word ptr ds:[9FCEh]      ; 82FE  8B3ECE9F
        mov cl,byte ptr ds:[9FD2h]      ; 8302  8A0ED29F
        mov byte ptr es:[di],cl         ; 8306  26880D
        and byte ptr ds:[9FD3h],0FEh    ; 8309  8026D39FFE
        pop es                          ; 830E  07
        pop di                          ; 830F  5F
        pop cx                          ; 8310  59
L8311:
        inc word ptr ds:[0E116h]        ; 8311  FF0616E1
        cmp word ptr ds:[0E116h],64h    ; 8315  833E16E164
        jb L8331                        ; 831A  7215
        mov word ptr ds:[0E116h],0h     ; 831C  C70616E10000
        cmp byte ptr ds:[0E115h],0FFh   ; 8322  803E15E1FF
        je L832D                        ; 8327  7404
        inc byte ptr ds:[0E115h]        ; 8329  FE0615E1
L832D:
        lea di,ds:[0E188h]              ; 832D  8D3E88E1
L8331:
        mov word ptr ds:[0E118h],di     ; 8331  893E18E1
        clc                             ; 8335  F8
        pop es                          ; 8336  07
        pop si                          ; 8337  5E
        pop di                          ; 8338  5F
        pop cx                          ; 8339  59
        ret                             ; 833A  C3
L833B:
        push ax                         ; 833B  50
        push bx                         ; 833C  53
        push cx                         ; 833D  51
        push dx                         ; 833E  52
        push di                         ; 833F  57
        push si                         ; 8340  56
        push es                         ; 8341  06
        mov byte ptr ds:[9CA1h],0FFh    ; 8342  C606A19CFF
        cmp word ptr ds:[0E116h],0h     ; 8347  833E16E100
        jne L835D                       ; 834C  750F
        cmp byte ptr ds:[0E115h],0h     ; 834E  803E15E100
        jne L835D                       ; 8353  7508
        mov byte ptr ds:[9CA1h],0BEh    ; 8355  C606A19CBE
        jmp short L838F                 ; 835A  EB33

        db      90h                ; 835C
L835D:
        call L5CCB                      ; 835D  E86BD9
        cmp byte ptr ds:[0E128h],1h     ; 8360  803E28E101
        je L836F                        ; 8365  7408
        call L854C                      ; 8367  E8E201
        mov byte ptr ds:[0E128h],1h     ; 836A  C60628E101
L836F:
        call L1305                      ; 836F  E8938F
        call L851D                      ; 8372  E8A801
        call L845A                      ; 8375  E8E200
L8378:
        call L0EF7                      ; 8378  E87C8B
        lea dx,ds:[839Eh]               ; 837B  8D169E83
        call L0FB5                      ; 837F  E8338C
        jb L838A                        ; 8382  7206
        call dx                         ; 8384  FFD2
        jae L8378                       ; 8386  73F0
        jmp short L8392                 ; 8388  EB08
L838A:
        call L126F                      ; 838A  E8E28E
        jmp short L8378                 ; 838D  EBE9
L838F:
        stc                             ; 838F  F9
        jmp short L8396                 ; 8390  EB04
L8392:
        call L5CDE                      ; 8392  E849D9
        clc                             ; 8395  F8
L8396:
        pop es                          ; 8396  07
        pop si                          ; 8397  5E
        pop di                          ; 8398  5F
        pop dx                          ; 8399  5A
        pop cx                          ; 839A  59
        pop bx                          ; 839B  5B
        pop ax                          ; 839C  58
        ret                             ; 839D  C3

T839E:
        dw      0Dh                ; 839E
        dw      L8458                ; 83A0
        dw      L3B00                ; 83A2
        dw      L8458                ; 83A4
        dw      4700h                ; 83A6
        dw      L8422                ; 83A8
        dw      4F00h                ; 83AA
        dw      L8436                ; 83AC
        dw      L4800                ; 83AE
        dw      L83C0                ; 83B0
        dw      L5000                ; 83B2
        dw      L83D4                ; 83B4
        dw      L4900                ; 83B6
        dw      L83E8                ; 83B8
        dw      5100h                ; 83BA
        dw      L8405                ; 83BC
        dw      0h                ; 83BE
L83C0:
        cmp byte ptr ds:[0E127h],1h     ; 83C0  803E27E101
        je L83CF                        ; 83C5  7408
        call L8B8A                      ; 83C7  E8C007
        call L845A                      ; 83CA  E88D00
        jmp short L83D2                 ; 83CD  EB03
L83CF:
        call L126F                      ; 83CF  E89D8E
L83D2:
        clc                             ; 83D2  F8
        ret                             ; 83D3  C3
L83D4:
        cmp byte ptr ds:[0E127h],2h     ; 83D4  803E27E102
        je L83E3                        ; 83D9  7408
        call L8B37                      ; 83DB  E85907
        call L845A                      ; 83DE  E87900
        jmp short L83E6                 ; 83E1  EB03
L83E3:
        call L126F                      ; 83E3  E8898E
L83E6:
        clc                             ; 83E6  F8
        ret                             ; 83E7  C3
L83E8:
        push cx                         ; 83E8  51
        cmp byte ptr ds:[0E127h],1h     ; 83E9  803E27E101
        je L83FF                        ; 83EE  740F
        mov cx,5h                       ; 83F0  B90500
L83F3:
        call L8B8A                      ; 83F3  E89407
        jb L83FA                        ; 83F6  7202
        loop L83F3                      ; 83F8  E2F9
L83FA:
        call L845A                      ; 83FA  E85D00
        jmp short L8402                 ; 83FD  EB03
L83FF:
        call L126F                      ; 83FF  E86D8E
L8402:
        clc                             ; 8402  F8
        pop cx                          ; 8403  59
        ret                             ; 8404  C3
L8405:
        push cx                         ; 8405  51
        cmp byte ptr ds:[0E127h],2h     ; 8406  803E27E102
        je L841C                        ; 840B  740F
        mov cx,5h                       ; 840D  B90500
L8410:
        call L8B37                      ; 8410  E82407
        jb L8417                        ; 8413  7202
        loop L8410                      ; 8415  E2F9
L8417:
        call L845A                      ; 8417  E84000
        jmp short L841F                 ; 841A  EB03
L841C:
        call L126F                      ; 841C  E8508E
L841F:
        clc                             ; 841F  F8
        pop cx                          ; 8420  59
        ret                             ; 8421  C3
L8422:
        cmp byte ptr ds:[0E127h],1h     ; 8422  803E27E101
        je L8431                        ; 8427  7408
        call L854C                      ; 8429  E82001
        call L845A                      ; 842C  E82B00
        jmp short L8434                 ; 842F  EB03
L8431:
        call L126F                      ; 8431  E83B8E
L8434:
        clc                             ; 8434  F8
        ret                             ; 8435  C3
L8436:
        push cx                         ; 8436  51
        cmp byte ptr ds:[0E127h],2h     ; 8437  803E27E102
        je L8452                        ; 843C  7414
L843E:
        call L8B37                      ; 843E  E8F606
        jae L843E                       ; 8441  73FB
        mov cx,4h                       ; 8443  B90400
L8446:
        call L8B8A                      ; 8446  E84107
        jb L844D                        ; 8449  7202
        loop L8446                      ; 844B  E2F9
L844D:
        call L845A                      ; 844D  E80A00
        jmp short L8455                 ; 8450  EB03
L8452:
        call L126F                      ; 8452  E81A8E
L8455:
        pop cx                          ; 8455  59
        clc                             ; 8456  F8
        ret                             ; 8457  C3
L8458:
        stc                             ; 8458  F9
        ret                             ; 8459  C3
L845A:
        push ax                         ; 845A  50
        push bx                         ; 845B  53
        push cx                         ; 845C  51
        push dx                         ; 845D  52
        push di                         ; 845E  57
        push si                         ; 845F  56
        push es                         ; 8460  06
        push word ptr ds:[0E11Ch]       ; 8461  FF361CE1
        push word ptr ds:[0E125h]       ; 8465  FF3625E1
        mov al,ds:[0E127h]              ; 8469  A027E1
        push ax                         ; 846C  50
        call L1305                      ; 846D  E8958E
        mov es,word ptr ds:[8C65h]      ; 8470  8E06658C
        call L856D                      ; 8474  E8F600
        cld                             ; 8477  FC
        mov ax,720h                     ; 8478  B82007
        mov di,0DC0h                    ; 847B  BFC00D
        mov cx,50h                      ; 847E  B95000
        rep stosw                       ; 8481  F3AB
        mov di,140h                     ; 8483  BF4001
        cmp byte ptr ds:[0E127h],1h     ; 8486  803E27E101
        jne L84A4                       ; 848B  7517
        push di                         ; 848D  57
        lea si,ds:[0A7A1h]              ; 848E  8D36A1A7
        mov ah,0Ch                      ; 8492  B40C
        call L110A                      ; 8494  E8738C
        mov ax,720h                     ; 8497  B82007
        mov cx,33h                      ; 849A  B93300
        rep stosw                       ; 849D  F3AB
        pop di                          ; 849F  5F
        add di,0A0h                     ; 84A0  81C7A000
L84A4:
        mov cx,5h                       ; 84A4  B90500
L84A7:
        push cx                         ; 84A7  51
        push di                         ; 84A8  57
        mov es,word ptr ds:[8C65h]      ; 84A9  8E06658C
        mov si,word ptr ds:[0E11Ch]     ; 84AD  8B361CE1
        call L858A                      ; 84B1  E8D600
        mov ax,word ptr [si+1Ah]        ; 84B4  8B441A
        call L85B9                      ; 84B7  E8FF00
        mov ax,720h                     ; 84BA  B82007
        stosw                           ; 84BD  AB
        call L85EC                      ; 84BE  E82B01
        call L860A                      ; 84C1  E84601
        pop di                          ; 84C4  5F
        pop cx                          ; 84C5  59
        add di,280h                     ; 84C6  81C78002
        call L8B37                      ; 84CA  E86A06
        jb L84D3                        ; 84CD  7204
        loop L84A7                      ; 84CF  E2D6
        jmp short L8505                 ; 84D1  EB32
L84D3:
        cmp di,0F00h                    ; 84D3  81FF000F
        jae L8505                       ; 84D7  732C
        push di                         ; 84D9  57
        mov es,word ptr ds:[8C65h]      ; 84DA  8E06658C
        lea si,ds:[0A7BFh]              ; 84DE  8D36BFA7
        mov ah,0Ch                      ; 84E2  B40C
        call L110A                      ; 84E4  E8238C
        mov ax,720h                     ; 84E7  B82007
        mov cx,33h                      ; 84EA  B93300
        rep stosw                       ; 84ED  F3AB
        pop di                          ; 84EF  5F
        mov cx,50h                      ; 84F0  B95000
L84F3:
        add di,0A0h                     ; 84F3  81C7A000
        cmp di,0F00h                    ; 84F7  81FF000F
        jae L8505                       ; 84FB  7308
        push di                         ; 84FD  57
        push cx                         ; 84FE  51
        rep stosw                       ; 84FF  F3AB
        pop cx                          ; 8501  59
        pop di                          ; 8502  5F
        jmp short L84F3                 ; 8503  EBEE
L8505:
        call L1322                      ; 8505  E81A8E
        clc                             ; 8508  F8
        pop ax                          ; 8509  58
        mov ds:[0E127h],al              ; 850A  A227E1
        pop word ptr ds:[0E125h]        ; 850D  8F0625E1
        pop word ptr ds:[0E11Ch]        ; 8511  8F061CE1
        pop es                          ; 8515  07
        pop si                          ; 8516  5E
        pop di                          ; 8517  5F
        pop dx                          ; 8518  5A
        pop cx                          ; 8519  59
        pop bx                          ; 851A  5B
        pop ax                          ; 851B  58
        ret                             ; 851C  C3
L851D:
        push ax                         ; 851D  50
        push di                         ; 851E  57
        push si                         ; 851F  56
        call L5CED                      ; 8520  E8CAD7
        lea si,ds:[0A72Ah]              ; 8523  8D362AA7
        mov di,word ptr ds:[8C65h]      ; 8527  8B3E658C
        mov es,di                       ; 852B  8EC7
        mov di,1Eh                      ; 852D  BF1E00
        mov ah,0Fh                      ; 8530  B40F
        call L110A                      ; 8532  E8D58B
        lea si,ds:[0AC9Eh]              ; 8535  8D369EAC
        call L1043                      ; 8539  E8078B
        mov ah,70h                      ; 853C  B470
        lea si,ds:[0A774h]              ; 853E  8D3674A7
        mov di,0A0h                     ; 8542  BFA000
        call L110A                      ; 8545  E8C28B
        pop si                          ; 8548  5E
        pop di                          ; 8549  5F
        pop ax                          ; 854A  58
        ret                             ; 854B  C3
L854C:
        push di                         ; 854C  57
        mov byte ptr ds:[0E127h],1h     ; 854D  C60627E101
        mov word ptr ds:[0E125h],0h     ; 8552  C70625E10000
        lea di,ds:[0E188h]              ; 8558  8D3E88E1
        cmp byte ptr ds:[0E115h],0h     ; 855C  803E15E100
        je L8567                        ; 8561  7404
        mov di,word ptr ds:[0E118h]     ; 8563  8B3E18E1
L8567:
        mov word ptr ds:[0E11Ch],di     ; 8567  893E1CE1
        pop di                          ; 856B  5F
        ret                             ; 856C  C3
L856D:
        push ax                         ; 856D  50
        push di                         ; 856E  57
        push si                         ; 856F  56
        lea si,ds:[0E11Eh]              ; 8570  8D361EE1
        mov ax,ds:[0E125h]              ; 8574  A125E1
        call L11DB                      ; 8577  E8618C
        mov ah,70h                      ; 857A  B470
        mov di,0C0h                     ; 857C  BFC000
        lea si,ds:[0E11Eh]              ; 857F  8D361EE1
        call L110A                      ; 8583  E8848B
        pop si                          ; 8586  5E
        pop di                          ; 8587  5F
        pop ax                          ; 8588  58
        ret                             ; 8589  C3
L858A:
        push ax                         ; 858A  50
        push di                         ; 858B  57
        push si                         ; 858C  56
        call L871A                      ; 858D  E88A01
        cmp word ptr [si],0h            ; 8590  833C00
        je L85B4                        ; 8593  741F
        add di,0A0h                     ; 8595  81C7A000
        mov ax,word ptr [si]            ; 8599  8B04
        cmp ah,0FFh                     ; 859B  80FCFF
        jne L85A6                       ; 859E  7506
        lea si,ds:[0A785h]              ; 85A0  8D3685A7
        jmp short L85AA                 ; 85A4  EB04
L85A6:
        lea si,ds:[0A793h]              ; 85A6  8D3693A7
L85AA:
        mov ah,0Ah                      ; 85AA  B40A
        push ax                         ; 85AC  50
        call L110A                      ; 85AD  E85A8B
        pop ax                          ; 85B0  58
        or al,30h                       ; 85B1  0C30
        stosw                           ; 85B3  AB
L85B4:
        clc                             ; 85B4  F8
        pop si                          ; 85B5  5E
        pop di                          ; 85B6  5F
        pop ax                          ; 85B7  58
        ret                             ; 85B8  C3
L85B9:
        push ax                         ; 85B9  50
        db      86h,0E0h                                ; 85BA  xchg   al,ah
        call L11BB                      ; 85BC  E8FC8B
        mov byte ptr es:[di],ah         ; 85BF  268825
        mov byte ptr es:[di+2h],al      ; 85C2  26884502
        mov byte ptr es:[di+1h],7h      ; 85C6  26C6450107
        mov byte ptr es:[di+3h],7h      ; 85CB  26C6450307
        add di,4h                       ; 85D0  83C704
        pop ax                          ; 85D3  58
        call L11BB                      ; 85D4  E8E48B
        mov byte ptr es:[di],ah         ; 85D7  268825
        mov byte ptr es:[di+2h],al      ; 85DA  26884502
        mov byte ptr es:[di+1h],7h      ; 85DE  26C6450107
        mov byte ptr es:[di+3h],7h      ; 85E3  26C6450307
        add di,4h                       ; 85E8  83C704
        ret                             ; 85EB  C3
L85EC:
        push si                         ; 85EC  56
        push di                         ; 85ED  57
        push es                         ; 85EE  06
        mov es,word ptr [si+6h]         ; 85EF  8E4406
        mov bx,word ptr [si+1Ah]        ; 85F2  8B5C1A
        call L658C                      ; 85F5  E894DF
        pop es                          ; 85F8  07
        pop di                          ; 85F9  5F
        mov ah,7h                       ; 85FA  B407
        mov byte ptr ds:[9ED0h],0h      ; 85FC  C606D09E00
        lea si,ds:[9EB8h]               ; 8601  8D36B89E
        call L110A                      ; 8605  E8028B
        pop si                          ; 8608  5E
        ret                             ; 8609  C3
L860A:
        push di                         ; 860A  57
        call L8616                      ; 860B  E80800
        add di,6h                       ; 860E  83C706
        call L8688                      ; 8611  E87400
        pop di                          ; 8614  5F
        ret                             ; 8615  C3
L8616:
        push ax                         ; 8616  50
        push cx                         ; 8617  51
        push di                         ; 8618  57
        push si                         ; 8619  56
        push di                         ; 861A  57
        lea si,ds:[0E129h]              ; 861B  8D3629E1
        mov cx,4h                       ; 861F  B90400
        mov ah,6h                       ; 8622  B406
        cld                             ; 8624  FC
L8625:
        push cx                         ; 8625  51
        push di                         ; 8626  57
        mov cx,3h                       ; 8627  B90300
L862A:
        push cx                         ; 862A  51
        mov cx,3h                       ; 862B  B90300
L862E:
        lodsb                           ; 862E  AC
        stosw                           ; 862F  AB
        loop L862E                      ; 8630  E2FC
        pop cx                          ; 8632  59
        add di,0Ch                      ; 8633  83C70C
        loop L862A                      ; 8636  E2F2
        mov cx,2h                       ; 8638  B90200
L863B:
        push cx                         ; 863B  51
        mov cx,2h                       ; 863C  B90200
L863F:
        lodsb                           ; 863F  AC
        stosw                           ; 8640  AB
        loop L863F                      ; 8641  E2FC
        pop cx                          ; 8643  59
        add di,6h                       ; 8644  83C706
        loop L863B                      ; 8647  E2F2
        pop di                          ; 8649  5F
        pop cx                          ; 864A  59
        add di,0A0h                     ; 864B  81C7A000
        loop L8625                      ; 864F  E2D4
        pop di                          ; 8651  5F
        add di,4Ch                      ; 8652  83C74C
        push di                         ; 8655  57
        call L110A                      ; 8656  E8B18A
        mov al,30h                      ; 8659  B030
        stosw                           ; 865B  AB
        mov cx,3h                       ; 865C  B90300
L865F:
        add di,9Ch                      ; 865F  81C79C00
        add al,2h                       ; 8663  0402
        push ax                         ; 8665  50
        mov al,2Bh                      ; 8666  B02B
        stosw                           ; 8668  AB
        pop ax                          ; 8669  58
        stosw                           ; 866A  AB
        loop L865F                      ; 866B  E2F2
        pop di                          ; 866D  5F
        mov ax,720h                     ; 866E  B82007
        mov cx,3h                       ; 8671  B90300
L8674:
        add di,0A0h                     ; 8674  81C7A000
        push di                         ; 8678  57
        push cx                         ; 8679  51
        mov cx,5h                       ; 867A  B90500
        rep stosw                       ; 867D  F3AB
        pop cx                          ; 867F  59
        pop di                          ; 8680  5F
        loop L8674                      ; 8681  E2F1
        pop si                          ; 8683  5E
        pop di                          ; 8684  5F
        pop cx                          ; 8685  59
        pop ax                          ; 8686  58
        ret                             ; 8687  C3
L8688:
        push ax                         ; 8688  50
        push cx                         ; 8689  51
        push di                         ; 868A  57
        push si                         ; 868B  56
        cld                             ; 868C  FC
        push di                         ; 868D  57
        mov cx,4h                       ; 868E  B90400
L8691:
        push cx                         ; 8691  51
        push di                         ; 8692  57
        mov cx,3h                       ; 8693  B90300
L8696:
        add si,2h                       ; 8696  83C602
        mov ax,word ptr [si]            ; 8699  8B04
        call L85B9                      ; 869B  E81BFF
        add di,0Ah                      ; 869E  83C70A
        loop L8696                      ; 86A1  E2F3
        pop di                          ; 86A3  5F
        pop cx                          ; 86A4  59
        add di,0A0h                     ; 86A5  81C7A000
        loop L8691                      ; 86A9  E2E6
        pop di                          ; 86AB  5F
        push di                         ; 86AC  57
        add di,56h                      ; 86AD  83C756
        add si,2h                       ; 86B0  83C602
        mov cx,4h                       ; 86B3  B90400
L86B6:
        push di                         ; 86B6  57
        add si,2h                       ; 86B7  83C602
        mov ax,word ptr [si]            ; 86BA  8B04
        call L85B9                      ; 86BC  E8FAFE
        pop di                          ; 86BF  5F
        add di,0A0h                     ; 86C0  81C7A000
        loop L86B6                      ; 86C4  E2F0
        pop di                          ; 86C6  5F
        add di,34h                      ; 86C7  83C734
        push di                         ; 86CA  57
        add si,2h                       ; 86CB  83C602
        mov al,byte ptr [si]            ; 86CE  8A04
        mov cx,4h                       ; 86D0  B90400
L86D3:
        push di                         ; 86D3  57
        xor ah,ah                       ; 86D4  32E4
        rol al,1                        ; 86D6  D0C0
        rol ax,1                        ; 86D8  D1C0
        or ah,30h                       ; 86DA  80CC30
        mov byte ptr es:[di],ah         ; 86DD  268825
        pop di                          ; 86E0  5F
        add di,0A0h                     ; 86E1  81C7A000
        loop L86D3                      ; 86E5  E2EC
        pop di                          ; 86E7  5F
        add di,0Ah                      ; 86E8  83C70A
        mov ax,word ptr [si]            ; 86EB  8B04
        mov cx,4h                       ; 86ED  B90400
        rol ax,cl                       ; 86F0  D3C0
        db      86h,0E0h                                ; 86F2  xchg   al,ah
        mov cx,3h                       ; 86F4  B90300
L86F7:
        push di                         ; 86F7  57
        xor ah,ah                       ; 86F8  32E4
        rol ax,1                        ; 86FA  D1C0
        or ah,30h                       ; 86FC  80CC30
        mov byte ptr es:[di],ah         ; 86FF  268825
        pop di                          ; 8702  5F
        add di,0A0h                     ; 8703  81C7A000
        loop L86F7                      ; 8707  E2EE
        mov al,byte ptr [si]            ; 8709  8A04
        xor ah,ah                       ; 870B  32E4
        rol ax,1                        ; 870D  D1C0
        or ah,30h                       ; 870F  80CC30
        mov byte ptr es:[di],ah         ; 8712  268825
        pop si                          ; 8715  5E
        pop di                          ; 8716  5F
        pop cx                          ; 8717  59
        pop ax                          ; 8718  58
        ret                             ; 8719  C3
L871A:
        push ax                         ; 871A  50
        push cx                         ; 871B  51
        push di                         ; 871C  57
        mov cx,3h                       ; 871D  B90300
        mov ax,720h                     ; 8720  B82007
L8723:
        push cx                         ; 8723  51
        add di,0A0h                     ; 8724  81C7A000
        push di                         ; 8728  57
        mov cx,1Eh                      ; 8729  B91E00
        rep stosw                       ; 872C  F3AB
        pop di                          ; 872E  5F
        pop cx                          ; 872F  59
        loop L8723                      ; 8730  E2F1
        pop di                          ; 8732  5F
        pop cx                          ; 8733  59
        pop ax                          ; 8734  58
        ret                             ; 8735  C3
L8736:
        push ax                         ; 8736  50
        push bx                         ; 8737  53
        push cx                         ; 8738  51
        push dx                         ; 8739  52
        push di                         ; 873A  57
        push si                         ; 873B  56
        push es                         ; 873C  06
        mov byte ptr ds:[9CA1h],0FFh    ; 873D  C606A19CFF
        cmp word ptr ds:[0E116h],0h     ; 8742  833E16E100
        jne L875C                       ; 8747  7513
        cmp byte ptr ds:[0E115h],0h     ; 8749  803E15E100
        jne L875C                       ; 874E  750C
        mov word ptr ds:[9CA4h],si      ; 8750  8936A49C
        mov byte ptr ds:[9CA1h],0BEh    ; 8754  C606A19CBE
        jmp short L8793                 ; 8759  EB38

        db      90h                ; 875B
L875C:
        mov byte ptr ds:[0E114h],1h     ; 875C  C60614E101
        call L87E3                      ; 8761  E87F00
        call L881C                      ; 8764  E8B500
        call L5CCB                      ; 8767  E861D5
        cmp byte ptr ds:[0E128h],0h     ; 876A  803E28E100
        jne L8779                       ; 876F  7508
        call L854C                      ; 8771  E8D8FD
        mov byte ptr ds:[0E128h],1h     ; 8774  C60628E101
L8779:
        call L892B                      ; 8779  E8AF01
L877C:
        call L0EF7                      ; 877C  E87887
        lea dx,ds:[87C1h]               ; 877F  8D16C187
        call L0FB5                      ; 8783  E82F88
        jb L878E                        ; 8786  7206
        call dx                         ; 8788  FFD2
        jae L877C                       ; 878A  73F0
        jmp short L8796                 ; 878C  EB08
L878E:
        call L126F                      ; 878E  E8DE8A
        jmp short L877C                 ; 8791  EBE9
L8793:
        stc                             ; 8793  F9
        jmp short L87B4                 ; 8794  EB1E
L8796:
        mov byte ptr ds:[0E114h],0h     ; 8796  C60614E100
        call L5CDE                      ; 879B  E840D5
        call L8AD9                      ; 879E  E83803
        call L4241                      ; 87A1  E89DBA
        call L4308                      ; 87A4  E861BB
        mov ax,ds:[9F84h]               ; 87A7  A1849F
        mov ds:[9ED5h],ax               ; 87AA  A3D59E
        call L44BF                      ; 87AD  E80FBD
        call L1113                      ; 87B0  E86089
        clc                             ; 87B3  F8
L87B4:
        mov byte ptr ds:[0E114h],0h     ; 87B4  C60614E100
        pop es                          ; 87B9  07
        pop si                          ; 87BA  5E
        pop di                          ; 87BB  5F
        pop dx                          ; 87BC  5A
        pop cx                          ; 87BD  59
        pop bx                          ; 87BE  5B
        pop ax                          ; 87BF  58
        ret                             ; 87C0  C3

T87C1:
        dw      0Dh                ; 87C1
        dw      L890F                ; 87C3
        dw      L3B00                ; 87C5
        dw      L890F                ; 87C7
        dw      4700h                ; 87C9
        dw      L88D9                ; 87CB
        dw      4F00h                ; 87CD
        dw      L88ED                ; 87CF
        dw      L4800                ; 87D1
        dw      L8877                ; 87D3
        dw      L5000                ; 87D5
        dw      L888B                ; 87D7
        dw      L4900                ; 87D9
        dw      L889F                ; 87DB
        dw      5100h                ; 87DD
        dw      L88BC                ; 87DF
        dw      0h                ; 87E1
L87E3:
        push cx                         ; 87E3  51
        push di                         ; 87E4  57
        push si                         ; 87E5  56
        push es                         ; 87E6  06
        mov cx,ds                       ; 87E7  8CD9
        mov es,cx                       ; 87E9  8EC1
        lea si,ds:[9F6Ch]               ; 87EB  8D366C9F
        lea di,ds:[0E164h]              ; 87EF  8D3E64E1
        mov cx,12h                      ; 87F3  B91200
        cld                             ; 87F6  FC
        rep movsw                       ; 87F7  F3A5
        pop es                          ; 87F9  07
        pop si                          ; 87FA  5E
        pop di                          ; 87FB  5F
        pop cx                          ; 87FC  59
        ret                             ; 87FD  C3
L87FE:
        push cx                         ; 87FE  51
        push di                         ; 87FF  57
        push si                         ; 8800  56
        push es                         ; 8801  06
        mov cx,ds                       ; 8802  8CD9
        mov es,cx                       ; 8804  8EC1
        lea di,ds:[9F6Ch]               ; 8806  8D3E6C9F
        mov si,word ptr ds:[0E11Ch]     ; 880A  8B361CE1
        add si,2h                       ; 880E  83C602
        mov cx,12h                      ; 8811  B91200
        cld                             ; 8814  FC
        rep movsw                       ; 8815  F3A5
        pop es                          ; 8817  07
        pop si                          ; 8818  5E
        pop di                          ; 8819  5F
        pop cx                          ; 881A  59
        ret                             ; 881B  C3
L881C:
        push ax                         ; 881C  50
        push cx                         ; 881D  51
        push di                         ; 881E  57
        push si                         ; 881F  56
        push es                         ; 8820  06
        mov ax,ds                       ; 8821  8CD8
        mov es,ax                       ; 8823  8EC0
        lea di,ds:[0CC4Ah]              ; 8825  8D3E4ACC
        add di,32Ch                     ; 8829  81C72C03
        mov cx,25h                      ; 882D  B92500
        mov ax,0A20h                    ; 8830  B8200A
        rep stosw                       ; 8833  F3AB
        lea di,ds:[0CC4Ah]              ; 8835  8D3E4ACC
        add di,334h                     ; 8839  81C73403
        lea si,ds:[0A752h]              ; 883D  8D3652A7
        mov ah,0Fh                      ; 8841  B40F
        call L110A                      ; 8843  E8C488
        mov ah,70h                      ; 8846  B470
        lea si,ds:[0A774h]              ; 8848  8D3674A7
        lea di,ds:[0CC4Ah]              ; 884C  8D3E4ACC
        add di,3C0h                     ; 8850  81C7C003
        call L110A                      ; 8854  E8B388
        mov es,word ptr ds:[8C65h]      ; 8857  8E06658C
        mov ax,720h                     ; 885B  B82007
        mov di,0F00h                    ; 885E  BF000F
        mov cx,50h                      ; 8861  B95000
        call L12C5                      ; 8864  E85E8A
        rep stosw                       ; 8867  F3AB
        sti                             ; 8869  FB
        lea si,ds:[0AC9Eh]              ; 886A  8D369EAC
        call L1043                      ; 886E  E8D287
        pop es                          ; 8871  07
        pop si                          ; 8872  5E
        pop di                          ; 8873  5F
        pop cx                          ; 8874  59
        pop ax                          ; 8875  58
        ret                             ; 8876  C3
L8877:
        cmp byte ptr ds:[0E127h],1h     ; 8877  803E27E101
        je L8886                        ; 887C  7408
        call L8B8A                      ; 887E  E80903
        call L892B                      ; 8881  E8A700
        jmp short L8889                 ; 8884  EB03
L8886:
        call L126F                      ; 8886  E8E689
L8889:
        clc                             ; 8889  F8
        ret                             ; 888A  C3
L888B:
        cmp byte ptr ds:[0E127h],2h     ; 888B  803E27E102
        je L889A                        ; 8890  7408
        call L8B37                      ; 8892  E8A202
        call L892B                      ; 8895  E89300
        jmp short L889D                 ; 8898  EB03
L889A:
        call L126F                      ; 889A  E8D289
L889D:
        clc                             ; 889D  F8
        ret                             ; 889E  C3
L889F:
        push cx                         ; 889F  51
        cmp byte ptr ds:[0E127h],1h     ; 88A0  803E27E101
        je L88B6                        ; 88A5  740F
        mov cx,9h                       ; 88A7  B90900
L88AA:
        call L8B8A                      ; 88AA  E8DD02
        jb L88B1                        ; 88AD  7202
        loop L88AA                      ; 88AF  E2F9
L88B1:
        call L892B                      ; 88B1  E87700
        jmp short L88B9                 ; 88B4  EB03
L88B6:
        call L126F                      ; 88B6  E8B689
L88B9:
        clc                             ; 88B9  F8
        pop cx                          ; 88BA  59
        ret                             ; 88BB  C3
L88BC:
        push cx                         ; 88BC  51
        cmp byte ptr ds:[0E127h],2h     ; 88BD  803E27E102
        je L88D3                        ; 88C2  740F
        mov cx,9h                       ; 88C4  B90900
L88C7:
        call L8B37                      ; 88C7  E86D02
        jb L88CE                        ; 88CA  7202
        loop L88C7                      ; 88CC  E2F9
L88CE:
        call L892B                      ; 88CE  E85A00
        jmp short L88D6                 ; 88D1  EB03
L88D3:
        call L126F                      ; 88D3  E89989
L88D6:
        clc                             ; 88D6  F8
        pop cx                          ; 88D7  59
        ret                             ; 88D8  C3
L88D9:
        cmp byte ptr ds:[0E127h],1h     ; 88D9  803E27E101
        je L88E8                        ; 88DE  7408
        call L854C                      ; 88E0  E869FC
        call L892B                      ; 88E3  E84500
        jmp short L88EB                 ; 88E6  EB03
L88E8:
        call L126F                      ; 88E8  E88489
L88EB:
        clc                             ; 88EB  F8
        ret                             ; 88EC  C3
L88ED:
        push cx                         ; 88ED  51
        cmp byte ptr ds:[0E127h],2h     ; 88EE  803E27E102
        je L8909                        ; 88F3  7414
L88F5:
        call L8B37                      ; 88F5  E83F02
        jae L88F5                       ; 88F8  73FB
        mov cx,8h                       ; 88FA  B90800
L88FD:
        call L8B8A                      ; 88FD  E88A02
        jb L8904                        ; 8900  7202
        loop L88FD                      ; 8902  E2F9
L8904:
        call L892B                      ; 8904  E82400
        jmp short L890C                 ; 8907  EB03
L8909:
        call L126F                      ; 8909  E86389
L890C:
        pop cx                          ; 890C  59
        clc                             ; 890D  F8
        ret                             ; 890E  C3
L890F:
        push cx                         ; 890F  51
        push di                         ; 8910  57
        push si                         ; 8911  56
        push es                         ; 8912  06
        mov cx,ds                       ; 8913  8CD9
        mov es,cx                       ; 8915  8EC1
        lea di,ds:[9F6Ch]               ; 8917  8D3E6C9F
        lea si,ds:[0E164h]              ; 891B  8D3664E1
        mov cx,12h                      ; 891F  B91200
        cld                             ; 8922  FC
        rep movsw                       ; 8923  F3A5
        pop es                          ; 8925  07
        pop si                          ; 8926  5E
        pop di                          ; 8927  5F
        pop cx                          ; 8928  59
        stc                             ; 8929  F9
        ret                             ; 892A  C3
L892B:
        push ax                         ; 892B  50
        push bx                         ; 892C  53
        push cx                         ; 892D  51
        push dx                         ; 892E  52
        push di                         ; 892F  57
        push si                         ; 8930  56
        push es                         ; 8931  06
        push word ptr ds:[0E11Ch]       ; 8932  FF361CE1
        push word ptr ds:[0E125h]       ; 8936  FF3625E1
        mov al,ds:[0E127h]              ; 893A  A027E1
        push ax                         ; 893D  50
        call L87FE                      ; 893E  E8BDFE
        call L4241                      ; 8941  E8FDB8
        call L4308                      ; 8944  E8C1B9
        call L8991                      ; 8947  E84700
        pop ax                          ; 894A  58
        mov ds:[0E127h],al              ; 894B  A227E1
        pop word ptr ds:[0E125h]        ; 894E  8F0625E1
        pop word ptr ds:[0E11Ch]        ; 8952  8F061CE1
        call L8969                      ; 8956  E81000
        mov es,word ptr ds:[8C65h]      ; 8959  8E06658C
        call L1113                      ; 895D  E8B387
        clc                             ; 8960  F8
        pop es                          ; 8961  07
        pop si                          ; 8962  5E
        pop di                          ; 8963  5F
        pop dx                          ; 8964  5A
        pop cx                          ; 8965  59
        pop bx                          ; 8966  5B
        pop ax                          ; 8967  58
        ret                             ; 8968  C3
L8969:
        push ax                         ; 8969  50
        push di                         ; 896A  57
        push si                         ; 896B  56
        push es                         ; 896C  06
        lea si,ds:[0E11Eh]              ; 896D  8D361EE1
        mov ax,ds:[0E125h]              ; 8971  A125E1
        call L11DB                      ; 8974  E86488
        mov ax,ds                       ; 8977  8CD8
        mov es,ax                       ; 8979  8EC0
        mov ah,70h                      ; 897B  B470
        lea di,ds:[0CC4Ah]              ; 897D  8D3E4ACC
        add di,3E0h                     ; 8981  81C7E003
        lea si,ds:[0E11Eh]              ; 8985  8D361EE1
        call L110A                      ; 8989  E87E87
        pop es                          ; 898C  07
        pop si                          ; 898D  5E
        pop di                          ; 898E  5F
        pop ax                          ; 898F  58
        ret                             ; 8990  C3
L8991:
        push ax                         ; 8991  50
        push bx                         ; 8992  53
        push cx                         ; 8993  51
        push di                         ; 8994  57
        push si                         ; 8995  56
        push es                         ; 8996  06
        mov ax,ds                       ; 8997  8CD8
        mov es,ax                       ; 8999  8EC0
        call L8AA5                      ; 899B  E80701
        lea di,ds:[0CC4Ah]              ; 899E  8D3E4ACC
        add di,460h                     ; 89A2  81C76004
        mov cx,9h                       ; 89A6  B90900
L89A9:
        push cx                         ; 89A9  51
        push di                         ; 89AA  57
        mov si,word ptr ds:[0E11Ch]     ; 89AB  8B361CE1
        mov ax,word ptr [si+1Ah]        ; 89AF  8B441A
        call L8A8A                      ; 89B2  E8D500
        add di,2h                       ; 89B5  83C702
        call L89D2                      ; 89B8  E81700
        pop di                          ; 89BB  5F
        call L8A0D                      ; 89BC  E84E00
        pop cx                          ; 89BF  59
        add di,0A0h                     ; 89C0  81C7A000
        call L8B37                      ; 89C4  E87001
        jb L89CB                        ; 89C7  7202
        loop L89A9                      ; 89C9  E2DE
L89CB:
        pop es                          ; 89CB  07
        pop si                          ; 89CC  5E
        pop di                          ; 89CD  5F
        pop cx                          ; 89CE  59
        pop bx                          ; 89CF  5B
        pop ax                          ; 89D0  58
        ret                             ; 89D1  C3
L89D2:
        push bx                         ; 89D2  53
        push cx                         ; 89D3  51
        push di                         ; 89D4  57
        push si                         ; 89D5  56
        push es                         ; 89D6  06
        push di                         ; 89D7  57
        mov es,word ptr [si+6h]         ; 89D8  8E4406
        mov bx,word ptr [si+1Ah]        ; 89DB  8B5C1A
        push bx                         ; 89DE  53
        push es                         ; 89DF  06
        call L658C                      ; 89E0  E8A9DB
        pop es                          ; 89E3  07
        pop bx                          ; 89E4  5B
        xor ch,ch                       ; 89E5  32ED
        jcxz L89F2                      ; 89E7  E309
L89E9:
        mov al,byte ptr es:[bx]         ; 89E9  268A07
        call L8A97                      ; 89EC  E8A800
        inc bx                          ; 89EF  43
        loop L89E9                      ; 89F0  E2F7
L89F2:
        pop di                          ; 89F2  5F
        add di,1Eh                      ; 89F3  83C71E
        mov bx,ds                       ; 89F6  8CDB
        mov es,bx                       ; 89F8  8EC3
        lea si,ds:[9EB8h]               ; 89FA  8D36B89E
        mov cx,18h                      ; 89FE  B91800
        cld                             ; 8A01  FC
L8A02:
        lodsb                           ; 8A02  AC
        stosb                           ; 8A03  AA
        inc di                          ; 8A04  47
        loop L8A02                      ; 8A05  E2FB
        pop es                          ; 8A07  07
        pop si                          ; 8A08  5E
        pop di                          ; 8A09  5F
        pop cx                          ; 8A0A  59
        pop bx                          ; 8A0B  5B
        ret                             ; 8A0C  C3
L8A0D:
        push ax                         ; 8A0D  50
        push di                         ; 8A0E  57
        push si                         ; 8A0F  56
        push es                         ; 8A10  06
        mov ax,ds                       ; 8A11  8CD8
        mov es,ax                       ; 8A13  8EC0
        mov ax,word ptr [si]            ; 8A15  8B04
        cmp ax,0h                       ; 8A17  3D0000
        je L8A57                        ; 8A1A  743B
        push di                         ; 8A1C  57
        push ax                         ; 8A1D  50
        cmp ah,0FFh                     ; 8A1E  80FCFF
        jne L8A27                       ; 8A21  7504
        mov al,3Eh                      ; 8A23  B03E
        jmp short L8A29                 ; 8A25  EB02
L8A27:
        mov al,3Ch                      ; 8A27  B03C
L8A29:
        stosb                           ; 8A29  AA
        and byte ptr [di],72h           ; 8A2A  802572
        or byte ptr [di],0Ah            ; 8A2D  800D0A
        mov byte ptr [di+1h],42h        ; 8A30  C6450142
        and byte ptr [di+2h],72h        ; 8A34  80650272
        or byte ptr [di+2h],0Ah         ; 8A38  804D020A
        mov byte ptr [di+3h],52h        ; 8A3C  C6450352
        and byte ptr [di+4h],72h        ; 8A40  80650472
        or byte ptr [di+4h],0Ah         ; 8A44  804D040A
        pop ax                          ; 8A48  58
        or al,30h                       ; 8A49  0C30
        mov byte ptr [di+5h],al         ; 8A4B  884505
        and byte ptr [di+6h],72h        ; 8A4E  80650672
        or byte ptr [di+6h],0Ah         ; 8A52  804D060A
        pop di                          ; 8A56  5F
L8A57:
        cmp byte ptr ds:[0E127h],1h     ; 8A57  803E27E101
        jne L8A64                       ; 8A5C  7506
        lea si,ds:[0A770h]              ; 8A5E  8D3670A7
        jmp short L8A6F                 ; 8A62  EB0B
L8A64:
        cmp byte ptr ds:[0E127h],2h     ; 8A64  803E27E102
        jne L8A84                       ; 8A69  7519
        lea si,ds:[0A76Ch]              ; 8A6B  8D366CA7
L8A6F:
        mov cx,0Ah                      ; 8A6F  B90A00
        add di,20h                      ; 8A72  83C720
L8A75:
        lodsb                           ; 8A75  AC
        or al,al                        ; 8A76  0AC0
        je L8A84                        ; 8A78  740A
        stosb                           ; 8A7A  AA
        and byte ptr [di],74h           ; 8A7B  802574
        or byte ptr [di],0Ch            ; 8A7E  800D0C
        inc di                          ; 8A81  47
        loop L8A75                      ; 8A82  E2F1
L8A84:
        clc                             ; 8A84  F8
        pop es                          ; 8A85  07
        pop si                          ; 8A86  5E
        pop di                          ; 8A87  5F
        pop ax                          ; 8A88  58
        ret                             ; 8A89  C3
L8A8A:
        push ax                         ; 8A8A  50
        db      86h,0E0h                                ; 8A8B  xchg   al,ah
        call L8A97                      ; 8A8D  E80700
        pop ax                          ; 8A90  58
        push ax                         ; 8A91  50
        call L8A97                      ; 8A92  E80200
        pop ax                          ; 8A95  58
        ret                             ; 8A96  C3
L8A97:
        push ax                         ; 8A97  50
        call L11BB                      ; 8A98  E82087
        mov byte ptr [di],ah            ; 8A9B  8825
        mov byte ptr [di+2h],al         ; 8A9D  884502
        add di,4h                       ; 8AA0  83C704
        pop ax                          ; 8AA3  58
        ret                             ; 8AA4  C3
L8AA5:
        push ax                         ; 8AA5  50
        push cx                         ; 8AA6  51
        push di                         ; 8AA7  57
        push es                         ; 8AA8  06
        mov ax,ds                       ; 8AA9  8CD8
        mov es,ax                       ; 8AAB  8EC0
        lea di,ds:[0CC4Ah]              ; 8AAD  8D3E4ACC
        add di,460h                     ; 8AB1  81C76004
        push di                         ; 8AB5  57
        mov ax,7020h                    ; 8AB6  B82070
        mov cx,2Ch                      ; 8AB9  B92C00
        rep stosw                       ; 8ABC  F3AB
        pop di                          ; 8ABE  5F
        mov ax,720h                     ; 8ABF  B82007
        mov cx,8h                       ; 8AC2  B90800
L8AC5:
        push cx                         ; 8AC5  51
        add di,0A0h                     ; 8AC6  81C7A000
        push di                         ; 8ACA  57
        mov cx,2Ch                      ; 8ACB  B92C00
        rep stosw                       ; 8ACE  F3AB
        pop di                          ; 8AD0  5F
        pop cx                          ; 8AD1  59
        loop L8AC5                      ; 8AD2  E2F1
        pop es                          ; 8AD4  07
        pop di                          ; 8AD5  5F
        pop cx                          ; 8AD6  59
        pop ax                          ; 8AD7  58
        ret                             ; 8AD8  C3
L8AD9:
        push ax                         ; 8AD9  50
        push cx                         ; 8ADA  51
        push di                         ; 8ADB  57
        push es                         ; 8ADC  06
        mov ax,ds                       ; 8ADD  8CD8
        mov es,ax                       ; 8ADF  8EC0
        lea di,ds:[0CC4Ah]              ; 8AE1  8D3E4ACC
        add di,32Ch                     ; 8AE5  81C72C03
        mov ax,0A20h                    ; 8AE9  B8200A
        mov cx,25h                      ; 8AEC  B92500
        rep stosw                       ; 8AEF  F3AB
        lea di,ds:[0CC4Ah]              ; 8AF1  8D3E4ACC
        add di,3C0h                     ; 8AF5  81C7C003
        mov ah,7h                       ; 8AF9  B407
        mov al,0C0h                     ; 8AFB  B0C0
        stosw                           ; 8AFD  AB
        mov al,0C4h                     ; 8AFE  B0C4
        mov cx,27h                      ; 8B00  B92700
        rep stosw                       ; 8B03  F3AB
        lea di,ds:[0CC4Ah]              ; 8B05  8D3E4ACC
        add di,460h                     ; 8B09  81C76004
        mov ax,720h                     ; 8B0D  B82007
        mov cx,9h                       ; 8B10  B90900
L8B13:
        push cx                         ; 8B13  51
        push di                         ; 8B14  57
        mov cx,2Ch                      ; 8B15  B92C00
        rep stosw                       ; 8B18  F3AB
        pop di                          ; 8B1A  5F
        add di,0A0h                     ; 8B1B  81C7A000
        pop cx                          ; 8B1F  59
        loop L8B13                      ; 8B20  E2F1
        lea di,ds:[0CC4Ah]              ; 8B22  8D3E4ACC
        add di,500h                     ; 8B26  81C70005
        mov ax,7020h                    ; 8B2A  B82070
        mov cx,2Ch                      ; 8B2D  B92C00
        rep stosw                       ; 8B30  F3AB
        pop es                          ; 8B32  07
        pop di                          ; 8B33  5F
        pop cx                          ; 8B34  59
        pop ax                          ; 8B35  58
        ret                             ; 8B36  C3
L8B37:
        push ax                         ; 8B37  50
        push bx                         ; 8B38  53
        cmp byte ptr ds:[0E127h],2h     ; 8B39  803E27E102
        je L8B81                        ; 8B3E  7441
        mov ax,ds:[0E11Ch]              ; 8B40  A11CE1
        add ax,26h                      ; 8B43  052600
        lea bx,ds:[0E188h]              ; 8B46  8D1E88E1
        add bx,0ED8h                    ; 8B4A  81C3D80E
        cmp ax,bx                       ; 8B4E  3BC3
        jb L8B56                        ; 8B50  7204
        lea ax,ds:[0E188h]              ; 8B52  8D0688E1
L8B56:
        cmp ax,word ptr ds:[0E118h]     ; 8B56  3B0618E1
        je L8B81                        ; 8B5A  7425
        inc word ptr ds:[0E125h]        ; 8B5C  FF0625E1
        mov ds:[0E11Ch],ax              ; 8B60  A31CE1
        mov byte ptr ds:[0E127h],0h     ; 8B63  C60627E100
        add ax,26h                      ; 8B68  052600
        cmp ax,bx                       ; 8B6B  3BC3
        jb L8B73                        ; 8B6D  7204
        lea ax,ds:[0E188h]              ; 8B6F  8D0688E1
L8B73:
        cmp ax,word ptr ds:[0E118h]     ; 8B73  3B0618E1
        jne L8B7E                       ; 8B77  7505
        mov byte ptr ds:[0E127h],2h     ; 8B79  C60627E102
L8B7E:
        clc                             ; 8B7E  F8
        jmp short L8B87                 ; 8B7F  EB06
L8B81:
        mov byte ptr ds:[0E127h],2h     ; 8B81  C60627E102
        stc                             ; 8B86  F9
L8B87:
        pop bx                          ; 8B87  5B
        pop ax                          ; 8B88  58
        ret                             ; 8B89  C3
L8B8A:
        push ax                         ; 8B8A  50
        push bx                         ; 8B8B  53
        cmp byte ptr ds:[0E127h],1h     ; 8B8C  803E27E101
        je L8BE6                        ; 8B91  7453
        mov ax,ds:[0E11Ch]              ; 8B93  A11CE1
        sub ax,26h                      ; 8B96  2D2600
        lea bx,ds:[0E188h]              ; 8B99  8D1E88E1
        cmp ax,bx                       ; 8B9D  3BC3
        jae L8BAE                       ; 8B9F  730D
        cmp byte ptr ds:[0E115h],0h     ; 8BA1  803E15E100
        je L8BE6                        ; 8BA6  743E
        add bx,0ED8h                    ; 8BA8  81C3D80E
        mov ax,bx                       ; 8BAC  8BC3
L8BAE:
        cmp ax,word ptr ds:[0E118h]     ; 8BAE  3B0618E1
        je L8BE6                        ; 8BB2  7432
        dec word ptr ds:[0E125h]        ; 8BB4  FF0E25E1
        mov ds:[0E11Ch],ax              ; 8BB8  A31CE1
        mov byte ptr ds:[0E127h],0h     ; 8BBB  C60627E100
        sub ax,26h                      ; 8BC0  2D2600
        lea bx,ds:[0E188h]              ; 8BC3  8D1E88E1
        cmp ax,bx                       ; 8BC7  3BC3
        jae L8BD8                       ; 8BC9  730D
        cmp byte ptr ds:[0E115h],0h     ; 8BCB  803E15E100
        je L8BDE                        ; 8BD0  740C
        add bx,0ED8h                    ; 8BD2  81C3D80E
        mov ax,bx                       ; 8BD6  8BC3
L8BD8:
        cmp ax,word ptr ds:[0E118h]     ; 8BD8  3B0618E1
        jne L8BE3                       ; 8BDC  7505
L8BDE:
        mov byte ptr ds:[0E127h],1h     ; 8BDE  C60627E101
L8BE3:
        clc                             ; 8BE3  F8
        jmp short L8BEC                 ; 8BE4  EB06
L8BE6:
        mov byte ptr ds:[0E127h],1h     ; 8BE6  C60627E101
        stc                             ; 8BEB  F9
L8BEC:
        pop bx                          ; 8BEC  5B
        pop ax                          ; 8BED  58
        ret                             ; 8BEE  C3

        db      0h,0h,0h,0h,0h,0h,0h,0h,0h,0h,0h,0h,6Eh,0h,7h                ; 8BEF
        db      42 dup(0)                ; 8BFE
        db      '                                        '                ; 8C28
        db      0h                ; 8C50
        db      '     '                ; 8C51
        db      0h,0h,0h,0FEh,0h,2h,6h,5h,5h,6h,2Ch,3h,0h,0h,0h,0h                ; 8C56
        db      0B0h,0h,0h,7h,50h                ; 8C66
        db      30 dup(0)                ; 8C6B
        db      7h,50h                ; 8C89
        db      32 dup(0)                ; 8C8B
        db      '                         '                ; 8CAB
        db      0DCh,0DCh,0DCh,0DCh,0DCh,0h                ; 8CC4
        db      '                      '                ; 8CCA
        db      0DCh,0DCh,0DCh,0DCh,0h                ; 8CE0
        db      '      '                ; 8CE5
        db      0DCh,0DCh,0DCh,0DCh,20h,0DCh,0DCh                ; 8CEB
        db      '       '                ; 8CF2
        db      0DCh,0DCh,0DCh,0DCh                ; 8CF9
        db      '      '                ; 8CFD
        db      0DCh,20h,0DCh,0DCh,0DCh,0DCh,20h,0DCh,0DCh,0DCh,0DCh,0h                ; 8D03
        db      '     '                ; 8D0F
        db      0DCh,0DCh,0DCh,0DCh,20h,0DCh,0DCh,0DCh,0DCh                ; 8D14
        db      '    '                ; 8D1D
        db      0DCh,0DCh,0DCh,0DCh                ; 8D21
        db      '     '                ; 8D25
        db      0DCh,0DCh,0DCh,20h,0DCh,0DCh,0DCh,0DCh,20h,0DCh,0DCh,0DCh,0DCh,0h                ; 8D2A
        db      '    '                ; 8D38
        db      0DCh,0DCh,0DCh,0DCh,20h,0DCh,0DCh,0DCh,0DCh                ; 8D3C
        db      '    '                ; 8D45
        db      0DCh,0DCh,0DCh,0DCh                ; 8D49
        db      '    '                ; 8D4D
        db      0DCh,0DCh,0DCh,0DCh,20h,0DCh,0DCh,0DCh,0DCh,20h,0DCh,0DCh,0DCh,0DCh,0h,20h                ; 8D51
        db      20h,20h,0DCh,0DCh,0DCh,0DCh,20h,0DCh,0DCh                ; 8D61
        db      '      '                ; 8D6A
        db      0DCh,0DCh,0DCh,0DCh                ; 8D70
        db      '    '                ; 8D74
        db      0DCh,0DCh,0DCh,0DCh,20h,0DCh,0DCh,0DCh,0DCh,20h,0DCh,0DCh,0DCh,0DCh,0h,20h                ; 8D78
        db      20h,0DCh,0DCh,0DCh,0DCh                ; 8D88
        db      '         '                ; 8D8D
        db      0DCh,0DCh,0DCh,0DCh                ; 8D96
        db      '    '                ; 8D9A
        db      0DCh,0DCh,0DCh,0DCh,20h,0DCh,0DCh,0DCh,0DCh,20h,0DCh,0DCh,0DCh,0DCh,0h,20h                ; 8D9E
        db      0DCh,0DCh,0DCh,0DCh                ; 8DAE
        db      '        '                ; 8DB2
        db      0DCh,0DCh,0DCh,0DCh                ; 8DBA
        db      '     '                ; 8DBE
        db      0DCh,0DCh,0DCh,0DCh,20h,0DCh,0DCh,0DCh,0DCh,20h,0DCh,0DCh,0DCh,0DCh,0h,0DCh                ; 8DC3
        db      0DCh,0DCh,0DCh                ; 8DD3
        db      '     '                ; 8DD6
        db      0DCh,0DCh,0DCh,0DCh,0DCh                ; 8DDB
        db      '       '                ; 8DE0
        db      0DCh,0DCh,0DCh,0DCh,20h,0DCh,0DCh,0DCh,0DCh,20h,0DCh,0DCh,0DCh,0DCh,0h,0h                ; 8DE7
        db      0C9h,0CDh,0CDh,0CDh,0CDh,0CDh,0CDh,0CDh,0CDh,0CDh,0CDh,0CDh,0CDh,0CDh,0CDh,0CDh                ; 8DF7
        db      0CDh,0CDh,0CDh,0CDh,0CDh,0CDh,0CDh,0CDh,0CDh,0CDh,0CDh,0CDh,0CDh,0CDh,0CDh,0CDh                ; 8E07
        db      0CDh,0CDh,0CDh,0CDh,0CDh,0CDh,0BBh,0h,0BAh                ; 8E17
        db      '               A F D                 '                ; 8E20
        db      0BAh,0h,0BAh                ; 8E45
        db      '      Advanced Fullscreen Debug      '                ; 8E48
        db      0BAh,0h,0BAh                ; 8E6D
        db      '            Version 1.00             '                ; 8E70
        db      0BAh,0h,0BAh                ; 8E95
        db      '                                     '                ; 8E98
        db      0BAh,0h,0C8h,0CDh,0CDh,0CDh,0CDh,0CDh,0CDh,0CDh,0CDh,0CDh,0CDh,0CDh,0CDh,0CDh                ; 8EBD
        db      0CDh,0CDh,0CDh,0CDh,0CDh,0CDh,0CDh,0CDh,0CDh,0CDh,0CDh,0CDh,0CDh,0CDh,0CDh,0CDh                ; 8ECD
        db      0CDh,0CDh,0CDh,0CDh,0CDh,0CDh,0CDh,0CDh,0BCh,0h,20h,0h                ; 8EDD
        db      '  (C) Copyright H.-P. Puttkammer 1985  '                ; 8EE9
        db      0h,0h                ; 8F10
        db      'Press any key to continue'                ; 8F12
        db      3361 dup(0)                ; 8F2B
        db      '                                      '                ; 9C4C
        db      0h,0h,0h                ; 9C72
        db      '                                            '                ; 9C75
        db      0FFh,68h,4h,0h,0h,0h,0h,0h                ; 9CA1
        db      '                                                            '                ; 9CA9
        db      '                                                            '                ; 9CE5
        db      '                                                            '                ; 9D21
        db      '                                          '                ; 9D5D
        db      0h,0h,4Bh,58h                ; 9D87
        db      128 dup(0)                ; 9D8B
        db      'AFD.SET'                ; 9E0B
        db      0h                ; 9E12
        db      '                                     '                ; 9E13
        db      110 dup(0)                ; 9E38
        db      5h                ; 9EA6
        db      17 dup(0)                ; 9EA7
        db      '                            '                ; 9EB8
        db      0h,0h,1h                ; 9ED4
        db      '                         '                ; 9ED7
        db      39 dup(0)                ; 9EF0
        db      4h,3h,3Ah,3Ah,3Ah,4h,3h,3h,1h,4h,2h,2h,2h,3Ah,0Fh,0Fh                ; 9F17
        db      104 dup(0)                ; 9F27
        db      2h                ; 9F8F
        db      75 dup(0)                ; 9F90
        db      0Ah,0Ah,0Ah,0Ah,7h,0Ah,0Ah,0Ah,0Ah,7h,7h,0Ah,0Ah,0Ah,0Ah,0Ah                ; 9FDB
        db      0Ah,0Ah,0Ah,0Ah,0Ah,0Ah,0Ah,0Ah,0Ah,0Ah,0Ah,0Ah,0Ah,0Ah,0Ah,0Ah                ; 9FEB
        db      0Ah,0Ah,0Ah,0Ah,0Ah,0Ah,0Ah,0Ah,0Ah,0Ah,0Ah,0Ah,0Ah,0Ah,0Ah,7h                ; 9FFB
        db      7h,0Ah,0Ah,0Ah,0Ah,0Ah,7h,7h,7h,7h,7h,7h,7h,7h,7h,0Ah                ; A00B
        db      0Ah,0Ah,0Ah,0Ah,0Ah,0Ah,0Ah,0Ah,0Ah,0Ah,0Ah,5h,0EAh,1h,8h,0h                ; A01B
        db      0h                ; A02B
        db      'COUNT'                ; A02C
        db      0h                ; A031
        db      'STOP'                ; A032
        db      0h,52h,53h,54h,0h                ; A036
        db      'TRACE'                ; A03B
        db      0h,0h,0h,0h,0h,0h,0h,0h,0h,62h,70h,0h,0h,0h,0h,0h                ; A040
        db      0h,0h,0h                ; A050
        db      '  CS:0     ....................................      0      '                ; A053
        db      '0                CS:0     ..................................'                ; A08F
        db      '..      0      0                CS:0     ...................'                ; A0CB
        db      '.................      0      0                CS:0     ....'                ; A107
        db      '................................      0      0              '                ; A143
        db      '  CS:0     ....................................      0      '                ; A17F
        db      '0                CS:0     ..................................'                ; A1BB
        db      '..      0      0                CS:0     ...................'                ; A1F7
        db      '.................      0      0                CS:0     ....'                ; A233
        db      '................................      0      0              '                ; A26F
        db      865 dup(0)                ; A2AB
        db      '1  Step  '                ; A60C
        db      0h                ; A615
        db      '2StepProc'                ; A616
        db      0h                ; A61F
        db      '3Retrieve'                ; A620
        db      0h                ; A629
        db      '4  Help  '                ; A62A
        db      0h                ; A633
        db      '5Set BRK '                ; A634
        db      0h                ; A63D
        db      '6     '                ; A63E
        db      0h                ; A644
        db      '7 up '                ; A645
        db      0h                ; A64A
        db      '8 dn '                ; A64B
        db      0h                ; A650
        db      '9 le '                ; A651
        db      0h                ; A656
        db      '0 ri '                ; A657
        db      0h                ; A65C
        db      'TogSc'                ; A65D
        db      0h                ; A662
        db      'MODE'                ; A663
        db      0h                ; A667
        db      'MONOCHROM'                ; A668
        db      0h                ; A671
        db      'COLOR'                ; A672
        db      0h                ; A677
        db      'ALTERNATE'                ; A678
        db      0h                ; A681
        db      'Application : '                ; A682
        db      0h                ; A690
        db      'BEEP'                ; A691
        db      0h                ; A695
        db      'is ON'                ; A696
        db      0h                ; A69B
        db      'is OFF'                ; A69C
        db      0h                ; A6A2
        db      ' B R E A K P O I N T   E N T R Y   M E N U '                ; A6A3
        db      0h                ; A6CE
        db      'BR#  Break ADR  Condition                             Count '                ; A6CF
        db      ' Occur  Action      '                ; A70B
        db      0h,54h,0Ah,72h,0Ah,61h,0Ah,63h,0Ah,65h,0Ah                ; A71F
        db      'T R A C E   B U F F E R   D I S P L A Y'                ; A72A
        db      0h                ; A751
        db      'Trace data display active'                ; A752
        db      0h,45h,6Eh,64h,0h,54h,6Fh,70h,0h                ; A76B
        db      ' Buffer Offset :'                ; A774
        db      0h                ; A784
        db      'Started by BR'                ; A785
        db      0h                ; A792
        db      'Stopped by BR'                ; A793
        db      0h                ; A7A0
        db      '***  Start of TRACE data  ***'                ; A7A1
        db      0h                ; A7BE
        db      '****  End of TRACE data  ****'                ; A7BF
        db      0h                ; A7DC
        db      '*** Resident Mode ***'                ; A7DD
        db      0h,0BAh                ; A7F2
        db      ' Disassembler window address > '                ; A7F4
        db      0h                ; A813
        db      'Assembler Mode (Exit: Ctrl-Home)'                ; A814
        db      0h,0Ah,0Dh                ; A834
        db      'DOS Version below 2.0 not supported'                ; A837
        db      0Ah,0Dh                ; A85A
        db      '$AFD is made resident'                ; A85C
        db      0h                ; A871
        db      'activate with ',27h,'Ctrl-Esc',27h,' or NMI'                ; A872
        db      0h                ; A891
        db      '>> AFD  print out'                ; A892
        db      0h                ; A8A3
        db      'Breakpoint address. Must be set to the begin of an instructi'                ; A8A4
        db      'on'                ; A8E0
        db      0h                ; A8E2
        db      '{Segment:}Offset . Segment may be any segment register or va'                ; A8E3
        db      'lue.'                ; A91F
        db      0h                ; A923
        db      'If empty, the condition will be checked on every BREAK.'                ; A924
        db      0h                ; A95B
        db      'Condition to be checked when BREAK occurs. All conditions ar'                ; A95C
        db      'e ANDed.'                ; A998
        db      0h                ; A9A0
        db      'REG=value, [REG]=value, OFFSET=value, BRn. All addr. may be '                ; A9A1
        db      'prefixed'                ; A9DD
        db      0h                ; A9E5
        db      'by a segment register. BRn is true, when the referred OCCUR='                ; A9E6
        db      'COUNT.'                ; AA22
        db      0h                ; AA28
        db      'Value is a up to 4 digit hex number, with ',27h,'x',27h,' for don',27h,'t care'                ; AA29
        db      '.'                ; AA65
        db      0h                ; AA66
        db      'Dec. number of occurrences before action is performed. ',27h,'0',27h,' d'                ; AA67
        db      'isables BR'                ; AAA3
        db      0h                ; AAAD
        db      'Decimal number of actual occurrences after last ',27h,'Go',27h,' command'                ; AAAE
        db      '.'                ; AAEA
        db      0h                ; AAEB
        db      'Action to be done when break condition is true. T{RACE} ON {'                ; AAEC
        db      'NI} or OFF'                ; AB28
        db      0h                ; AB32
        db      'to trace the program execution. NI disables trace of INT rou'                ; AB33
        db      'tines.'                ; AB6F
        db      0h                ; AB75
        db      'C{OUNT}, S{TOP}, R{ST}n,m... With ',27h,'RST',27h,' the OCCUR of BRn is '                ; AB76
        db      'reset to 0'                ; ABB2
        db      0h                ; ABBC
        db      'Press any key to resume breakpoint editing'                ; ABBD
        db      0h                ; ABE7
        db      'F8 or empty entry to resume breakpoint editing'                ; ABE8
        db      0h                ; AC16
        db      'Break ADR'                ; AC17
        db      0h,0h,0h                ; AC20
        db      'Condition'                ; AC23
        db      0h,0h,0h,0h                ; AC2C
        db      'Count'                ; AC30
        db      0h                ; AC35
        db      'Occur'                ; AC36
        db      0h                ; AC3B
        db      'Action'                ; AC3C
        db      0h,0h,0h                ; AC42
        db      '1View Trace'                ; AC45
        db      0h                ; AC50
        db      '3Read Setup'                ; AC51
        db      0h                ; AC5C
        db      '4   Help   '                ; AC5D
        db      0h                ; AC68
        db      '5Main Menu '                ; AC69
        db      0h                ; AC74
        db      '7Save Setup'                ; AC75
        db      0h                ; AC80
        db      '8Disas.Window'                ; AC81
        db      0h                ; AC8E
        db      '9Clear'                ; AC8F
        db      0h,20h,0h,20h,0h,20h,0h,20h,0h                ; AC95
        db      '    Use cursor keys to scroll data up and down   '                ; AC9E
        db      0h                ; ACCF
        db      '    F1 or ',27h                ; ACD0
        db      11h,0C4h,0D9h                ; ACDB
        db      27h,' to return   '                ; ACDE
        db      0h,20h,0h,20h,0h,20h,0h,20h,0h,20h,0h,20h,0h,20h,0h,20h                ; ACEC
        db      0h,82h                ; ACFC
        db      'Syntax Error'                ; ACFE
        db      0h,83h                ; AD0A
        db      'End of input field'                ; AD0C
        db      0h,84h                ; AD1E
        db      'Can',27h,'t disassemble backward. May be DATA'                ; AD20
        db      0h,85h                ; AD47
        db      'Unsupported key'                ; AD49
        db      0h,86h                ; AD58
        db      'Extra characters in line'                ; AD5A
        db      0h,87h                ; AD72
        db      'Adapter not installed'                ; AD74
        db      0h,88h                ; AD89
        db      'Adapter reset to 80x25 mode'                ; AD8B
        db      0h,89h                ; ADA6
        db      'Divide error'                ; ADA8
        db      0h,8Ah                ; ADB4
        db      'Display MODE changed by application'                ; ADB6
        db      0h,8Bh                ; ADD9
        db      'User switched to monochrome screen'                ; ADDB
        db      0h,8Ch                ; ADFD
        db      'Must be Segment register or HEX value'                ; ADFF
        db      0h,8Dh                ; AE24
        db      'Offset must be specified'                ; AE26
        db      0h,8Eh                ; AE3E
        db      'Breakpoint not in RAM'                ; AE40
        db      0h,8Fh                ; AE55
        db      'Code changed at BR :          '                ; AE57
        db      0h,90h                ; AE75
        db      'Decimal digit expected'                ; AE77
        db      0h,91h                ; AE8D
        db      'Count value must be in decimal'                ; AE8F
        db      0h,92h                ; AEAD
        db      'Must be in the range of 0 - 65535'                ; AEAF
        db      0h,93h                ; AED0
        db      'Divide by zero'                ; AED2
        db      0h,94h                ; AEE0
        db      'Repeater missing'                ; AEE2
        db      0h,95h                ; AEF2
        db      'Not enough records in trace buffer'                ; AEF4
        db      0h,96h                ; AF16
        db      'BR number missing'                ; AF18
        db      0h,97h                ; AF29
        db      'Invalid Breakpoint number'                ; AF2B
        db      0h,98h                ; AF44
        db      'Too many conditions'                ; AF46
        db      0h,99h                ; AF59
        db      'Compare sign missing'                ; AF5B
        db      0h,9Ah                ; AF6F
        db      'Invalid compare sign'                ; AF71
        db      0h,9Bh                ; AF85
        db      'Second operand missing'                ; AF87
        db      0h,9Ch                ; AF9D
        db      27h,']',27h,' expected'                ; AF9F
        db      0h,9Dh                ; AFAB
        db      'Error in immediate value'                ; AFAD
        db      0h,9Eh                ; AFC5
        db      'Type mismatch. Both operands must be BYTE or WORD'                ; AFC7
        db      0h,9Fh                ; AFF8
        db      'Must be Segment register'                ; AFFA
        db      0h,0A0h                ; B012
        db      'Offset missing'                ; B014
        db      0h,0A1h                ; B022
        db      'May not be a Segment register'                ; B024
        db      0h,0A2h                ; B041
        db      'Byte register not allowed'                ; B043
        db      0h,0A3h                ; B05C
        db      'Must be a HEX value'                ; B05E
        db      0h,0A4h                ; B071
        db      'Value missing'                ; B073
        db      0h,0A6h                ; B080
        db      'Invalid register'                ; B082
        db      0h,0A7h                ; B092
        db      'No immediate value as first operand'                ; B094
        db      0h,0A8h                ; B0B7
        db      'MASK or ',27h,'+',27h,',',27h,'-',27h,' not with immediate value'                ; B0B9
        db      0h,0A9h                ; B0E1
        db      'No RAM at top of stack (SS:SP-2)'                ; B0E3
        db      0h,0AAh                ; B103
        db      'Breakpoint BR0 not in RAM'                ; B105
        db      0h,0ABh                ; B11E
        db      '*** E X E C U T I N G ***'                ; B120
        db      0h,0ACh                ; B139
        db      'Stopped at BRn '                ; B13B
        db      0h,0ADh                ; B14A
        db      'QUIT not allowed. AFD is not top process. Use ',27h,'G',27h,'-Command '                ; B14C
        db      0h,0AEh                ; B186
        db      'Already resident, Use ',27h,'G',27h,'-Command'                ; B188
        db      0h,0AFh                ; B1A9
        db      'Can not be reached'                ; B1AB
        db      0h,0B0h                ; B1BD
        db      'Unknown mnemonic'                ; B1BF
        db      0h,0B1h                ; B1CF
        db      'Unsupported operand'                ; B1D1
        db      0h,0B2h                ; B1E4
        db      'Invalid operand type or size'                ; B1E6
        db      0h,0B3h                ; B202
        db      'Operand missing'                ; B204
        db      0h,0B4h                ; B213
        db      'Twice Specified'                ; B215
        db      0h,0B5h                ; B224
        db      'Use ',27h,'C',27h,'ount, ',27h,'S',27h,'top, ',27h,'R',27h,'st n,m,..., ',27h,'T',27h,'race, or blank for no'                ; B226
        db      ' action'                ; B262
        db      0h,0B6h                ; B269
        db      'Breakpoint number for Restart missing'                ; B26B
        db      0h,0B8h                ; B290
        db      27h,'ON',27h,' or ',27h,'OFF',27h,' expected'                ; B292
        db      0h,0B9h                ; B2A8
        db      27h,'NI',27h,' expected. (Disable trace of INT-routines)'                ; B2AA
        db      0h,0BAh                ; B2D8
        db      'All bytes equal'                ; B2DA
        db      0h,0BBh                ; B2E9
        db      'Mismatch, see M1 and M2'                ; B2EB
        db      0h,0BCh                ; B302
        db      'All bytes copied'                ; B304
        db      0h,0BDh                ; B314
        db      'Destination not in RAM'                ; B316
        db      0h,0BEh                ; B32C
        db      'No TRACE records'                ; B32E
        db      0h,0BFh                ; B33E
        db      'Code must be in RAM'                ; B340
        db      0h,0C0h                ; B353
        db      'Address missing'                ; B355
        db      0h,0C1h                ; B364
        db      'Invalid address'                ; B366
        db      0h,0C2h                ; B375
        db      'BREAK address missing'                ; B377
        db      0h,0C3h                ; B38C
        db      'Invalid Segment Register or Value'                ; B38E
        db      0h,0C4h                ; B3AF
        db      'Length missing'                ; B3B1
        db      0h,0C5h                ; B3BF
        db      'Buffer empty'                ; B3C1
        db      0h,0C6h                ; B3CD
        db      'Buffer full. Recording stopped'                ; B3CF
        db      0h,0C7h                ; B3ED
        db      'Invalid file header'                ; B3EF
        db      0h,0C8h                ; B402
        db      'Write protected diskette'                ; B404
        db      0h,0C9h                ; B41C
        db      'Unknown unit'                ; B41E
        db      0h,0CAh                ; B42A
        db      'Drive not ready'                ; B42C
        db      0h,0CCh                ; B43B
        db      'Data error'                ; B43D
        db      0h,0CEh                ; B447
        db      'Seek error'                ; B449
        db      0h,0CFh                ; B453
        db      'Unknown media type'                ; B455
        db      0h,0D0h                ; B467
        db      'Sector not found'                ; B469
        db      0h,0D2h                ; B479
        db      'Write fault'                ; B47B
        db      0h,0D3h                ; B486
        db      'Read fault'                ; B488
        db      0h,0D4h                ; B492
        db      'General disk failure'                ; B494
        db      0h,0D5h                ; B4A8
        db      'Path not found'                ; B4AA
        db      0h,0D6h                ; B4B8
        db      'Too many open files'                ; B4BA
        db      0h,0D7h                ; B4CD
        db      'Access denied'                ; B4CF
        db      0h,0D8h                ; B4DC
        db      'Invalid drive'                ; B4DE
        db      0h,0D9h                ; B4EB
        db      'Printer not ready'                ; B4ED
        db      0h,0DAh                ; B4FE
        db      'Program load not allowed in resident mode'                ; B500
        db      0h,0DBh                ; B529
        db      'File name missing'                ; B52B
        db      0h,0DCh                ; B53C
        db      'Invalid file name'                ; B53E
        db      0h,0DDh                ; B54F
        db      'File not found'                ; B551
        db      0h,0DEh                ; B55F
        db      'Empty file'                ; B561
        db      0h,0DFh                ; B56B
        db      'Disk read error'                ; B56D
        db      0h,0E0h                ; B57C
        db      'Wrong .EXE record size'                ; B57E
        db      0h,0E1h                ; B594
        db      'Disk is full'                ; B596
        db      0h,0E2h                ; B5A2
        db      'Relocation error'                ; B5A4
        db      0h,0E3h                ; B5B4
        db      'HIGH loading not supported'                ; B5B6
        db      0h,0E4h                ; B5D0
        db      '286 exception Interrupt'                ; B5D2
        db      0h,0E5h                ; B5E9
        db      'Writing'                ; B5EB
        db      0h,0E6h                ; B5F2
        db      'Reading'                ; B5F4
        db      0h,0E7h                ; B5FB
        db      'Printing. Abort with ',27h,'Esc',27h,'-key'                ; B5FD
        db      0h,0E8h                ; B61B
        db      'Filling. Abort with any key'                ; B61D
        db      0h,0E9h                ; B638
        db      'Searching. Abort with any key'                ; B63A
        db      0h,0EAh                ; B657
        db      'Not found'                ; B659
        db      0h,0EBh                ; B662
        db      'Must be WORD register'                ; B664
        db      0h,0ECh                ; B679
        db      27h,':',27h,' expected for Segment'                ; B67B
        db      0h,0EDh                ; B693
        db      'Type mismatch. Must be ',27h,'0',27h,' or ',27h,'1',27h                ; B695
        db      0h,0EEh                ; B6B6
        db      27h,',',27h,' missing'                ; B6B8
        db      0h,0EFh                ; B6C3
        db      'Patch location not in RAM'                ; B6C5
        db      0h,0F0h                ; B6DE
        db      'Type mismatch. Must be byte'                ; B6E0
        db      0h,0F1h                ; B6FB
        db      27h,'=',27h,' Sign expected'                ; B6FD
        db      0h,0F2h                ; B70E
        db      'Register name expected'                ; B710
        db      0h,0F3h                ; B726
        db      'Invalid value or register'                ; B728
        db      0h,0F4h                ; B741
        db      'No value specified'                ; B743
        db      0h,0F5h                ; B755
        db      'Window number missing'                ; B757
        db      0h,0F6h                ; B76C
        db      'Invalid window number ! Enter ',27h,'1',27h,' or ',27h,'2',27h                ; B76E
        db      0h,0F7h                ; B796
        db      'No address specified'                ; B798
        db      0h,0F8h                ; B7AC
        db      'Output value missing'                ; B7AE
        db      0h,0F9h                ; B7C2
        db      'Press any key to continue'                ; B7C4
        db      0h,0FAh                ; B7DD
        db      'Invalid I/O address'                ; B7DF
        db      0h,0FBh                ; B7F2
        db      'Program terminated normally'                ; B7F4
        db      0h,0FCh                ; B80F
        db      'To return to DOS enter ',27h,'QUIT',27h                ; B811
        db      0h,0FDh                ; B82E
        db      'Unsupported function key'                ; B830
        db      0h,0FEh                ; B848
        db      'Unknown command'                ; B84A
        db      0h,0h,0h                ; B859
        db      'H E L P    M E N U   1'                ; B85C
        db      0h                ; B872
        db      'PRESS ',27h,'Space Bar',27h,' for next page, or page number 1 ... 4'                ; B873
        db      0h                ; B8AA
        db      'F4  or '                ; B8AB
        db      11h,0C4h,0D9h                ; B8B2
        db      ' to return'                ; B8B5
        db      0h                ; B8BF
        db      'L fspec {param.}{,addr}'                ; B8C0
        db      0h,0h,0h                ; B8D7
        db      'W fspec,addr,length'                ; B8DA
        db      0h,0h                ; B8ED
        db      '{R} reg=value'                ; B8EF
        db      0h,0h,0h                ; B8FC
        db      'D addr'                ; B8FF
        db      0h,0h,0h                ; B905
        db      'M n addr'                ; B908
        db      0h                ; B910
        db      '    [reg]'                ; B911
        db      0h,0h,0h                ; B91A
        db      'G {start ad.}{,break ad.}'                ; B91D
        db      0h,0h,0h,0h                ; B936
        db      'QUIT  {R{ESIDENT}}'                ; B93A
        db      0h,0h,0h                ; B94C
        db      'A {addr}'                ; B94F
        db      0h,0h,0h,0h                ; B957
        db      'P addr,string'                ; B95B
        db      0h                ; B968
        db      'F addr,repeater,string'                ; B969
        db      0h,0h,0h                ; B97F
        db      'S {{addr},string}'                ; B982
        db      0h,0h,0h,0h                ; B993
        db      'C addr,addr,length'                ; B997
        db      0h,0h,0h                ; B9A9
        db      'CO s-addr,d-addr,length'                ; B9AC
        db      0h,0h                ; B9C3
        db      'I addr'                ; B9C5
        db      0h,0h                ; B9CB
        db      'O addr,value'                ; B9CD
        db      0h,0h,0h                ; B9D9
        db      'T{B}'                ; B9DC
        db      0h,0h,0h                ; B9E0
        db      'BW fspec'                ; B9E3
        db      0h                ; B9EB
        db      'BL fspec'                ; B9EC
        db      0h                ; B9F4
        db      'PH addr,length{,fspec}'                ; B9F5
        db      0h,0h                ; BA0B
        db      'PD addr,length{,fspec}'                ; BA0D
        db      0h,0h                ; BA23
        db      'PT {start,length{,fspec}}'                ; BA25
        db      0h,0h,0h,0h                ; BA3E
        db      '286 ON'                ; BA42
        db      0h                ; BA48
        db      '    OFF'                ; BA49
        db      0h                ; BA50
        db      'MO{DE} M{ONO}'                ; BA51
        db      0h                ; BA5E
        db      '       C{OLOR}'                ; BA5F
        db      0h                ; BA6D
        db      '       A{LTERN} ON'                ; BA6E
        db      0h                ; BA80
        db      '                OFF'                ; BA81
        db      0h,0h                ; BA94
        db      'BE{EP} ON'                ; BA96
        db      0h                ; BA9F
        db      '       OFF'                ; BAA0
        db      0h,0h,58h,54h,0h,0h,0h                ; BAAA
        db      'XX {fspec}'                ; BAB1
        db      0h,0h                ; BABB
        db      'XW fspec'                ; BABD
        db      0h                ; BAC5
        db      'XL fspec'                ; BAC6
        db      0h                ; BACE
        db      '- - - - - - - - - - - - - - - - - - - - - - - - - - - - - - '                ; BACF
        db      '- - - - - - - - - - '                ; BB0B
        db      0h                ; BB1F
        db      '                  fspec'                ; BB20
        db      0h,0h                ; BB37
        db      '                  addr'                ; BB39
        db      0h,0h,0h                ; BB4F
        db      '                  reg'                ; BB52
        db      0h,0h                ; BB67
        db      '                  value'                ; BB69
        db      0h,0h,0h,0h                ; BB80
        db      '                  string'                ; BB84
        db      0h,0h,0h,0h                ; BB9C
        db      'Load file into memory. With ',27h,'addr',27h,' the destination may'                ; BBA0
        db      0h                ; BBD6
        db      'be specified. Default is CS:0100. The number of loaded'                ; BBD7
        db      0h                ; BC0D
        db      'bytes is shown in BX,CX when the function is completed.'                ; BC0E
        db      0h                ; BC45
        db      'Write data to file. The addr segment default is DS. The'                ; BC46
        db      0h                ; BC7D
        db      27h,'length',27h,' specifies the number of bytes with 4 digit HEX'                ; BC7E
        db      0h                ; BCB5
        db      'Set register. With FL=value the flag register is set as'                ; BCB6
        db      0h                ; BCED
        db      'a 16 bit register. To access the flag bits separately,'                ; BCEE
        db      0h                ; BD24
        db      'use these names : OF,DF,IF,SF,ZF,AF,PF,CF.'                ; BD25
        db      0h                ; BD4F
        db      'Display code. The start address of the disassembled'                ; BD50
        db      0h                ; BD83
        db      'area is set to addr. The default Segment is CS. CS:n'                ; BD84
        db      0h                ; BDB8
        db      'specifies the CS of the last executed instruction.'                ; BDB9
        db      0h                ; BDEB
        db      'Display memory window (n=1 or n=2). Default Segment is'                ; BDEC
        db      0h                ; BE22
        db      'as displayed on the window. FS may be used to have a'                ; BE23
        db      0h                ; BE57
        db      'fix memory display. For indirect addressing, the'                ; BE58
        db      0h                ; BE88
        db      'contents of any reg. may be used as addr (e.g. [SI]).'                ; BE89
        db      0h                ; BEBE
        db      'Execute program from the current location or from the'                ; BEBF
        db      0h                ; BEF4
        db      'start addr. One additional breakpoint may be set. The'                ; BEF5
        db      0h                ; BF2A
        db      'default segment for the break addr is the current CS.'                ; BF2B
        db      0h                ; BF60
        db      'The running program can be stopped with Ctrl-Esc.'                ; BF61
        db      0h                ; BF92
        db      'Quit and return to DOS. Option ',27h,'R',27h,' makes AFD resident.'                ; BF93
        db      0h                ; BFC9
        db      'If resident, AFD can be invoked by Ctrl-Esc or NMI.'                ; BFCA
        db      0h                ; BFFD
        db      'Enter Assembler mode. If no address is specified, it'                ; BFFE
        db      0h                ; C032
        db      'starts at the current instruction. With ',27h,'Enter',27h,' the'                ; C033
        db      0h                ; C066
        db      'instruction is assembled. The cursor control keys'                ; C067
        db      0h                ; C098
        db      'can be used to scroll the code area up and down.'                ; C099
        db      0h                ; C0C9
        db      'Patch memory. The addr segment default is CS.'                ; C0CA
        db      0h                ; C0F7
        db      'Fill memory with the specified string. The address'                ; C0F8
        db      0h                ; C12A
        db      'segment defaults to DS. The repeater defines how many'                ; C12B
        db      0h                ; C160
        db      'times the string has to be filled into memory.'                ; C161
        db      0h                ; C18F
        db      'Search for data in memory. If no addr. is specified,'                ; C190
        db      0h                ; C1C4
        db      'searching starts at CS:0. CS is default segment. When'                ; C1C5
        db      0h                ; C1FA
        db      'the data are found M2 will display this area using HS.'                ; C1FB
        db      0h                ; C231
        db      'S-command with no parameters starts a repeat search.'                ; C232
        db      0h                ; C266
        db      'Compare two areas of memory. If there is a mismatch'                ; C267
        db      0h                ; C29A
        db      'M1 will display the area addressed by first parameter'                ; C29B
        db      0h                ; C2D0
        db      'and M2 the area of the second parameter .(Default DS:)'                ; C2D1
        db      0h                ; C307
        db      'Copy data from area addressed by first parameter to'                ; C308
        db      0h                ; C33B
        db      'area of second parameter. (Default segment DS:)'                ; C33C
        db      0h                ; C36B
        db      'Input and display data from I/O port. addr may be any'                ; C36C
        db      0h                ; C3A1
        db      '8 bit or 16 bit addr or register content.'                ; C3A2
        db      0h                ; C3CB
        db      'Output value to I/O port. If value is a word, a word'                ; C3CC
        db      0h                ; C400
        db      'operation will be performed.'                ; C401
        db      0h                ; C41D
        db      'Display TRACE buffer. If ',27h,'B',27h,' is not entered, the TRACE'                ; C41E
        db      0h                ; C454
        db      'buffer contents is displayed on the main screen.  With'                ; C455
        db      0h                ; C48B
        db      27h,'B',27h,' a separate display format is selected.'                ; C48C
        db      0h                ; C4B6
        db      'Write breakpoint setting to file.'                ; C4B7
        db      0h                ; C4D8
        db      'Load breakpoint setting from file.'                ; C4D9
        db      0h                ; C4FB
        db      'Print HEX and ASCII data. Default segment is DS. Length'                ; C4FC
        db      0h                ; C533
        db      'specifies number of bytes. Default output to printer.'                ; C534
        db      0h                ; C569
        db      'Print disassembled code. Default segment is CS. Length'                ; C56A
        db      0h                ; C5A0
        db      'specifies number of instructions.'                ; C5A1
        db      0h                ; C5C2
        db      'Print trace buffer contents. Start defines the offset'                ; C5C3
        db      0h                ; C5F8
        db      'to the first instruction to be printed. The number of'                ; C5F9
        db      0h                ; C62E
        db      'printed instructions is determined by the length or the'                ; C62F
        db      0h                ; C666
        db      'actual number of recorded instructions. Default : all.'                ; C667
        db      0h                ; C69D
        db      'Switch disassembler and assembler on/off for I80286'                ; C69E
        db      0h                ; C6D1
        db      'instructions. Switch is preset by used PC type (PC/AT).'                ; C6D2
        db      0h                ; C709
        db      'Set screen mode. ',27h,'M',27h,' to use monochrome adapter, ',27h,'C',27h,' to'                ; C70A
        db      0h                ; C740
        db      'use color adapter. With ',27h,'A ON',27h,',application display data'                ; C741
        db      0h                ; C778
        db      'are routed to a ',27h,'shadow-screen',27h,' during execution. F6'                ; C779
        db      0h                ; C7AD
        db      'toggles between the shadow and the main screen. Without'                ; C7AE
        db      0h                ; C7E5
        db      'parameters the application screen setting will be shown'                ; C7E6
        db      0h                ; C81D
        db      'Switch beeper ON or OFF'                ; C81E
        db      0h                ; C835
        db      'Start TEACH mode. All keystrokes are stored in a buffer'                ; C836
        db      0h                ; C86D
        db      'and may be saved to a file or executed. TEACH mode is'                ; C86E
        db      0h                ; C8A3
        db      'terminated when the buffer is full or by Ctrl-Break.'                ; C8A4
        db      0h                ; C8D8
        db      'Execute recorded keystrokes. If filespec is specified,'                ; C8D9
        db      0h                ; C90F
        db      'the data are read from the file and executed.'                ; C910
        db      0h                ; C93D
        db      'Write recorded keystrokes to file.'                ; C93E
        db      0h                ; C960
        db      'Load keyboard buffer with data from file.'                ; C961
        db      0h                ; C98A
        db      ' - - - - - - - - - - - - - - - - - - - - - - - - - - - '                ; C98B
        db      0h                ; C9C2
        db      'DOS file specification. For ',27h,'L',27h,' command the file'                ; C9C3
        db      0h                ; C9F3
        db      'extension defaults to ',27h,'.EXE',27h                ; C9F4
        db      0h                ; CA10
        db      'Is specified with {seg:}offset. If seg is not specified'                ; CA11
        db      0h                ; CA48
        db      'the default is used. ',27h,'offset',27h,' may be any value.'                ; CA49
        db      0h                ; CA78
        db      'e.g. DS:SI+BX-123   or  *  (*=next instruction pointer)'                ; CA79
        db      0h                ; CAB0
        db      'Is any byte or word register as shown on the main'                ; CAB1
        db      0h                ; CAE2
        db      'screen. e.g. AX or BL or SI   ...'                ; CAE3
        db      0h                ; CB04
        db      'Is the content of any register or HEX byte or word. ',27h,'*',27h                ; CB05
        db      0h                ; CB3C
        db      'is replaced by content of IP. Decimal value with %123.'                ; CB3D
        db      0h                ; CB73
        db      'Also arithmetic expressions are valid. e.g. AX+BX*3/2 .'                ; CB74
        db      0h                ; CBAB
        db      'Calculation is strictly done from left to right !'                ; CBAC
        db      0h                ; CBDD
        db      'Is any list of values or ASCII strings (in quotes )'                ; CBDE
        db      0h                ; CC11
        db      'separated by blanks or comma. e.g. 1234 BX,',27h,'ASCII',27h,' FF..'                ; CC12
        db      0h,41h,7h,58h,7h,20h,7h,30h,0Ah,30h,0Ah,30h,0Ah,30h,0Ah,20h                ; CC49
        db      7h,20h,7h,20h,7h,53h,7h,49h,7h,20h,7h,30h,0Ah,30h,0Ah,30h                ; CC59
        db      0Ah,30h,0Ah,20h,7h,20h,7h,20h,7h,43h,7h,53h,7h,20h,7h,30h                ; CC69
        db      0Ah,30h,0Ah,30h,0Ah,30h,0Ah,20h,7h,20h,7h,20h,7h,49h,7h,50h                ; CC79
        db      7h,20h,7h,30h,0Ah,30h,0Ah,30h,0Ah,30h,0Ah,20h,7h,20h,7h,20h                ; CC89
        db      7h,53h,7h,74h,7h,61h,7h,63h,7h,6Bh,7h,20h,7h,2Bh,7h,30h                ; CC99
        db      7h,20h,7h,30h,7h,30h,7h,30h,7h,30h,7h,20h,7h,20h,7h,20h                ; CCA9
        db      7h,20h,7h,20h,7h,20h,7h,20h,7h,20h,7h,20h,7h,20h,7h,46h                ; CCB9
        db      7h,4Ch,7h,41h,7h,47h,7h,53h,7h,20h,7h,30h,0Ah,30h,0Ah,30h                ; CCC9
        db      0Ah,30h,0Ah,20h,7h,20h,7h,20h,7h,20h,7h,20h,7h,20h,7h,20h                ; CCD9
        db      7h,42h,7h,58h,7h,20h,7h,30h,0Ah,30h,0Ah,30h,0Ah,30h,0Ah,20h                ; CCE9
        db      7h,20h,7h,20h,7h,44h,7h,49h,7h,20h,7h,30h,0Ah,30h,0Ah,30h                ; CCF9
        db      0Ah,30h,0Ah,20h,7h,20h,7h,20h,7h,44h,7h,53h,7h,20h,7h,30h                ; CD09
        db      0Ah,30h,0Ah,30h,0Ah,30h,0Ah,20h,7h,20h,7h,20h,7h,20h,7h,20h                ; CD19
        db      7h,20h,7h,20h,7h,20h,7h,20h,7h,20h,7h,20h,7h,20h,7h,20h                ; CD29
        db      7h,20h,7h,20h,7h,20h,7h,20h,7h,20h,7h,20h,7h,2Bh,7h,32h                ; CD39
        db      7h,20h,7h,30h,7h,30h,7h,30h,7h,30h,7h,20h,7h,20h,7h,20h                ; CD49
        db      7h,20h,7h,20h,7h,20h,7h,20h,7h,20h,7h,20h,7h,20h,7h,20h                ; CD59
        db      7h,20h,7h,20h,7h,20h,7h,20h,7h,20h,7h,20h,7h,20h,7h,20h                ; CD69
        db      7h,20h,7h,20h,7h,20h,7h,20h,7h,20h,7h,20h,7h,20h,7h,20h                ; CD79
        db      7h,43h,7h,58h,7h,20h,7h,30h,0Ah,30h,0Ah,30h,0Ah,30h,0Ah,20h                ; CD89
        db      7h,20h,7h,20h,7h,42h,7h,50h,7h,20h,7h,30h,0Ah,30h,0Ah,30h                ; CD99
        db      0Ah,30h,0Ah,20h,7h,20h,7h,20h,7h,45h,7h,53h,7h,20h,7h,30h                ; CDA9
        db      0Ah,30h,0Ah,30h,0Ah,30h,0Ah,20h,7h,20h,7h,20h,7h,48h,7h,53h                ; CDB9
        db      7h,20h,7h,30h,0Ah,30h,0Ah,30h,0Ah,30h,0Ah,20h,7h,20h,7h,20h                ; CDC9
        db      7h,20h,7h,20h,7h,20h,7h,20h,7h,20h,7h,20h,7h,2Bh,7h,34h                ; CDD9
        db      7h,20h,7h,30h,7h,30h,7h,30h,7h,30h,7h,20h,7h,20h,7h,20h                ; CDE9
        db      7h,20h,7h,4Fh,7h,46h,7h,20h,7h,44h,7h,46h,7h,20h,7h,49h                ; CDF9
        db      7h,46h,7h,20h,7h,53h,7h,46h,7h,20h,7h,5Ah,7h,46h,7h,20h                ; CE09
        db      7h,41h,7h,46h,7h,20h,7h,50h,7h,46h,7h,20h,7h,43h,7h,46h                ; CE19
        db      7h,44h,7h,58h,7h,20h,7h,30h,0Ah,30h,0Ah,30h,0Ah,30h,0Ah,20h                ; CE29
        db      7h,20h,7h,20h,7h,53h,7h,50h,7h,20h,7h,30h,0Ah,30h,0Ah,30h                ; CE39
        db      0Ah,30h,0Ah,20h,7h,20h,7h,20h,7h,53h,7h,53h,7h,20h,7h,30h                ; CE49
        db      0Ah,30h,0Ah,30h,0Ah,30h,0Ah,20h,7h,20h,7h,20h,7h,46h,7h,53h                ; CE59
        db      7h,20h,7h,30h,0Ah,30h,0Ah,30h,0Ah,30h,0Ah,20h,7h,20h,7h,20h                ; CE69
        db      7h,20h,7h,20h,7h,20h,7h,20h,7h,20h,7h,20h,7h,2Bh,7h,36h                ; CE79
        db      7h,20h,7h,30h,7h,30h,7h,30h,7h,30h,7h,20h,7h,20h,7h,20h                ; CE89
        db      7h,20h,7h,20h,7h,30h,0Ah,20h,7h,20h,7h,30h,0Ah,20h,7h,20h                ; CE99
        db      7h,30h,0Ah,20h,7h,20h,7h,30h,0Ah,20h,7h,20h,7h,30h,0Ah,20h                ; CEA9
        db      7h,20h,7h,30h,0Ah,20h,7h,20h,7h,30h,0Ah,20h,7h,20h,7h,30h                ; CEB9
        db      0Ah,0DAh,7h,0C4h,7h,0C4h,7h,0C4h,7h,0C4h,7h,0C4h,7h,0C4h,7h,0C4h                ; CEC9
        db      7h,0C4h,7h,0C4h,7h,0C4h,7h,0C4h,7h,0C4h,7h,0C4h,7h,0C4h,7h,0C4h                ; CED9
        db      7h,0C4h,7h,0C4h,7h,0C4h,7h,0C4h,7h,0C4h,7h,0C4h,7h,0C4h,7h,0C4h                ; CEE9
        db      7h,0C4h,7h,0C4h,7h,0C4h,7h,0C4h,7h,0C4h,7h,0C4h,7h,0C4h,7h,0C4h                ; CEF9
        db      7h,0C4h,7h,0C4h,7h,0C4h,7h,0C4h,7h,0C4h,7h,0C4h,7h,0C4h,7h,0C4h                ; CF09
        db      7h,0C4h,7h,0C4h,7h,0C4h,7h,0C4h,7h,0C2h,7h,0C4h,7h,0C4h,7h,0C4h                ; CF19
        db      7h,0C4h,7h,0C4h,7h,0C4h,7h,0C4h,7h,0C4h,7h,0C4h,7h,0C4h,7h,0C4h                ; CF29
        db      7h,0C4h,7h,0C4h,7h,0C4h,7h,0C4h,7h,0C4h,7h,0C4h,7h,0C4h,7h,0C4h                ; CF39
        db      7h,0C4h,7h,0C4h,7h,0C4h,7h,0C4h,7h,0C4h,7h,0C4h,7h,0C4h,7h,0C4h                ; CF49
        db      7h,0C4h,7h,0C4h,7h,0C4h,7h,0C4h,7h,0C4h,7h,0C4h,7h,0C4h,7h,0C4h                ; CF59
        db      7h,0B3h,7h,43h,7h,4Dh,7h,44h,7h,20h,7h,3Eh,7h,20h,0Ah,20h                ; CF69
        db      0Ah,20h,0Ah,20h,0Ah,20h,0Ah,20h,0Ah,20h,0Ah,20h,0Ah,20h,0Ah,20h                ; CF79
        db      0Ah,20h,0Ah,20h,0Ah,20h,0Ah,20h,0Ah,20h,0Ah,20h,0Ah,20h,0Ah,20h                ; CF89
        db      0Ah,20h,0Ah,20h,0Ah,20h,0Ah,20h,0Ah,20h,0Ah,20h,0Ah,20h,0Ah,20h                ; CF99
        db      0Ah,20h,0Ah,20h,0Ah,20h,0Ah,20h,0Ah,20h,0Ah,20h,0Ah,20h,0Ah,20h                ; CFA9
        db      0Ah,20h,0Ah,20h,0Ah,20h,0Ah,20h,7h,0B3h,7h,20h,7h,31h,70h,20h                ; CFB9
        db      7h,20h,7h,20h,7h,20h,7h,20h,7h,20h,7h,20h,7h,20h,7h,20h                ; CFC9
        db      7h,20h,7h,20h,7h,30h,7h,20h,7h,20h,7h,31h,7h,20h,7h,20h                ; CFD9
        db      7h,32h,7h,20h,7h,20h,7h,33h,7h,20h,7h,20h,7h,34h,7h,20h                ; CFE9
        db      7h,20h,7h,35h,7h,20h,7h,20h,7h,36h,7h,20h,7h,20h,7h,37h                ; CFF9
        db      7h,0C0h,7h,0C4h,7h,0C4h,7h,0C4h,7h,0C4h,7h,0C4h,7h,0C4h,7h,0C4h                ; D009
        db      7h,0C4h,7h,0C4h,7h,0C4h,7h,0C4h,7h,0C4h,7h,0C4h,7h,0C4h,7h,0C4h                ; D019
        db      7h,0C4h,7h,0C4h,7h,0C4h,7h,0C4h,7h,0C4h,7h,0C4h,7h,0C4h,7h,0C4h                ; D029
        db      7h,0C4h,7h,0C4h,7h,0C4h,7h,0C4h,7h,0C4h,7h,0C4h,7h,0C4h,7h,0C4h                ; D039
        db      7h,0C4h,7h,0C4h,7h,0C4h,7h,0C4h,7h,0C4h,7h,0C4h,7h,0C4h,7h,0C4h                ; D049
        db      7h,0C4h,7h,0C4h,7h,0C4h,7h,0C4h,7h,0B4h,7h,20h,7h,44h,0Ah,53h                ; D059
        db      7h,3Ah,7h,30h,0Ah,30h,0Ah,30h,0Ah,30h,0Ah,20h,7h,20h,7h,20h                ; D069
        db      7h,20h,7h,30h,0Ah,30h,0Ah,20h,7h,30h,0Ah,30h,0Ah,20h,7h,30h                ; D079
        db      0Ah,30h,0Ah,20h,7h,30h,0Ah,30h,0Ah,20h,7h,30h,0Ah,30h,0Ah,20h                ; D089
        db      7h,30h,0Ah,30h,0Ah,20h,7h,30h,0Ah,30h,0Ah,20h,7h,30h,0Ah,30h                ; D099
        db      0Ah,20h,7h,20h,7h,20h,7h,20h,7h,20h,7h,20h,7h,20h,7h,20h                ; D0A9
        db      7h,20h,7h,20h,7h,20h,7h,20h,7h,20h,7h,20h,7h,20h,7h,20h                ; D0B9
        db      7h,20h,7h,20h,7h,20h,7h,20h,7h,20h,7h,20h,7h,20h,7h,20h                ; D0C9
        db      7h,20h,7h,20h,7h,20h,7h,20h,7h,20h,7h,20h,7h,20h,7h,20h                ; D0D9
        db      7h,20h,7h,20h,7h,20h,7h,20h,7h,20h,7h,20h,7h,20h,7h,20h                ; D0E9
        db      7h,20h,7h,20h,7h,20h,7h,20h,7h,0B3h,7h,20h,7h,44h,7h,53h                ; D0F9
        db      7h,3Ah,7h,30h,7h,30h,7h,30h,7h,30h,7h,20h,7h,20h,7h,20h                ; D109
        db      7h,20h,7h,30h,0Ah,30h,0Ah,20h,7h,30h,0Ah,30h,0Ah,20h,7h,30h                ; D119
        db      0Ah,30h,0Ah,20h,7h,30h,0Ah,30h,0Ah,20h,7h,30h,0Ah,30h,0Ah,20h                ; D129
        db      7h,30h,0Ah,30h,0Ah,20h,7h,30h,0Ah,30h,0Ah,20h,7h,30h,0Ah,30h                ; D139
        db      0Ah                ; D149
        db      ' p p p p p p p p p p p p p p p p p p p p p p p p p p p p p p'                ; D14A
        db      ' p p p p p p p p p p p p p p'                ; D186
        db      0B3h,7h,20h,7h,44h,7h,53h,7h,3Ah,7h,30h,7h,30h,7h,30h,7h                ; D1A2
        db      30h,7h,20h,7h,20h,7h,20h,7h,20h,7h,30h,0Ah,30h,0Ah,20h,7h                ; D1B2
        db      30h,0Ah,30h,0Ah,20h,7h,30h,0Ah,30h,0Ah,20h,7h,30h,0Ah,30h,0Ah                ; D1C2
        db      20h,7h,30h,0Ah,30h,0Ah,20h,7h,30h,0Ah,30h,0Ah,20h,7h,30h,0Ah                ; D1D2
        db      30h,0Ah,20h,7h,30h,0Ah,30h,0Ah,20h,7h,20h,7h,20h,7h,20h,7h                ; D1E2
        db      20h,7h,20h,7h,20h,7h,20h,7h,20h,7h,20h,7h,20h,7h,20h,7h                ; D1F2
        db      20h,7h,20h,7h,20h,7h,20h,7h,20h,7h,20h,7h,20h,7h,20h,7h                ; D202
        db      20h,7h,20h,7h,20h,7h,20h,7h,20h,7h,20h,7h,20h,7h,20h,7h                ; D212
        db      20h,7h,20h,7h,20h,7h,20h,7h,20h,7h,20h,7h,20h,7h,20h,7h                ; D222
        db      20h,7h,20h,7h,20h,7h,20h,7h,20h,7h,20h,7h,20h,7h,20h,7h                ; D232
        db      0B3h,7h,20h,7h,44h,7h,53h,7h,3Ah,7h,30h,7h,30h,7h,30h,7h                ; D242
        db      30h,7h,20h,7h,20h,7h,20h,7h,20h,7h,30h,0Ah,30h,0Ah,20h,7h                ; D252
        db      30h,0Ah,30h,0Ah,20h,7h,30h,0Ah,30h,0Ah,20h,7h,30h,0Ah,30h,0Ah                ; D262
        db      20h,7h,30h,0Ah,30h,0Ah,20h,7h,30h,0Ah,30h,0Ah,20h,7h,30h,0Ah                ; D272
        db      30h,0Ah,20h,7h,30h,0Ah,30h,0Ah,20h,7h,20h,7h,20h,7h,20h,7h                ; D282
        db      20h,7h,20h,7h,20h,7h,20h,7h,20h,7h,20h,7h,20h,7h,20h,7h                ; D292
        db      20h,7h,20h,7h,20h,7h,20h,7h,20h,7h,20h,7h,20h,7h,20h,7h                ; D2A2
        db      20h,7h,20h,7h,20h,7h,20h,7h,20h,7h,20h,7h,20h,7h,20h,7h                ; D2B2
        db      20h,7h,20h,7h,20h,7h,20h,7h,20h,7h,20h,7h,20h,7h,20h,7h                ; D2C2
        db      20h,7h,20h,7h,20h,7h,20h,7h,20h,7h,20h,7h,20h,7h,20h,7h                ; D2D2
        db      0B3h,7h,20h,7h,44h,7h,53h,7h,3Ah,7h,30h,7h,30h,7h,30h,7h                ; D2E2
        db      30h,7h,20h,7h,20h,7h,20h,7h,20h,7h,30h,0Ah,30h,0Ah,20h,7h                ; D2F2
        db      30h,0Ah,30h,0Ah,20h,7h,30h,0Ah,30h,0Ah,20h,7h,30h,0Ah,30h,0Ah                ; D302
        db      20h,7h,30h,0Ah,30h,0Ah,20h,7h,30h,0Ah,30h,0Ah,20h,7h,30h,0Ah                ; D312
        db      30h,0Ah,20h,7h,30h,0Ah,30h,0Ah,20h,7h,20h,7h,20h,7h,20h,7h                ; D322
        db      20h,7h,20h,7h,20h,7h,20h,7h,20h,7h,20h,7h,20h,7h,20h,7h                ; D332
        db      20h,7h,20h,7h,20h,7h,20h,7h,20h,7h,20h,7h,20h,7h,20h,7h                ; D342
        db      20h,7h,20h,7h,20h,7h,20h,7h,20h,7h,20h,7h,20h,7h,20h,7h                ; D352
        db      20h,7h,20h,7h,20h,7h,20h,7h,20h,7h,20h,7h,20h,7h,20h,7h                ; D362
        db      20h,7h,20h,7h,20h,7h,20h,7h,20h,7h,20h,7h,20h,7h,20h,7h                ; D372
        db      0B3h,7h,20h,7h,44h,7h,53h,7h,3Ah,7h,30h,7h,30h,7h,30h,7h                ; D382
        db      30h,7h,20h,7h,20h,7h,20h,7h,20h,7h,30h,0Ah,30h,0Ah,20h,7h                ; D392
        db      30h,0Ah,30h,0Ah,20h,7h,30h,0Ah,30h,0Ah,20h,7h,30h,0Ah,30h,0Ah                ; D3A2
        db      20h,7h,30h,0Ah,30h,0Ah,20h,7h,30h,0Ah,30h,0Ah,20h,7h,30h,0Ah                ; D3B2
        db      30h,0Ah,20h,7h,30h,0Ah,30h,0Ah,20h,7h,20h,7h,20h,7h,20h,7h                ; D3C2
        db      20h,7h,20h,7h,20h,7h,20h,7h,20h,7h,20h,7h,20h,7h,20h,7h                ; D3D2
        db      20h,7h,20h,7h,20h,7h,20h,7h,20h,7h,20h,7h,20h,7h,20h,7h                ; D3E2
        db      20h,7h,20h,7h,20h,7h,20h,7h,20h,7h,20h,7h,20h,7h,20h,7h                ; D3F2
        db      20h,7h,20h,7h,20h,7h,20h,7h,20h,7h,20h,7h,20h,7h,20h,7h                ; D402
        db      20h,7h,20h,7h,20h,7h,20h,7h,20h,7h,20h,7h,20h,7h,20h,7h                ; D412
        db      0B3h,7h,20h,7h,44h,7h,53h,7h,3Ah,7h,30h,7h,30h,7h,30h,7h                ; D422
        db      30h,7h,20h,7h,20h,7h,20h,7h,20h,7h,30h,0Ah,30h,0Ah,20h,7h                ; D432
        db      30h,0Ah,30h,0Ah,20h,7h,30h,0Ah,30h,0Ah,20h,7h,30h,0Ah,30h,0Ah                ; D442
        db      20h,7h,30h,0Ah,30h,0Ah,20h,7h,30h,0Ah,30h,0Ah,20h,7h,30h,0Ah                ; D452
        db      30h,0Ah,20h,7h,30h,0Ah,30h,0Ah,20h,7h,20h,7h,20h,7h,20h,7h                ; D462
        db      20h,7h,20h,7h,20h,7h,20h,7h,20h,7h,20h,7h,20h,7h,20h,7h                ; D472
        db      20h,7h,20h,7h,20h,7h,20h,7h,20h,7h,20h,7h,20h,7h,20h,7h                ; D482
        db      20h,7h,20h,7h,20h,7h,20h,7h,20h,7h,20h,7h,20h,7h,20h,7h                ; D492
        db      20h,7h,20h,7h,20h,7h,20h,7h,20h,7h,20h,7h,20h,7h,20h,7h                ; D4A2
        db      20h,7h,20h,7h,20h,7h,20h,7h,20h,7h,20h,7h,20h,7h,20h,7h                ; D4B2
        db      0B3h,7h,20h,7h,44h,7h,53h,7h,3Ah,7h,30h,7h,30h,7h,30h,7h                ; D4C2
        db      30h,7h,20h,7h,20h,7h,20h,7h,20h,7h,30h,0Ah,30h,0Ah,20h,7h                ; D4D2
        db      30h,0Ah,30h,0Ah,20h,7h,30h,0Ah,30h,0Ah,20h,7h,30h,0Ah,30h,0Ah                ; D4E2
        db      20h,7h,30h,0Ah,30h,0Ah,20h,7h,30h,0Ah,30h,0Ah,20h,7h,30h,0Ah                ; D4F2
        db      30h,0Ah,20h,7h,30h,0Ah,30h,0Ah,20h,7h,20h,7h,20h,7h,20h,7h                ; D502
        db      20h,7h,20h,7h,20h,7h,20h,7h,20h,7h,20h,7h,20h,7h,20h,7h                ; D512
        db      20h,7h,20h,7h,20h,7h,20h,7h,20h,7h,20h,7h,20h,7h,20h,7h                ; D522
        db      20h,7h,20h,7h,20h,7h,20h,7h,20h,7h,20h,7h,20h,7h,20h,7h                ; D532
        db      20h,7h,20h,7h,20h,7h,20h,7h,20h,7h,20h,7h,20h,7h,20h,7h                ; D542
        db      20h,7h,20h,7h,20h,7h,20h,7h,20h,7h,20h,7h,20h,7h,20h,7h                ; D552
        db      0B3h,7h,20h,7h,44h,7h,53h,7h,3Ah,7h,30h,7h,30h,7h,30h,7h                ; D562
        db      30h,7h,20h,7h,20h,7h,20h,7h,20h,7h,30h,0Ah,30h,0Ah,20h,7h                ; D572
        db      30h,0Ah,30h,0Ah,20h,7h,30h,0Ah,30h,0Ah,20h,7h,30h,0Ah,30h,0Ah                ; D582
        db      20h,7h,30h,0Ah,30h,0Ah,20h,7h,30h,0Ah,30h,0Ah,20h,7h,30h,0Ah                ; D592
        db      30h,0Ah,20h,7h,30h,0Ah,30h,0Ah,20h,7h,20h,7h,20h,7h,20h,7h                ; D5A2
        db      20h,7h,20h,7h,20h,7h,20h,7h,20h,7h,20h,7h,20h,7h,20h,7h                ; D5B2
        db      20h,7h,20h,7h,20h,7h,20h,7h,20h,7h,20h,7h,20h,7h,20h,7h                ; D5C2
        db      20h,7h,20h,7h,20h,7h,20h,7h,20h,7h,20h,7h,20h,7h,20h,7h                ; D5D2
        db      20h,7h,20h,7h,20h,7h,20h,7h,20h,7h,20h,7h,20h,7h,20h,7h                ; D5E2
        db      20h,7h,20h,7h,20h,7h,20h,7h,20h,7h,20h,7h,20h,7h,20h,7h                ; D5F2
        db      0B3h,7h,20h,7h,44h,7h,53h,7h,3Ah,7h,30h,7h,30h,7h,30h,7h                ; D602
        db      30h,7h,20h,7h,20h,7h,20h,7h,20h,7h,30h,0Ah,30h,0Ah,20h,7h                ; D612
        db      30h,0Ah,30h,0Ah,20h,7h,30h,0Ah,30h,0Ah,20h,7h,30h,0Ah,30h,0Ah                ; D622
        db      20h,7h,30h,0Ah,30h,0Ah,20h,7h,30h,0Ah,30h,0Ah,20h,7h,30h,0Ah                ; D632
        db      30h,0Ah,20h,7h,30h,0Ah,30h,0Ah,0C4h,7h,0C4h,7h,0C4h,7h,0C4h,7h                ; D642
        db      0C4h,7h,0C4h,7h,0C4h,7h,0C4h,7h,0C4h,7h,0C4h,7h,0C4h,7h,0C4h,7h                ; D652
        db      0C4h,7h,0C4h,7h,0C4h,7h,0C4h,7h,0C4h,7h,0C4h,7h,0C4h,7h,0C4h,7h                ; D662
        db      0C4h,7h,0C4h,7h,0C4h,7h,0C4h,7h,0C4h,7h,0C4h,7h,0C4h,7h,0C4h,7h                ; D672
        db      0C4h,7h,0C4h,7h,0C4h,7h,0C4h,7h,0C4h,7h,0C4h,7h,0C4h,7h,0C4h,7h                ; D682
        db      0C4h,7h,0C4h,7h,0C4h,7h,0C4h,7h,0C4h,7h,0C4h,7h,0C4h,7h,0C4h,7h                ; D692
        db      0C1h,7h,0C4h,7h,0C4h,7h,0C4h,7h,0C4h,7h,0C4h,7h,0C4h,7h,0C4h,7h                ; D6A2
        db      0C4h,7h,0C4h,7h,0C4h,7h,0C4h,7h,0C4h,7h,0C4h,7h,0C4h,7h,0C4h,7h                ; D6B2
        db      0C4h,7h,0C2h,7h,0C4h,7h,0C4h,7h,0C4h,7h,0C4h,7h,0C4h,7h,0C4h,7h                ; D6C2
        db      0C4h,7h,0C4h,7h,0C4h,7h,0C4h,7h,0C4h,7h,0C4h,7h,0C4h,7h,0C4h,7h                ; D6D2
        db      0C4h,7h,0C4h,7h,0C4h,7h,0C4h,7h,32h,70h,20h,7h,20h,7h,20h,7h                ; D6E2
        db      20h,7h,20h,7h,20h,7h,20h,7h,20h,7h,20h,7h,20h,7h,20h,7h                ; D6F2
        db      30h,7h,20h,7h,20h,7h,31h,7h,20h,7h,20h,7h,32h,7h,20h,7h                ; D702
        db      20h,7h,33h,7h,20h,7h,20h,7h,34h,7h,20h,7h,20h,7h,35h,7h                ; D712
        db      20h,7h,20h,7h,36h,7h,20h,7h,20h,7h,37h,7h,20h,7h,20h,7h                ; D722
        db      20h,7h,20h,7h,38h,7h,20h,7h,20h,7h,39h,7h,20h,7h,20h,7h                ; D732
        db      41h,7h,20h,7h,20h,7h,42h,7h,20h,7h,20h,7h,43h,7h,20h,7h                ; D742
        db      20h,7h,44h,7h,20h,7h,20h,7h,45h,7h,20h,7h,20h,7h,46h,7h                ; D752
        db      20h,7h,0B3h,7h,20h,7h,20h,7h,20h,7h,20h,7h,20h,7h,20h,7h                ; D762
        db      20h,7h,20h,7h,20h,7h,20h,7h,20h,7h,20h,7h,20h,7h,20h,7h                ; D772
        db      20h,7h,20h,7h,20h,7h,20h,7h,44h,0Ah,53h,7h,3Ah,7h,30h,0Ah                ; D782
        db      30h,0Ah,30h,0Ah,30h,0Ah,20h,7h,20h,7h,20h,7h,20h,7h,30h,0Ah                ; D792
        db      30h,0Ah,20h,7h,30h,0Ah,30h,0Ah,20h,7h,30h,0Ah,30h,0Ah,20h,7h                ; D7A2
        db      30h,0Ah,30h,0Ah,20h,7h,30h,0Ah,30h,0Ah,20h,7h,30h,0Ah,30h,0Ah                ; D7B2
        db      20h,7h,30h,0Ah,30h,0Ah,20h,7h,30h,0Ah,30h,0Ah,20h,7h,20h,7h                ; D7C2
        db      20h,7h,30h,0Ah,30h,0Ah,20h,7h,30h,0Ah,30h,0Ah,20h,7h,30h,0Ah                ; D7D2
        db      30h,0Ah,20h,7h,30h,0Ah,30h,0Ah,20h,7h,30h,0Ah,30h,0Ah,20h,7h                ; D7E2
        db      30h,0Ah,30h,0Ah,20h,7h,30h,0Ah,30h,0Ah,20h,7h,30h,0Ah,30h,0Ah                ; D7F2
        db      20h,7h,0B3h,7h,2Eh,0Ah,2Eh,0Ah,2Eh,0Ah,2Eh,0Ah,2Eh,0Ah,2Eh,0Ah                ; D802
        db      2Eh,0Ah,2Eh,0Ah,20h,7h,20h,7h,2Eh,0Ah,2Eh,0Ah,2Eh,0Ah,2Eh,0Ah                ; D812
        db      2Eh,0Ah,2Eh,0Ah,2Eh,0Ah,2Eh,0Ah,44h,7h,53h,7h,3Ah,7h,30h,7h                ; D822
        db      30h,7h,30h,7h,30h,7h,20h,7h,20h,7h,20h,7h,20h,7h,30h,0Ah                ; D832
        db      30h,0Ah,20h,7h,30h,0Ah,30h,0Ah,20h,7h,30h,0Ah,30h,0Ah,20h,7h                ; D842
        db      30h,0Ah,30h,0Ah,20h,7h,30h,0Ah,30h,0Ah,20h,7h,30h,0Ah,30h,0Ah                ; D852
        db      20h,7h,30h,0Ah,30h,0Ah,20h,7h,30h,0Ah,30h,0Ah,20h,7h,20h,7h                ; D862
        db      20h,7h,30h,0Ah,30h,0Ah,20h,7h,30h,0Ah,30h,0Ah,20h,7h,30h,0Ah                ; D872
        db      30h,0Ah,20h,7h,30h,0Ah,30h,0Ah,20h,7h,30h,0Ah,30h,0Ah,20h,7h                ; D882
        db      30h,0Ah,30h,0Ah,20h,7h,30h,0Ah,30h,0Ah,20h,7h,30h,0Ah,30h,0Ah                ; D892
        db      20h,7h,0B3h,7h,2Eh,0Ah,2Eh,0Ah,2Eh,0Ah,2Eh,0Ah,2Eh,0Ah,2Eh,0Ah                ; D8A2
        db      2Eh,0Ah,2Eh,0Ah,20h,7h,20h,7h,2Eh,0Ah,2Eh,0Ah,2Eh,0Ah,2Eh,0Ah                ; D8B2
        db      2Eh,0Ah,2Eh,0Ah,2Eh,0Ah,2Eh,0Ah,44h,7h,53h,7h,3Ah,7h,30h,7h                ; D8C2
        db      30h,7h,30h,7h,30h,7h,20h,7h,20h,7h,20h,7h,20h,7h,30h,0Ah                ; D8D2
        db      30h,0Ah,20h,7h,30h,0Ah,30h,0Ah,20h,7h,30h,0Ah,30h,0Ah,20h,7h                ; D8E2
        db      30h,0Ah,30h,0Ah,20h,7h,30h,0Ah,30h,0Ah,20h,7h,30h,0Ah,30h,0Ah                ; D8F2
        db      20h,7h,30h,0Ah,30h,0Ah,20h,7h,30h,0Ah,30h,0Ah,20h,7h,20h,7h                ; D902
        db      20h,7h,30h,0Ah,30h,0Ah,20h,7h,30h,0Ah,30h,0Ah,20h,7h,30h,0Ah                ; D912
        db      30h,0Ah,20h,7h,30h,0Ah,30h,0Ah,20h,7h,30h,0Ah,30h,0Ah,20h,7h                ; D922
        db      30h,0Ah,30h,0Ah,20h,7h,30h,0Ah,30h,0Ah,20h,7h,30h,0Ah,30h,0Ah                ; D932
        db      20h,7h,0B3h,7h,2Eh,0Ah,2Eh,0Ah,2Eh,0Ah,2Eh,0Ah,2Eh,0Ah,2Eh,0Ah                ; D942
        db      2Eh,0Ah,2Eh,0Ah,20h,7h,20h,7h,2Eh,0Ah,2Eh,0Ah,2Eh,0Ah,2Eh,0Ah                ; D952
        db      2Eh,0Ah,2Eh,0Ah,2Eh,0Ah,2Eh,0Ah,44h,7h,53h,7h,3Ah,7h,30h,7h                ; D962
        db      30h,7h,30h,7h,30h,7h,20h,7h,20h,7h,20h,7h,20h,7h,30h,0Ah                ; D972
        db      30h,0Ah,20h,7h,30h,0Ah,30h,0Ah,20h,7h,30h,0Ah,30h,0Ah,20h,7h                ; D982
        db      30h,0Ah,30h,0Ah,20h,7h,30h,0Ah,30h,0Ah,20h,7h,30h,0Ah,30h,0Ah                ; D992
        db      20h,7h,30h,0Ah,30h,0Ah,20h,7h,30h,0Ah,30h,0Ah,20h,7h,20h,7h                ; D9A2
        db      20h,7h,30h,0Ah,30h,0Ah,20h,7h,30h,0Ah,30h,0Ah,20h,7h,30h,0Ah                ; D9B2
        db      30h,0Ah,20h,7h,30h,0Ah,30h,0Ah,20h,7h,30h,0Ah,30h,0Ah,20h,7h                ; D9C2
        db      30h,0Ah,30h,0Ah,20h,7h,30h,0Ah,30h,0Ah,20h,7h,30h,0Ah,30h,0Ah                ; D9D2
        db      20h,7h,0B3h,7h,2Eh,0Ah,2Eh,0Ah,2Eh,0Ah,2Eh,0Ah,2Eh,0Ah,2Eh,0Ah                ; D9E2
        db      2Eh,0Ah,2Eh,0Ah,20h,7h,20h,7h,2Eh,0Ah,2Eh,0Ah,2Eh,0Ah,2Eh,0Ah                ; D9F2
        db      2Eh,0Ah,2Eh,0Ah,2Eh,0Ah,2Eh,0Ah,44h,7h,53h,7h,3Ah,7h,30h,7h                ; DA02
        db      30h,7h,30h,7h,30h,7h,20h,7h,20h,7h,20h,7h,20h,7h,30h,0Ah                ; DA12
        db      30h,0Ah,20h,7h,30h,0Ah,30h,0Ah,20h,7h,30h,0Ah,30h,0Ah,20h,7h                ; DA22
        db      30h,0Ah,30h,0Ah,20h,7h,30h,0Ah,30h,0Ah,20h,7h,30h,0Ah,30h,0Ah                ; DA32
        db      20h,7h,30h,0Ah,30h,0Ah,20h,7h,30h,0Ah,30h,0Ah,20h,7h,20h,7h                ; DA42
        db      20h,7h,30h,0Ah,30h,0Ah,20h,7h,30h,0Ah,30h,0Ah,20h,7h,30h,0Ah                ; DA52
        db      30h,0Ah,20h,7h,30h,0Ah,30h,0Ah,20h,7h,30h,0Ah,30h,0Ah,20h,7h                ; DA62
        db      30h,0Ah,30h,0Ah,20h,7h,30h,0Ah,30h,0Ah,20h,7h,30h,0Ah,30h,0Ah                ; DA72
        db      20h,7h,0B3h,7h,2Eh,0Ah,2Eh,0Ah,2Eh,0Ah,2Eh,0Ah,2Eh,0Ah,2Eh,0Ah                ; DA82
        db      2Eh,0Ah,2Eh,0Ah,20h,7h,20h,7h,2Eh,0Ah,2Eh,0Ah,2Eh,0Ah,2Eh,0Ah                ; DA92
        db      2Eh,0Ah,2Eh,0Ah,2Eh,0Ah,2Eh,0Ah,0C4h,7h,0C4h,7h,0C4h,7h,0C4h,7h                ; DAA2
        db      0C4h,7h,0C4h,7h,0C4h,7h,0C4h,7h,0C4h,7h,0C4h,7h,0C4h,7h,0C4h,7h                ; DAB2
        db      0C4h,7h,0C4h,7h,0C4h,7h,0C4h,7h,0C4h,7h,0C4h,7h,0C4h,7h,0C4h,7h                ; DAC2
        db      0C4h,7h,0C4h,7h,0C4h,7h,0C4h,7h,0C4h,7h,0C4h,7h,0C4h,7h,0C4h,7h                ; DAD2
        db      0C4h,7h,0C4h,7h,0C4h,7h,0C4h,7h,0C4h,7h,0C4h,7h,0C4h,7h,0C4h,7h                ; DAE2
        db      0C4h,7h,0C4h,7h,0C4h,7h,0C4h,7h,0C4h,7h,0C4h,7h,0C4h,7h,0C4h,7h                ; DAF2
        db      0C4h,7h,0C4h,7h,0C4h,7h,0C4h,7h,0C4h,7h,0C4h,7h,0C4h,7h,0C4h,7h                ; DB02
        db      0C4h,7h,0C4h,7h,0C4h,7h,0C4h,7h,0C4h,7h,0C4h,7h,0C4h,7h,0C4h,7h                ; DB12
        db      0C4h,7h,0C1h,7h,0C4h,7h,0C4h,7h,0C4h,7h,0C4h,7h,0C4h,7h,0C4h,7h                ; DB22
        db      0C4h,7h,0C4h,7h,0C4h,7h,0C4h,7h,0C4h,7h,0C4h,7h,0C4h,7h,0C4h,7h                ; DB32
        db      0C4h,7h,0C4h,7h,0C4h,7h,0C4h,7h                ; DB42
        db      'MOV PUSHPOP XCHGIN  OUT XLATLEA LDS LES LAHFSAHFPOPFADD ADC '                ; DB4A
        db      'INC AAA DAA SUB SBB DEC NEG CMP AAS DAS MUL IMULAAM DIV IDIV'                ; DB86
        db      'AAD CBW CWD NOT SHL SHR SAR ROL ROR RCL RCR AND TESTOR  XOR '                ; DBC2
        db      'REP MOVSCMPSSCASLODSSTOSCALLJMP RET JZ  JL  JNG JC  JNA JP  '                ; DBFE
        db      'JO  JS  JNZ JNL JG  JNC JA  JNP JNO JNS LOOPJCXZINT INT3INTO'                ; DC3A
        db      'IRETCLC CMC STC CLD STD CLI STI HLT WAITESC LOCKDS: CS: ES: '                ; DC76
        db      'SS: DB  NOP SAL JE  JNGEJLE JB  JNAEJBE JPE JNE JGE JNLEJNB '                ; DCB2
        db      'JAE JNBEJPO REPEREPZSLDTSTR LLDTLTR VERRVERWSGDTSIDTLGDTLIDT'                ; DCEE
        db      'SMSWLMSWLAR LSL CLTSPOPAARPLINSBOUTSINSWPUSHF LOOPZ LOOPNZRE'                ; DD2A
        db      'PNZ LOOPE LOOPNEREPNE PUSHA BOUND ENTER LEAVE 0'                ; DD66
        db      0Dh,81h,80h,30h,2Bh,81h,81h,30h,0Eh,81h,82h,30h,13h,81h,83h,30h                ; DD95
        db      29h,81h,84h,30h,12h,81h,85h,30h,2Ch,81h,86h,30h,16h,81h,87h,1h                ; DDA5
        db      0Fh,1h,0Fh,1h,14h,1h,14h,1h,1h,1h,1h,1h,2h,1h,2h,9h                ; DDB5
        db      5Bh,8h,5Bh,9h,5Bh,9h,5Bh,81h,88h,81h,89h,81h,8Ah,81h,8Bh,82h                ; DDC5
        db      80h,80h,80h,30h,0h,82h,81h,81h,8Ch,7h,3h,81h,8Dh,81h,8Eh,21h                ; DDD5
        db      0h,80h,81h,80h,82h,80h,83h,20h,0h,20h,0h,20h,0h,20h,0h,81h                ; DDE5
        db      8Fh,82h,82h,81h,90h,81h,91h,82h,83h,81h,92h,12h,55h,12h,55h,81h                ; DDF5
        db      93h,80h,84h,81h,94h,80h,85h,81h,95h,82h,84h,81h,96h,82h,85h,30h                ; DE05
        db      2Ah,30h,3h,5h,2Eh,5h,2Fh,24h,2Ah,5h,32h,5h,31h,5h,30h,10h                ; DE15
        db      4h,10h,5h,2h,4h,2h,5h,24h,0Dh,24h,0Dh,3h,1h,3h,2h                ; DE25
        db      '$+$+'                ; DE34
        db      3h,1h,9h,5Bh,24h,0Eh,24h,0Eh,3h,1h,3h,2h,24h,13h,24h,13h                ; DE38
        db      3h,1h,3h,2h                ; DE48
        db      '$)$)'                ; DE4C
        db      0h,59h,0h,11h,24h,12h,24h,12h,0h,58h,0h,18h                ; DE50
        db      '$,$,'                ; DE5C
        db      0h,5Ah,0h,10h,24h,16h,24h,16h,0h,57h,0h,17h,11h,3Ch,11h,44h                ; DE60
        db      11h,39h,11h,41h,11h,36h,11h,3Eh,11h,3Ah,11h,42h,11h,3Dh,11h,45h                ; DE70
        db      11h,3Bh,11h,43h,11h,37h,11h,3Fh,11h,38h,11h,40h,0h,5Ch,7h,3h                ; DE80
        db      7h,3h,7h,3h,0h,1Fh,0h,20h,41h,33h,0h,54h,0h,90h,0h,0Ch                ; DE90
        db      0h,0Bh,0h,0Ah,9h,5Bh,9h                ; DEA0
        db      '[#5#5'                ; DEA7
        db      9h,5Bh,9h                ; DEAC
        db      '[#5#5'                ; DEAF
        db      0h,49h,13h,48h,0h,4Ah,0h,4Bh,14h,1Bh,14h,1Eh,8h,5Bh,0h,6h                ; DEB4
        db      11h,92h,11h,91h,11h,46h,11h                ; DEC4
        db      'G"3"4A4'                ; DECB
        db      11h,34h,0h,56h,8h,5Bh,0h,93h,0h,2Dh,0h,4Ch,0h,4Eh,0h,51h                ; DED2
        db      0h,52h,43h,0Dh,43h,2Bh,43h,0Eh,43h,13h,43h,29h,43h,12h,43h,2Ch                ; DEE2
        db      43h,16h,40h,0Dh,40h,2Bh,40h,0Eh,40h,13h,40h,29h,40h,12h,40h,2Ch                ; DEF2
        db      40h,16h,43h,0Dh,8h,5Bh,43h,0Eh,43h,13h,8h,5Bh,43h,12h,8h,5Bh                ; DF02
        db      43h,16h,43h,0Dh,8h,5Bh,43h,0Eh,43h,13h,8h,5Bh,43h,12h,8h,5Bh                ; DF12
        db      43h,16h,31h,0h,31h,0h,31h,0h,31h,0h,8h,5Bh,8h,5Bh,8h,5Bh                ; DF22
        db      8h,5Bh,33h,7h,33h,7h,33h,7h,33h,7h,33h,7h,33h,7h,33h,7h                ; DF32
        db      33h,7h,31h,0h,31h,0h,31h,0h,31h,0h,8h,5Bh,8h,5Bh,8h,5Bh                ; DF42
        db      8h,5Bh,36h,2h,8h,5Bh,8h,5Bh,8h,5Bh,8h,5Bh,8h,5Bh,8h,5Bh                ; DF52
        db      8h,5Bh,33h,9h,33h,9h,33h,9h,33h,9h,33h,9h,33h,9h,33h,9h                ; DF62
        db      33h,9h,33h,8h,33h,8h,33h,8h,33h,8h,33h,8h,33h,8h,33h,8h                ; DF72
        db      33h,8h,42h,0h,8h,5Bh,8h,5Bh,8h,5Bh,8h,5Bh,8h,5Bh,8h,5Bh                ; DF82
        db      8h,5Bh,42h,0h,8h,5Bh,8h,5Bh,8h,5Bh,8h,5Bh,8h,5Bh,8h,5Bh                ; DF92
        db      8h                ; DFA2
        db      '[7%7&7',27h,'7(7"7#'                ; DFA3
        db      8h                ; DFB0
        db      '[7$7%7&7',27h,'7(7"7#'                ; DFB1
        db      8h                ; DFC0
        db      '[7$7%7&7',27h,'7(7"7#'                ; DFC1
        db      8h                ; DFD0
        db      '[7$7%7&7',27h,'7(7"7#'                ; DFD1
        db      8h,5Bh,37h,24h,0h,53h,0h,53h,0h,53h,0h,53h,0h,53h,0h,53h                ; DFE0
        db      0h,53h,0h,53h,0h,4Dh,0h,4Dh,0h,4Dh,0h,4Dh,0h,4Dh,0h,4Dh                ; DFF0
        db      0h,4Dh,0h,4Dh,42h,2Ah,8h                ; E000
        db      '[2!2'                ; E007
        db      15h,32h,19h,32h,1Ah,32h,1Ch,32h,1Dh,42h,2Ah,8h                ; E00B
        db      '[2!2'                ; E017
        db      15h,32h,19h,32h,1Ah,32h,1Ch,32h,1Dh,0h,4Fh,0h,4Fh,0h,4Fh,0h                ; E01B
        db      4Fh,0h,4Fh,0h,4Fh,0h,4Fh,0h,4Fh,0h,50h,0h,50h,0h,50h,0h                ; E02B
        db      50h,0h,50h,0h,50h,0h,50h,0h,50h,32h,0Fh,32h,14h,8h,5Bh,8h                ; E03B
        db      5Bh,8h,5Bh,8h,5Bh,8h,5Bh,8h,5Bh,32h,0Fh,32h,14h                ; E04B
        db      '838384846'                ; E058
        db      1h,8h                ; E061
        db      '[&n&o&p&q&r&s'                ; E063
        db      8h,5Bh,8h                ; E070
        db      '[(t(u(v(w&x'                ; E073
        db      8h,5Bh,26h,79h,8h                ; E07E
        db      '[',27h,'z',27h,'{'                ; E083
        db      8h,5Bh,8h,5Bh,15h,7Ch,8h,5Bh,8h,5Bh,8h,5Bh,8h,5Bh,8h,5Bh                ; E088
        db      8h,5Bh,8h,5Bh,8h,5Bh,8h,5Bh,0h,97h,0h,7Dh,33h,98h,34h,7Eh                ; E098
        db      8h,5Bh,8h,5Bh,8h,5Bh,8h,5Bh,25h,1h,39h,1Ah,25h,1h,39h,1Ah                ; E0A8
        db      6h,7Fh,6h,81h,5h,80h,5h,80h                ; E0B8
        db      'D%D&D',27h,'D(D"D#'                ; E0C0
        db      8h                ; E0CC
        db      '[D$:'                ; E0CD
        db      99h,0h,9Ah                ; E0D1
        db      'ALCLDLBLAHCHDHBHAXCXDXBXSPBPSIDIESCSSSDSFLIPFSHSBXBXBPBPSIDI'                ; E0D4
        db      'BPBX'                ; E110
        db      0h,0h,0h,0h,98h,55h,98h,55h,98h                ; E114
        db      'U00000 '                ; E11D
        db      0h,0h,0h,0h,0h                ; E124
        db      'AX=SI=CS=ZFOFBX=DI=DS=AFDFCX=BP=ES=PFIFDX=SP=SS=CFSFStack+'                ; E129
        db      7637 dup(0)                ; E163
        db      'STACK ??????????????????????????????????????????????????????'                ; FF38
        db      '????????????????????????????????????????????????????????????'                ; FF74
        db      '????????????????????????????????????????????????????????????'                ; FFB0
        db      '????????????????'                ; FFEC
        db      0h,0h                ; FFFC

cseg    ends
        end     start