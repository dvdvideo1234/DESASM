; OK_FUNC.ASM
; Verified listing for the multiple-read / multiple-write support path
; Sources:
;   ARM_FUNS.ASM — original labels, declarations, and procedure comments
;   ARM_R.COM    — machine-code addresses, bytes, and decoded instructions
; Scope of this first verified section: CS:21D5h through CS:247Ah
; This is not yet the complete ARM_FUNS.ASM reconstruction.
; Labels are retained from ARM_FUNS.ASM and placed at COM-verified addresses.
; Addresses and bytes are taken from the linear disassembly index of ARM_R.COM.
;
; Procedure entry points:
;   write_mul = CS:21D5h  (Wmulty_cod = 25)
;   read_mult = CS:229Dh  (Rmulty_cod = 24)
;   do_back   = CS:2424h
;   rw_cbb    = CS:246Fh
;
; Local stack offsets declared in ARM_FUNS.ASM:
;   wrm_tmp_ofsbuf = BP-02h
;   old_elnum      = BP-06h
;   dom_offs       = BP-12h
;   elem_offs      = BP-0Eh
;   wrm_dsc        = BP-22h  (10h bytes)
;   buf_posi       = BP-26h
;   elem_len       = BP-2Ah  (DWORD confirmed by COM)
;
; Tentative grouping only — not a proven structure declaration:
;   CBB_REC?1 = local working area [BP-2Ah .. BP-02h]
;   ascending address order:
;     BP-2Ah  elem_len
;     BP-26h  buf_posi
;     BP-22h  wrm_dsc       (10h bytes)
;     BP-12h  dom_offs
;     BP-0Eh  elem_offs
;     BP-06h  old_elnum
;     BP-02h  wrm_tmp_ofsbuf
;   Exact sizes/roles remain subject to instruction-level verification.
;

write_mul:
21D5  c4 5e 0c                 les    bx,DWORD PTR [bp+0xc]   ; write multiple — Wmulty_cod = 25
21D8  e8 8f 00                 call   0x226a
21DB  bf 0c 00                 mov    di,0xc
21DE  e8 92 f7                 call   0x1973
21E1  c4 5e 10                 les    bx,DWORD PTR [bp+0x10]   ; ES:BX = CBB address
21E4  26 8b 47 0c              mov    ax,WORD PTR es:[bx+0xc]
21E8  26 89 47 0e              mov    WORD PTR es:[bx+0xe],ax
21EC  26 89 47 02              mov    WORD PTR es:[bx+0x2],ax
21F0  83 ec 08                 sub    sp,0x8   ; reserve 8 bytes of local stack area
21F3  06                       push   es
21F4  53                       push   bx
get_dom_num:
21F5  e8 cd 01                 call   0x23c5   ; read domain / element number
21F8  47                       inc    di
21F9  74 42                    je     0x223d
21FB  4f                       dec    di
21FC  03 43 ee                 add    ax,WORD PTR [bp+di-0x12]
21FF  13 53 f0                 adc    dx,WORD PTR [bp+di-0x10]
2202  89 43 e2                 mov    WORD PTR [bp+di-0x1e],ax   ; save computed DWORD in wrm_dsc.parm_x
2205  89 53 e4                 mov    WORD PTR [bp+di-0x1c],dx
2208  0b ff                    or     di,di
220A  74 e9                    je     0x21f5
220C  e8 b6 01                 call   0x23c5
220F  47                       inc    di
2210  74 2b                    je     0x223d
2212  4f                       dec    di
2213  74 28                    je     0x223d
2215  89 46 d6                 mov    WORD PTR [bp-0x2a],ax   ; elem_len = DWORD
2218  89 56 d8                 mov    WORD PTR [bp-0x28],dx
221B  c4 5e 0c                 les    bx,DWORD PTR [bp+0xc]
221E  e8 bc fa                 call   0x1cdd
2221  72 1a                    jb     0x223d
2223  c4 5e 10                 les    bx,DWORD PTR [bp+0x10]
2226  06                       push   es
2227  53                       push   bx
2228  c4 5e 0c                 les    bx,DWORD PTR [bp+0xc]
222B  06                       push   es
222C  53                       push   bx
222D  ff 76 d8                 push   WORD PTR [bp-0x28]
2230  ff 76 d6                 push   WORD PTR [bp-0x2a]
2233  bb 02 1b                 mov    bx,0x1b02
2236  e8 36 02                 call   0x246f
2239  72 02                    jb     0x223d
223B  eb b8                    jmp    0x21f5
no_more_data2write:
error_dom_xxxx:
223D  8d 66 fe                 lea    sp,[bp-0x2]
2240  c3                       ret
sendbuf:
2241  e8 19 00                 call   0x225d   ; sendbuf: callback buffer handling
2244  e8 dd 01                 call   0x2424
do_back_end:
2247  c4 5e 04                 les    bx,DWORD PTR [bp+0x4]
224A  26 8b 57 02              mov    dx,WORD PTR es:[bx+0x2]
224E  26 8b 7f 0e              mov    di,WORD PTR es:[bx+0xe]
2252  26 c4 5f 08              les    bx,DWORD PTR es:[bx+0x8]
2256  8d 39                    lea    di,[bx+di]
2258  87 fb                    xchg   bx,di
225A  03 fa                    add    di,dx
225C  c3                       ret
do_back_start:
225D  c4 5e 04                 les    bx,DWORD PTR [bp+0x4]
2260  26 2b 7f 08              sub    di,WORD PTR es:[bx+0x8]
2264  26 89 7f 02              mov    WORD PTR es:[bx+0x2],di
do_back_start2:
2268  fc                       cld
2269  c3                       ret
push2_inc:
226A  5a                       pop    dx   ; push2_inc: prepare incremented domain/element numbers
226B  b9 02 00                 mov    cx,0x2
pushi3:
226E  bf 08 00                 mov    di,0x8
pushi4:
2271  4f                       dec    di
2272  4f                       dec    di
2273  26 ff 71 04              push   WORD PTR es:[bx+di+0x4]
2277  75 f8                    jne    0x2271
2279  e2 f3                    loop   0x226e
pushi5:
227B  8b fc                    mov    di,sp
227D  b9 02 00                 mov    cx,0x2
2280  36 83 05 01              add    WORD PTR ss:[di],0x1
2284  36 83 55 02 00           adc    WORD PTR ss:[di+0x2],0x0
2289  8d 7d 04                 lea    di,[di+0x4]
228C  e2 f2                    loop   0x2280
228E  ff e2                    jmp    dx
offset_calc:
2290  8b 42 e2                 mov    ax,WORD PTR [bp+si-0x1e]   ; SI=0: domain offset; SI=4: element offset
2293  2b 42 ee                 sub    ax,WORD PTR [bp+si-0x12]
2296  8b 52 e4                 mov    dx,WORD PTR [bp+si-0x1c]
2299  2b 52 f0                 sub    dx,WORD PTR [bp+si-0x10]
229C  c3                       ret
read_mult:
229D  c4 5e 0c                 les    bx,DWORD PTR [bp+0xc]   ; read multiple — Rmulty_cod = 24
22A0  26 8b 47 0c              mov    ax,WORD PTR es:[bx+0xc]
22A4  26 89 47 0e              mov    WORD PTR es:[bx+0xe],ax
22A8  26 c7 47 02 00 00        mov    WORD PTR es:[bx+0x2],0x0
22AE  c4 5e 10                 les    bx,DWORD PTR [bp+0x10]
22B1  e8 b6 ff                 call   0x226a
22B4  bf 10 00                 mov    di,0x10
22B7  e8 b9 f6                 call   0x1973
22BA  83 ec 08                 sub    sp,0x8
22BD  c4 5e 0c                 les    bx,DWORD PTR [bp+0xc]
22C0  06                       push   es
22C1  53                       push   bx
22C2  eb 51                    jmp    0x2315
22C4  90                       nop
next_dom_:
22C5  8b 46 fa                 mov    ax,WORD PTR [bp-0x6]   ; continue with next domain
22C8  8b 56 fc                 mov    dx,WORD PTR [bp-0x4]
22CB  89 46 e6                 mov    WORD PTR [bp-0x1a],ax
22CE  89 56 e8                 mov    WORD PTR [bp-0x18],dx
22D1  e8 6a 00                 call   0x233e
next_ele_:
22D4  b8 07 00                 mov    ax,0x7   ; continue with next element
22D7  e8 f0 fe                 call   0x21ca
22DA  72 56                    jb     0x2332
22DC  8b c8                    mov    cx,ax
22DE  23 ca                    and    cx,dx
22E0  41                       inc    cx
22E1  74 32                    je     0x2315
22E3  bb 08 00                 mov    bx,0x8
22E6  e8 d2 fd                 call   0x20bb
22E9  73 2a                    jae    0x2315
22EB  e8 48 00                 call   0x2336
22EE  e8 e5 f9                 call   0x1cd6
22F1  72 3f                    jb     0x2332
22F3  89 46 d6                 mov    WORD PTR [bp-0x2a],ax
22F6  89 56 d8                 mov    WORD PTR [bp-0x28],dx
22F9  e8 4c 00                 call   0x2348
22FC  c4 5e 10                 les    bx,DWORD PTR [bp+0x10]
22FF  06                       push   es
2300  53                       push   bx
2301  c4 5e 0c                 les    bx,DWORD PTR [bp+0xc]
2304  06                       push   es
2305  53                       push   bx
2306  c4 5e d6                 les    bx,DWORD PTR [bp-0x2a]
2309  06                       push   es
230A  53                       push   bx
230B  bb 62 1b                 mov    bx,0x1b62
230E  e8 5e 01                 call   0x246f
2311  72 1f                    jb     0x2332
2313  eb bf                    jmp    0x22d4
next_dom_2:
2315  b8 03 00                 mov    ax,0x3   ; next domain search
2318  e8 af fe                 call   0x21ca
231B  72 15                    jb     0x2332
231D  8b c8                    mov    cx,ax
231F  23 ca                    and    cx,dx
2321  41                       inc    cx
2322  74 08                    je     0x232c
2324  bb 04 00                 mov    bx,0x4
2327  e8 91 fd                 call   0x20bb
232A  72 99                    jb     0x22c5
No_More_dom:
232C  c4 5e 0c                 les    bx,DWORD PTR [bp+0xc]
232F  e8 f2 00                 call   0x2424
Some_Error:
2332  8d 66 fe                 lea    sp,[bp-0x2]
2335  c3                       ret
send_element_num:
2336  be 04 00                 mov    si,0x4   ; calculate and send element number
2339  e8 54 ff                 call   0x2290
233C  eb 0a                    jmp    0x2348
send_domain_num:
233E  be 00 00                 mov    si,0x0   ; calculate and send domain number
2341  e8 4c ff                 call   0x2290
2344  be 00 fd                 mov    si,0xfd00
2347  3d 33 f6                 cmp    ax,0xf633
len2CBB:
234A  55                       push   bp   ; encode length into CBB buffer
234B  8b ec                    mov    bp,sp
234D  56                       push   si
234E  52                       push   dx
234F  50                       push   ax
2350  be 04 00                 mov    si,0x4
wh_len:
2353  8a 42 f9                 mov    al,BYTE PTR [bp+si-0x7]
2356  0a c0                    or     al,al
2358  74 04                    je     0x235e
235A  3c 3f                    cmp    al,0x3f
235C  73 05                    jae    0x2363
wh_len2:
235E  4e                       dec    si
235F  72 02                    jb     0x2363
2361  75 f0                    jne    0x2353
wh_len3:
2363  d1 d6                    rcl    si,1
2365  e8 df fe                 call   0x2247
2368  8a 46 ff                 mov    al,BYTE PTR [bp-0x1]
236B  0a c0                    or     al,al
236D  74 03                    je     0x2372
236F  e8 38 00                 call   0x23aa
wh_len4_1:
2372  33 d2                    xor    dx,dx
2374  d1 ee                    shr    si,1
2376  8a 42 fa                 mov    al,BYTE PTR [bp+si-0x6]
2379  87 d6                    xchg   si,dx
237B  73 08                    jae    0x2385
237D  d0 e0                    shl    al,1
237F  d0 e0                    shl    al,1
2381  0a c2                    or     al,dl
2383  eb 10                    jmp    0x2395
wh_len4:
2385  b0 ff                    mov    al,0xff
2387  80 fa 04                 cmp    dl,0x4
238A  74 09                    je     0x2395
238C  8a c2                    mov    al,dl
238E  eb 05                    jmp    0x2395
wh_len5_1:
2390  8a 42 fa                 mov    al,BYTE PTR [bp+si-0x6]
2393  46                       inc    si
2394  4a                       dec    dx
wh_len5:
2395  e8 12 00                 call   0x23aa
2398  0b d2                    or     dx,dx
239A  75 f4                    jne    0x2390
239C  e8 be fe                 call   0x225d
239F  8b e5                    mov    sp,bp
23A1  5d                       pop    bp
23A2  c3                       ret
al_to_buf2:
23A3  50                       push   ax
23A4  52                       push   dx
23A5  e8 99 fe                 call   0x2241
23A8  5a                       pop    dx
23A9  58                       pop    ax
al2buf:
23AA  3b fb                    cmp    di,bx
23AC  74 f5                    je     0x23a3
23AE  aa                       stos   BYTE PTR es:[di],al
23AF  c3                       ret
gb_readbuf:
23B0  06                       push   es   ; read byte from callback buffer
23B1  57                       push   di
23B2  52                       push   dx
23B3  8b fe                    mov    di,si
23B5  e8 89 fe                 call   0x2241
23B8  8b f7                    mov    si,di
23BA  e3 2e                    jcxz   0x23ea
23BC  5a                       pop    dx
23BD  5f                       pop    di
23BE  07                       pop    es
gb:
23BF  3b f3                    cmp    si,bx
23C1  74 ed                    je     0x23b0
23C3  ac                       lods   al,BYTE PTR ds:[si]
23C4  c3                       ret
getnumber:
23C5  55                       push   bp   ; get 4-byte number from callback buffer
23C6  8b ec                    mov    bp,sp
23C8  1e                       push   ds
23C9  b8 04 00                 mov    ax,0x4
23CC  50                       push   ax
23CD  b0 00                    mov    al,0x0
23CF  50                       push   ax
23D0  50                       push   ax
23D1  e8 73 fe                 call   0x2247
23D4  8b f7                    mov    si,di
23D6  06                       push   es
23D7  1f                       pop    ds
23D8  16                       push   ss
23D9  07                       pop    es
23DA  8b fc                    mov    di,sp
23DC  e8 14 00                 call   0x23f3
23DF  8b fe                    mov    di,si
23E1  e8 79 fe                 call   0x225d
23E4  58                       pop    ax
23E5  5a                       pop    dx
23E6  5f                       pop    di
23E7  1f                       pop    ds
23E8  5d                       pop    bp
23E9  c3                       ret
gn_err:
23EA  8d 66 f6                 lea    sp,[bp-0xa]
23ED  c7 46 fc ff ff           mov    WORD PTR [bp-0x4],0xffff
23F2  c3                       ret
gtnmb:
23F3  e8 c9 ff                 call   0x23bf
23F6  3c fd                    cmp    al,0xfd
23F8  75 08                    jne    0x2402
23FA  c7 46 fc 00 00           mov    WORD PTR [bp-0x4],0x0
23FF  e8 bd ff                 call   0x23bf
gn_l1:
2402  ba 04 00                 mov    dx,0x4
2405  3c ff                    cmp    al,0xff
2407  75 08                    jne    0x2411
gn_l4:
2409  e8 b3 ff                 call   0x23bf
240C  aa                       stos   BYTE PTR es:[di],al
gn_l5:
240D  4a                       dec    dx
240E  75 f9                    jne    0x2409
2410  c3                       ret
gn_l3:
2411  3c fc                    cmp    al,0xfc
2413  73 d5                    jae    0x23ea
2415  4a                       dec    dx
2416  22 d0                    and    dl,al
2418  d0 e8                    shr    al,1
241A  d0 e8                    shr    al,1
241C  57                       push   di
241D  03 fa                    add    di,dx
241F  aa                       stos   BYTE PTR es:[di],al
2420  5f                       pop    di
2421  42                       inc    dx
2422  eb e9                    jmp    0x240d
do_back:
2424  06                       push   es   ; do_back: invoke CBB callback using switched stack
2425  53                       push   bx
2426  52                       push   dx
2427  1e                       push   ds
2428  56                       push   si
2429  55                       push   bp
242A  06                       push   es
242B  0e                       push   cs
242C  33 d2                    xor    dx,dx
242E  33 c9                    xor    cx,cx
2430  26 87 4f 02              xchg   WORD PTR es:[bx+0x2],cx
2434  26 c4 7f 08              les    di,DWORD PTR es:[bx+0x8]
2438  8c c6                    mov    si,es
243A  1f                       pop    ds
243B  07                       pop    es
243C  8c 16 5a 24              mov    WORD PTR ds:0x245a,ss
2440  89 26 5f 24              mov    WORD PTR ds:0x245f,sp
2444  8e 16 35 26              mov    ss,WORD PTR ds:0x2635
2448  8b 26 3a 26              mov    sp,WORD PTR ds:0x263a
244C  8b ec                    mov    bp,sp
244E  c5 6e 08                 lds    bp,DWORD PTR [bp+0x8]
2451  56                       push   si
2452  57                       push   di
2453  52                       push   dx
2454  51                       push   cx
2455  26 ff 5f 04              call   DWORD PTR es:[bx+0x4]
2459  bb 00 00                 mov    bx,0x0
245C  8e d3                    mov    ss,bx
245E  bc 00 00                 mov    sp,0x0
2461  5d                       pop    bp
2462  5e                       pop    si
2463  1f                       pop    ds
2464  5a                       pop    dx
2465  5b                       pop    bx
2466  07                       pop    es
2467  26 89 4f 0e              mov    WORD PTR es:[bx+0xe],cx
246B  26 89 07                 mov    WORD PTR es:[bx],ax
246E  c3                       ret
rw_cbb:
246F  55                       push   bp   ; rw_cbb: indirect call wrapper; RETF 0Ch
2470  55                       push   bp
2471  55                       push   bp
2472  8b ec                    mov    bp,sp
2474  ff d3                    call   bx
2476  8d 66 04                 lea    sp,[bp+0x4]
2479  5d                       pop    bp
247A  c2 0c 00                 ret    0xc

; END OF VERIFIED SECTION — next continuation begins after CS:247Ah.
