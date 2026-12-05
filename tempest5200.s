; ============================================================================
; TEMPEST for the Atari 5200 (CX5220) - 16K two-chip cartridge
; Disassembly of the Mar 15, 1984 prototype (Keithen Hayenga / Michael Kosaka).
; Chip 1 is addressed by the code at $6000-$7FFF, chip 2 at $8000-$9FFF.
;
;   ca65 -D FIXES=1 tempest5200.s && ld65 -C tempest5200.cfg ...   finished build
;   FIXES=0 rebuilds the original prototype byte-for-byte.
; ============================================================================
        .ifndef FIXES
FIXES   = 1
        .endif



        .setcpu "6502"
        .org    $6000

; ----------------------------------------------------------------------------
POKMSK          := $0000
RTCLOK          := $0001
CRITIC          := $0003
ATRACT          := $0004
SDLSTL          := $0005
SDLSTH          := $0006
SDMCTL          := $0007
PCOLR0          := $0008
PCOLR1          := $0009
PCOLR2          := $000A
PCOLR3          := $000B
COLOR0          := $000C
COLOR1          := $000D
COLOR2          := $000E
COLOR3          := $000F
COLOR4          := $0010
PADDL0          := $0011
VIMIRQ          := $0200
VVBLKI          := $0202
VVBLKD          := $0204
VDSLST          := $0206
VKYBDI          := $0208
VKYBDF          := $020A
VTRIGR          := $020C
VBRKOP          := $020E
HPOSP0_M0PF     := $C000
HPOSP1_M1PF     := $C001
HPOSP2_M2PF     := $C002
HPOSP3_M3PF     := $C003
HPOSM0_P0PF     := $C004
HPOSM1_P1PF     := $C005
HPOSM2_P2PF     := $C006
HPOSM3_P3PF     := $C007
SIZEP0_M0PL     := $C008
SIZEP1_M1PL     := $C009
SIZEP2_M2PL     := $C00A
SIZEP3_M3PL     := $C00B
SIZEM_P0PL      := $C00C
GRAFP0_P1PL     := $C00D
GRAFP1_P2PL     := $C00E
GRAFP2_P3PL     := $C00F
GRAFP3_TRIG0    := $C010
GRAFM_TRIG1     := $C011
COLPM0_TRIG2    := $C012
COLPM1_TRIG3    := $C013
COLPM2_PAL      := $C014
COLPM3          := $C015
COLPF0          := $C016
COLPF1          := $C017
COLPF2          := $C018
COLPF3          := $C019
COLBK           := $C01A
PRIOR           := $C01B
VDELAY          := $C01C
GRACTL          := $C01D
HITCLR          := $C01E
CONSOL          := $C01F
DMACTL          := $D400
CHACTL          := $D401
DLISTL          := $D402
DLISTH          := $D403
HSCROL          := $D404
VSCROL          := $D405
PMBASE          := $D407
CHBASE          := $D409
WSYNC           := $D40A
VCOUNT          := $D40B
PENH            := $D40C
PENV            := $D40D
NMIEN           := $D40E
NMIRES          := $D40F
AUDF1_POT0      := $E800
AUDC1_POT1      := $E801
AUDF2_POT2      := $E802
AUDC2_POT3      := $E803
AUDF3_POT4      := $E804
AUDC3_POT5      := $E805
AUDF4_POT6      := $E806
AUDC4_POT7      := $E807
AUDCTL_ALLPOT   := $E808
STIMER_KBCODE   := $E809
SKRES_RANDOM    := $E80A
POTGO           := $E80B
SEROUT          := $E80D
IRQEN_IRQST     := $E80E
SKCTL_SKSTAT    := $E80F
; ----------------------------------------------------------------------------
        .byte   $70,$70,$70,$42,$08,$23,$10,$02; 6000
        .byte   $10,$82,$4E,$80,$23,$0E,$0E,$0E; 6008
        .byte   $0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E; 6010
        .byte   $0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E; 6018
        .byte   $0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E; 6020
        .byte   $0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E; 6028
        .byte   $0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E; 6030
        .byte   $0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E; 6038
        .byte   $0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E; 6040
        .byte   $0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E; 6048
        .byte   $0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E; 6050
        .byte   $0E,$0E,$0E,$0E,$4E,$00,$30,$0E; 6058
        .byte   $0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E; 6060
        .byte   $0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E; 6068
        .byte   $0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E; 6070
        .byte   $0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E; 6078
        .byte   $0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E; 6080
        .byte   $0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E; 6088
        .byte   $0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E; 6090
        .byte   $0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E; 6098
        .byte   $0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E; 60A0
        .byte   $0E,$0E,$0E,$0E,$0E,$0E,$41,$00; 60A8
        .byte   $60,$70,$70,$70,$42,$08,$23,$10; 60B0
        .byte   $02,$30,$02,$70,$50,$C2,$D8,$0F; 60B8
        .byte   $4E,$00,$10,$0E,$0E,$0E,$0E,$0E; 60C0
        .byte   $0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E; 60C8
        .byte   $0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E; 60D0
        .byte   $0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E; 60D8
        .byte   $0E,$0E,$0E,$0E,$0E,$0E,$0E,$0E; 60E0
        .byte   $8E,$0E,$02,$10,$70,$70,$06,$40; 60E8
        .byte   $06,$40,$06,$40,$30,$47,$E8,$BF; 60F0
        .byte   $10,$42,$A4,$16,$41,$B1,$60; 60F8
; ----------------------------------------------------------------------------
        cld                             ; 60FF
        lda     $E8                     ; 6100
        beq     L6106                   ; 6102
        dec     $E8                     ; 6104
L6106:  lda     $0299                   ; 6106
        bmi     L610E                   ; 6109
        inc     $0299                   ; 610B
L610E:  jsr     L8271                   ; 610E
L6111:  pla                             ; 6111
        tay                             ; 6112
        pla                             ; 6113
        tax                             ; 6114
        pla                             ; 6115
        rti                             ; 6116

; ----------------------------------------------------------------------------
        pha                             ; 6117
        txa                             ; 6118
        pha                             ; 6119
        tya                             ; 611A
        pha                             ; 611B
        lda     VCOUNT                  ; 611C
        cmp     #$30                    ; 611F
        bcc     L612B                   ; 6121
        lda     #$96                    ; 6123
        ldx     #$0D                    ; 6125
        ldy     #$00                    ; 6127
        beq     L6134                   ; 6129
L612B:  lda     $029D                   ; 612B
        ldx     $029E                   ; 612E
        ldy     $029F                   ; 6131
L6134:  sta     WSYNC                   ; 6134
        sta     COLPF0                  ; 6137
        stx     COLPF1                  ; 613A
        sty     COLPF2                  ; 613D
        jmp     L6111                   ; 6140

; ----------------------------------------------------------------------------
        pha                             ; 6143
        txa                             ; 6144
        pha                             ; 6145
        bit     ATRACT                  ; 6146
        bmi     L6150                   ; 6148
        ldx     $19                     ; 614A
        lda     $1A                     ; 614C
        bne     L615D                   ; 614E
L6150:  lda     $19                     ; 6150
        eor     RTCLOK                  ; 6152
        and     #$F6                    ; 6154
        tax                             ; 6156
        lda     $1A                     ; 6157
        eor     RTCLOK                  ; 6159
        and     #$F6                    ; 615B
L615D:  sta     WSYNC                   ; 615D
        sta     COLPF1                  ; 6160
        stx     COLPF2                  ; 6163
        pla                             ; 6166
        tax                             ; 6167
        pla                             ; 6168
        rti                             ; 6169

; ----------------------------------------------------------------------------
        sei                             ; 616A
        ldx     #$00                    ; 616B
        stx     NMIEN                   ; 616D
        ldx     #$02                    ; 6170
        stx     SKCTL_SKSTAT            ; 6172
        stx     CHACTL                  ; 6175
        inx                             ; 6178
        stx     GRACTL                  ; 6179
        ldx     #$11                    ; 617C
        stx     PRIOR                   ; 617E
        lda     #$3E                    ; 6181
        sta     SDMCTL                  ; 6183
        lda     #$FF                    ; 6185
        sta     VVBLKD                  ; 6187
        lda     #$60                    ; 618A
        sta     $0205                   ; 618C
        lda     #$9A                    ; 618F
        sta     VTRIGR                  ; 6191
        lda     #$81                    ; 6194
        sta     $020D                   ; 6196
        lda     #$2B                    ; 6199
        sta     VKYBDF                  ; 619B
        lda     #$81                    ; 619E
        sta     $020B                   ; 61A0
        lda     #$04                    ; 61A3
        sta     CONSOL                  ; 61A5
        lda     #$0D                    ; 61A8
        sta     COLOR1                  ; 61AA
        lda     #$00                    ; 61AC
        sta     COLOR2                  ; 61AE
        sta     COLOR4                  ; 61B0
        lda     #$80                    ; 61B2
        sta     $1CF6                   ; 61B4
        asl     a                       ; 61B7
        sta     $1CF4                   ; 61B8
        sta     $1CF7                   ; 61BB
        lda     #$C0                    ; 61BE
        sta     NMIEN                   ; 61C0
        sta     POKMSK                  ; 61C3
        sta     IRQEN_IRQST             ; 61C5
        cli                             ; 61C8
        lda     #$01                    ; 61C9
        sta     $1CF8                   ; 61CB
        ldx     #$02                    ; 61CE
L61D0:  sta     $028E,x                 ; 61D0
        dex                             ; 61D3
        bpl     L61D0                   ; 61D4
        jsr     L662F                   ; 61D6
        lda     #$00                    ; 61D9
        sta     $1CF5                   ; 61DB
        sta     $0282                   ; 61DE
L61E1:  ldy     #$00                    ; 61E1
        sty     $029B                   ; 61E3
        sty     $029C                   ; 61E6
        iny                             ; 61E9
        jsr     L6541                   ; 61EA
        lda     #$00                    ; 61ED
        sta     NMIEN                   ; 61EF
        ldx     #$08                    ; 61F2
L61F4:  sta     COLPM0_TRIG2,x          ; 61F4
        dex                             ; 61F7
        bpl     L61F4                   ; 61F8
        lda     #$B1                    ; 61FA
        sta     SDLSTL                  ; 61FC
        lda     #$60                    ; 61FE
        sta     SDLSTH                  ; 6200
        lda     #$17                    ; 6202
        sta     VDSLST                  ; 6204
        lda     #$61                    ; 6207
        sta     $0207                   ; 6209
        jsr     L6414                   ; 620C
        jsr     L63F6                   ; 620F
        lda     #$C0                    ; 6212
        sta     NMIEN                   ; 6214
        lda     #$34                    ; 6217
        sta     COLOR3                  ; 6219
        jsr     L664D                   ; 621B
        jsr     L6431                   ; 621E
        lda     #$20                    ; 6221
        sta     $E7                     ; 6223
        lda     #$03                    ; 6225
        sta     $0820                   ; 6227
        sta     $0821                   ; 622A
L622D:  jsr     L66C8                   ; 622D
        dec     $0820                   ; 6230
        dec     $0821                   ; 6233
        bpl     L622D                   ; 6236
        inc     $0820                   ; 6238
        inc     $0821                   ; 623B
L623E:  lda     #$00                    ; 623E
        sta     ATRACT                  ; 6240
        jsr     L6674                   ; 6242
        bit     $1CF6                   ; 6245
        bvs     L627F                   ; 6248
        lda     #$00                    ; 624A
        ldx     #$08                    ; 624C
L624E:  sta     $0285,x                 ; 624E
        dex                             ; 6251
        bpl     L624E                   ; 6252
        ldx     #$04                    ; 6254
L6256:  sta     $2330,x                 ; 6256
        sta     $2352,x                 ; 6259
        dex                             ; 625C
        bpl     L6256                   ; 625D
        lda     #$10                    ; 625F
        sta     $2335                   ; 6261
        ldy     #$03                    ; 6264
        sty     $0283                   ; 6266
        bit     $1CF4                   ; 6269
        bvs     L6271                   ; 626C
        lda     #$00                    ; 626E
        tay                             ; 6270
L6271:  sty     $0284                   ; 6271
        sta     $2357                   ; 6274
        jsr     L6516                   ; 6277
        ldy     #$01                    ; 627A
        jsr     L6541                   ; 627C
L627F:  lda     $E8                     ; 627F
        bne     L62E3                   ; 6281
        lda     #$14                    ; 6283
        sta     $E8                     ; 6285
        bit     $1CF6                   ; 6287
        bvc     L629F                   ; 628A
        dec     $029C                   ; 628C
        bpl     L629F                   ; 628F
        lda     #$05                    ; 6291
        sta     $029C                   ; 6293
        lda     $029B                   ; 6296
        eor     #$02                    ; 6299
        tay                             ; 629B
        jsr     L6541                   ; 629C
L629F:  jsr     L81A6                   ; 629F
        beq     L62DD                   ; 62A2
        bpl     L62C1                   ; 62A4
        ldy     $0820                   ; 62A6
        beq     L62B3                   ; 62A9
        dec     $0820                   ; 62AB
        dec     $0821                   ; 62AE
        bpl     L62DD                   ; 62B1
L62B3:  ldy     $0821                   ; 62B3
        beq     L62DD                   ; 62B6
        dec     $0821                   ; 62B8
        jsr     L67CB                   ; 62BB
        jmp     L62DD                   ; 62BE

; ----------------------------------------------------------------------------
L62C1:  ldy     $0820                   ; 62C1
        cpy     #$03                    ; 62C4
        beq     L62D0                   ; 62C6
        inc     $0820                   ; 62C8
        inc     $0821                   ; 62CB
        bpl     L62DD                   ; 62CE
L62D0:  ldy     $0821                   ; 62D0
        cpy     #$1B                    ; 62D3
        beq     L62DD                   ; 62D5
        inc     $0821                   ; 62D7
        jsr     L6812                   ; 62DA
L62DD:  ldy     $0820                   ; 62DD
        jsr     L6468                   ; 62E0
L62E3:  lda     #$01                    ; 62E3
        bit     $1CF6                   ; 62E5
        bvc     L62F1                   ; 62E8
        beq     L62F3                   ; 62EA
        sta     $1CF6                   ; 62EC
        bne     L6333                   ; 62EF
L62F1:  bpl     L62F6                   ; 62F1
L62F3:  jmp     L623E                   ; 62F3

; ----------------------------------------------------------------------------
L62F6:  lda     #$00                    ; 62F6
        sta     $1CF5                   ; 62F8
        ldx     #$1F                    ; 62FB
L62FD:  sta     $02A0,x                 ; 62FD
        dex                             ; 6300
        bpl     L62FD                   ; 6301
        ldx     $0821                   ; 6303
        lda     L68A7,x                 ; 6306
        sta     $0295                   ; 6309
        lda     L688B,x                 ; 630C
        sta     $0296                   ; 630F
        lda     L686F,x                 ; 6312
        sta     $0282                   ; 6315
        jsr     L6EAC                   ; 6318
        sta     $34                     ; 631B
        tay                             ; 631D
        lda     L8D1C,y                 ; 631E
        sta     $1CE8                   ; 6321
        lda     #$40                    ; 6324
        sta     $E3                     ; 6326
        sta     $E4                     ; 6328
        lda     #$A0                    ; 632A
        sta     $E4                     ; 632C
        sta     $E5                     ; 632E
        .if FIXES
        jsr     NEWGAME                 ; init 2nd player save area
        .else
        jsr     L63FC                   ; 6330
        .endif
L6333:  ldy     #$00                    ; 6333
        sty     NMIEN                   ; 6335
        sty     $E7                     ; 6338
        iny                             ; 633A
        sty     $029C                   ; 633B
        lda     #$00                    ; 633E
        sta     SDLSTL                  ; 6340
        lda     #$60                    ; 6342
        sta     SDLSTH                  ; 6344
        lda     #$43                    ; 6346
        sta     VDSLST                  ; 6348
        lda     #$61                    ; 634B
        sta     $0207                   ; 634D
        lda     #$C0                    ; 6350
        sta     NMIEN                   ; 6352
        jsr     L6414                   ; 6355
        lsr     $1CF6                   ; 6358
        bcs     L637A                   ; 635B
        lda     #$0F                    ; 635D
        sta     $37                     ; 635F
        lda     #$02                    ; 6361
        sta     $38                     ; 6363
        sta     $1CFA                   ; 6365
L6368:  lda     $1CFA                   ; 6368
        beq     L6377                   ; 636B
        jsr     L6E2F                   ; 636D
        lda     #$00                    ; 6370
        sta     $1CFA                   ; 6372
        beq     L637A                   ; 6375
        .if FIXES
L6377:  jsr     WARP                    ; spike check before next level
        .else
L6377:  jsr     L6E0F                   ; 6377
        .endif
L637A:  lda     #$03                    ; 637A
        sta     $E8                     ; 637C
        ldy     $029C                   ; 637E
        beq     L638C                   ; 6381
        dey                             ; 6383
        sty     $029C                   ; 6384
        bne     L638C                   ; 6387
        jsr     L6541                   ; 6389
L638C:  bit     $1CF6                   ; 638C
        bpl     L6394                   ; 638F
        jmp     L61E1                   ; 6391

; ----------------------------------------------------------------------------
L6394:  bvc     L63A2                   ; 6394
        ldy     #$02                    ; 6396
        sty     $029C                   ; 6398
        iny                             ; 639B
        jsr     L6541                   ; 639C
        jmp     L637A                   ; 639F

; ----------------------------------------------------------------------------
L63A2:  lda     #$00                    ; 63A2
        sta     ATRACT                  ; 63A4
        jsr     L73A0                   ; 63A6
        .if FIXES
        jsr     ZAPCHK                  ; Superzapper (was: disabled spike demo)
        .else
        jsr     L7C65                   ; 63A9
        .endif
        jsr     L74AD                   ; 63AC
        jsr     L64AC                   ; 63AF
        jsr     L759F                   ; 63B2
        ldy     $1CFA                   ; 63B5
        beq     L63C9                   ; 63B8
L63BA:  bit     $1CF7                   ; 63BA
        bmi     L63C2                   ; 63BD
        .if FIXES
        jmp     DEATH                   ; lose a life (was: sound only)
        .else
        jsr     L7359                   ; 63BF
        .endif
L63C2:  lda     #$00                    ; 63C2
        sta     $1CFA                   ; 63C4
        beq     L63D1                   ; 63C7
L63C9:  jsr     L6F1D                   ; 63C9
        ldy     $1CFA                   ; 63CC
        bne     L63BA                   ; 63CF
L63D1:  lda     $1CE8                   ; 63D1
        ora     $1CE9                   ; 63D4
        ora     $1CEB                   ; 63D7
        .if FIXES
        ora     $1CEC                   ; pulsars must be cleared too
        .else
        ora     $1CED                   ; 63DA
        .endif
        ora     $1CEE                   ; 63DD
        bne     L63E5                   ; 63E0
        jmp     L6368                   ; 63E2

; ----------------------------------------------------------------------------
L63E5:  ldy     $1CF9                   ; 63E5
        beq     L63ED                   ; 63E8
        dec     $1CF9                   ; 63EA
L63ED:  lda     $E8                     ; 63ED
        bne     L63ED                   ; 63EF
        inc     $E9                     ; 63F1
        jmp     L637A                   ; 63F3

; ----------------------------------------------------------------------------
L63F6:  lda     #$03                    ; 63F6
        sta     $23                     ; 63F8
        bne     L6400                   ; 63FA
L63FC:  lda     #$23                    ; 63FC
        sta     $23                     ; 63FE
L6400:  lda     #$80                    ; 6400
        sta     $22                     ; 6402
        ldx     #$19                    ; 6404
        lda     #$00                    ; 6406
        tay                             ; 6408
L6409:  sta     ($22),y                 ; 6409
        iny                             ; 640B
        bne     L6409                   ; 640C
        inc     $23                     ; 640E
        dex                             ; 6410
        bne     L6409                   ; 6411
        rts                             ; 6413

; ----------------------------------------------------------------------------
L6414:  lda     #$03                    ; 6414
        sta     $23                     ; 6416
        lda     #$00                    ; 6418
        sta     $22                     ; 641A
        ldy     #$08                    ; 641C
L641E:  sta     $BFFF,y                 ; 641E
        dey                             ; 6421
        bne     L641E                   ; 6422
        ldx     #$05                    ; 6424
L6426:  sta     ($22),y                 ; 6426
        iny                             ; 6428
        bne     L6426                   ; 6429
        inc     $23                     ; 642B
        dex                             ; 642D
        bne     L6426                   ; 642E
        rts                             ; 6430

; ----------------------------------------------------------------------------
L6431:  ldx     #$02                    ; 6431
        ldy     #$1C                    ; 6433
        lda     #$01                    ; 6435
L6437:  sty     PCOLR0,x                ; 6437
        sta     SIZEP0_M0PL,x           ; 6439
        dex                             ; 643C
        bpl     L6437                   ; 643D
        ldx     #$3B                    ; 643F
L6441:  lda     #$80                    ; 6441
        sta     $0449,x                 ; 6443
        lda     #$01                    ; 6446
        sta     $0649,x                 ; 6448
        dex                             ; 644B
        bne     L6441                   ; 644C
        ldx     #$01                    ; 644E
        lda     #$FF                    ; 6450
L6452:  sta     $0448,x                 ; 6452
        sta     $0548,x                 ; 6455
        sta     $0648,x                 ; 6458
        sta     $0485,x                 ; 645B
        sta     $0585,x                 ; 645E
        sta     $0685,x                 ; 6461
        dex                             ; 6464
        bpl     L6452                   ; 6465
        rts                             ; 6467

; ----------------------------------------------------------------------------
L6468:  lda     L647A,y                 ; 6468
        sta     HPOSP0_M0PF             ; 646B
        clc                             ; 646E
        adc     #$10                    ; 646F
        sta     HPOSP1_M1PF             ; 6471
        adc     #$08                    ; 6474
        sta     HPOSP2_M2PF             ; 6476
        rts                             ; 6479

; ----------------------------------------------------------------------------
L647A:  .byte   $30,$58,$80,$A8         ; 647A
L647E:  .byte   $00,$00,$01,$01,$02,$02,$05,$07; 647E
L6486:  .byte   $01,$50,$00,$50,$00,$50,$00,$50; 6486
; ----------------------------------------------------------------------------
L648E:  sed                             ; 648E
        clc                             ; 648F
        lda     $028B                   ; 6490
        adc     L6486,y                 ; 6493
        sta     $028B                   ; 6496
        lda     $028C                   ; 6499
        adc     L647E,y                 ; 649C
        sta     $028C                   ; 649F
        lda     $028D                   ; 64A2
        adc     #$00                    ; 64A5
        sta     $028D                   ; 64A7
        cld                             ; 64AA
        rts                             ; 64AB

; ----------------------------------------------------------------------------
L64AC:  lda     #$23                    ; 64AC
        sta     $23                     ; 64AE
        lda     #$30                    ; 64B0
        bit     $1CF5                   ; 64B2
        bpl     L64BA                   ; 64B5
        clc                             ; 64B7
        adc     #$22                    ; 64B8
L64BA:  sta     $22                     ; 64BA
        ldy     #$00                    ; 64BC
        sty     $F4                     ; 64BE
        sty     $F5                     ; 64C0
        ldx     #$02                    ; 64C2
L64C4:  lda     $028B,x                 ; 64C4
        cmp     $028E,x                 ; 64C7
        beq     L64DE                   ; 64CA
        bcc     L64E1                   ; 64CC
        dec     $F5                     ; 64CE
        lda     #$80                    ; 64D0
        sta     $1CFB                   ; 64D2
L64D5:  lda     $028B,x                 ; 64D5
        sta     $028E,x                 ; 64D8
        dex                             ; 64DB
        bpl     L64D5                   ; 64DC
L64DE:  dex                             ; 64DE
        bpl     L64C4                   ; 64DF
L64E1:  ldx     #$02                    ; 64E1
L64E3:  lda     $028B,x                 ; 64E3
        pha                             ; 64E6
        lsr     a                       ; 64E7
        lsr     a                       ; 64E8
        lsr     a                       ; 64E9
        lsr     a                       ; 64EA
        jsr     L64FD                   ; 64EB
        txa                             ; 64EE
        bne     L64F3                   ; 64EF
        dec     $F4                     ; 64F1
L64F3:  pla                             ; 64F3
        and     #$0F                    ; 64F4
        jsr     L64FD                   ; 64F6
        dex                             ; 64F9
        bpl     L64E3                   ; 64FA
        rts                             ; 64FC

; ----------------------------------------------------------------------------
L64FD:  beq     L6505                   ; 64FD
        ora     #$10                    ; 64FF
        dec     $F4                     ; 6501
        bmi     L650B                   ; 6503
L6505:  bit     $F4                     ; 6505
        bpl     L650B                   ; 6507
        lda     #$10                    ; 6509
L650B:  sta     ($22),y                 ; 650B
        bit     $F5                     ; 650D
        bpl     L6514                   ; 650F
        sta     $2317,y                 ; 6511
L6514:  iny                             ; 6514
        rts                             ; 6515

; ----------------------------------------------------------------------------
L6516:  ldy     #$06                    ; 6516
        ldx     #$01                    ; 6518
L651A:  cpx     $0283                   ; 651A
        bcc     L6525                   ; 651D
        beq     L6525                   ; 651F
        lda     #$00                    ; 6521
        beq     L6527                   ; 6523
L6525:  lda     #$7B                    ; 6525
L6527:  sta     $2336,x                 ; 6527
        cpx     $0284                   ; 652A
        bcc     L6535                   ; 652D
        beq     L6535                   ; 652F
        lda     #$00                    ; 6531
        beq     L6537                   ; 6533
L6535:  lda     #$7B                    ; 6535
L6537:  sta     $234A,y                 ; 6537
        dey                             ; 653A
        inx                             ; 653B
        cpx     #$08                    ; 653C
        bcc     L651A                   ; 653E
        rts                             ; 6540

; ----------------------------------------------------------------------------
L6541:  cpy     $029B                   ; 6541
        beq     L658B                   ; 6544
        sty     $029B                   ; 6546
        lda     #$00                    ; 6549
        ldx     #$27                    ; 654B
L654D:  sta     $2358,x                 ; 654D
        dex                             ; 6550
        bpl     L654D                   ; 6551
        ldx     L6626,y                 ; 6553
        lda     L661D,y                 ; 6556
        sta     $27                     ; 6559
        lsr     a                       ; 655B
        eor     #$FF                    ; 655C
        sec                             ; 655E
        adc     #$13                    ; 655F
        tay                             ; 6561
L6562:  lda     L658C,x                 ; 6562
        sta     $2358,y                 ; 6565
        inx                             ; 6568
        iny                             ; 6569
        dec     $27                     ; 656A
        bpl     L6562                   ; 656C
        lda     $029B                   ; 656E
        bne     L658B                   ; 6571
        lda     $0282                   ; 6573
        and     #$0F                    ; 6576
        ora     #$10                    ; 6578
        sta     $236F                   ; 657A
        lda     $0282                   ; 657D
        lsr     a                       ; 6580
        lsr     a                       ; 6581
        lsr     a                       ; 6582
        lsr     a                       ; 6583
        beq     L658B                   ; 6584
        ora     #$10                    ; 6586
        sta     $236E                   ; 6588
L658B:  rts                             ; 658B

; ----------------------------------------------------------------------------
L658C:  .byte   $2C,$25,$36,$25,$2C,$00,$00,$00; 658C
        .byte   $33,$25,$34,$00,$2C,$25,$36,$25; 6594
        .byte   $2C,$00,$21,$2E,$24,$00,$30,$32; 659C
        .byte   $25,$33,$33,$00,$33,$34,$21,$32; 65A4
        .byte   $34,$00,$26,$2F,$32,$00,$2E,$25; 65AC
        .byte   $37,$00,$27,$21,$2D,$25,$27,$21; 65B4
        .byte   $2D,$25,$00,$2F,$36,$25,$32,$30; 65BC
        .byte   $32,$25,$33,$33,$00,$30,$21,$35; 65C4
        .byte   $33,$25,$00,$34,$2F,$00,$23,$2F; 65CC
        .byte   $2E,$34,$29,$2E,$35,$25,$00,$27; 65D4
        .byte   $21,$2D,$25,$30,$2C,$21,$39,$25; 65DC
        .byte   $32,$00,$11,$30,$2C,$21,$39,$25; 65E4
        .byte   $32,$00,$12,$33,$35,$30,$25,$32; 65EC
        .byte   $3A,$21,$30,$30,$25,$32,$00,$32; 65F4
        .byte   $25,$23,$28,$21,$32,$27,$25,$24; 65FC
        .byte   $80,$A1,$B6,$AF,$A9,$A4,$80,$B3; 6604
        .byte   $B0,$A9,$AB,$A5,$B3,$80,$80,$80; 660C
        .byte   $80,$A2,$AF,$AE,$B5,$B3,$80,$80; 6614
        .byte   $80                     ; 661C
L661D:  .byte   $07,$25,$08,$1B,$07,$07,$14,$0D; 661D
        .byte   $0A                     ; 6625
L6626:  .byte   $00,$08,$2E,$37,$53,$5B,$63,$78; 6626
        .byte   $86                     ; 662E
; ----------------------------------------------------------------------------
L662F:  ldx     #$4F                    ; 662F
        lda     #$00                    ; 6631
L6633:  sta     $2308,x                 ; 6633
        dex                             ; 6636
        bpl     L6633                   ; 6637
        ldx     #$07                    ; 6639
L663B:  lda     L6645,x                 ; 663B
        sta     $2318,x                 ; 663E
        dex                             ; 6641
        bpl     L663B                   ; 6642
        rts                             ; 6644

; ----------------------------------------------------------------------------
L6645:  .byte   $11,$10,$11,$10,$11,$00,$28,$29; 6645
; ----------------------------------------------------------------------------
L664D:  lda     #$CA                    ; 664D
        sta     $1695                   ; 664F
        lda     #$C3                    ; 6652
        sta     $166D                   ; 6654
        ldx     #$06                    ; 6657
L6659:  lda     L6699,x                 ; 6659
        sta     $1681,x                 ; 665C
        lda     L66A0,x                 ; 665F
        sta     $1672,x                 ; 6662
        dex                             ; 6665
        bpl     L6659                   ; 6666
        ldx     #$13                    ; 6668
L666A:  lda     L66B4,x                 ; 666A
        sta     $16AE,x                 ; 666D
        dex                             ; 6670
        bpl     L666A                   ; 6671
        rts                             ; 6673

; ----------------------------------------------------------------------------
L6674:  ldy     #$11                    ; 6674
        bit     $1CF4                   ; 6676
        bvc     L667C                   ; 6679
        iny                             ; 667B
L667C:  sty     $1670                   ; 667C
        ldy     #$06                    ; 667F
        ldx     #$07                    ; 6681
        lda     $1CF8                   ; 6683
        and     #$01                    ; 6686
        sta     $1CF8                   ; 6688
        bne     L668E                   ; 668B
        tax                             ; 668D
L668E:  lda     L66A6,x                 ; 668E
        sta     $1698,y                 ; 6691
        inx                             ; 6694
        dey                             ; 6695
        bpl     L668E                   ; 6696
        rts                             ; 6698

; ----------------------------------------------------------------------------
L6699:  .byte   $D0,$00,$00,$24,$25,$2D,$2F; 6699
L66A0:  .byte   $30,$2C,$21,$39,$25,$32 ; 66A0
L66A6:  .byte   $00,$25,$23,$29,$36,$2F,$2E,$32; 66A6
        .byte   $21,$2C,$35,$27,$25,$32 ; 66AE
L66B4:  .byte   $08,$23,$09,$00,$2D,$23,$2D,$2C; 66B4
        .byte   $38,$38,$38,$29,$36,$00,$00,$21; 66BC
        .byte   $34,$21,$32,$29         ; 66C4
; ----------------------------------------------------------------------------
L66C8:  ldy     $0820                   ; 66C8
        clc                             ; 66CB
        lda     #$D8                    ; 66CC
        adc     L685B,y                 ; 66CE
        sta     $22                     ; 66D1
        lda     #$0F                    ; 66D3
        adc     #$00                    ; 66D5
        sta     $23                     ; 66D7
        ldy     #$00                    ; 66D9
        sty     $F4                     ; 66DB
        sty     $F5                     ; 66DD
        ldx     $0821                   ; 66DF
        bne     L66FB                   ; 66E2
        ldy     #$04                    ; 66E4
        txa                             ; 66E6
        sta     $0FDC                   ; 66E7
L66EA:  sta     $1642,y                 ; 66EA
        dey                             ; 66ED
        bpl     L66EA                   ; 66EE
        ldy     #$10                    ; 66F0
        sty     $1647                   ; 66F2
        iny                             ; 66F5
        sty     $0FDD                   ; 66F6
        bne     L6746                   ; 66F9
L66FB:  lda     L686F,x                 ; 66FB
        pha                             ; 66FE
        lsr     a                       ; 66FF
        lsr     a                       ; 6700
        lsr     a                       ; 6701
        lsr     a                       ; 6702
        jsr     L64FD                   ; 6703
        pla                             ; 6706
        and     #$0F                    ; 6707
        jsr     L64FD                   ; 6709
        clc                             ; 670C
        lda     $22                     ; 670D
        adc     #$66                    ; 670F
        sta     $22                     ; 6711
        lda     $23                     ; 6713
        adc     #$06                    ; 6715
        sta     $23                     ; 6717
        ldy     #$00                    ; 6719
        sty     $F4                     ; 671B
        lda     L688B,x                 ; 671D
        pha                             ; 6720
        lsr     a                       ; 6721
        lsr     a                       ; 6722
        lsr     a                       ; 6723
        lsr     a                       ; 6724
        jsr     L64FD                   ; 6725
        pla                             ; 6728
        and     #$0F                    ; 6729
        jsr     L64FD                   ; 672B
        lda     L68A7,x                 ; 672E
        pha                             ; 6731
        lsr     a                       ; 6732
        lsr     a                       ; 6733
        lsr     a                       ; 6734
        lsr     a                       ; 6735
        jsr     L64FD                   ; 6736
        pla                             ; 6739
        and     #$0F                    ; 673A
        jsr     L64FD                   ; 673C
        lda     #$10                    ; 673F
        sta     ($22),y                 ; 6741
        iny                             ; 6743
        sta     ($22),y                 ; 6744
L6746:  lda     L686F,x                 ; 6746
        jsr     L6EAC                   ; 6749
        pha                             ; 674C
        lsr     a                       ; 674D
        lsr     a                       ; 674E
        lsr     a                       ; 674F
        lsr     a                       ; 6750
        tax                             ; 6751
        ldy     L6863,x                 ; 6752
        lda     L6869,y                 ; 6755
        sta     $1E                     ; 6758
        lda     L68C3,x                 ; 675A
        sta     $029D,y                 ; 675D
        ldy     $0820                   ; 6760
        lda     L685F,y                 ; 6763
        sta     $F5                     ; 6766
        pla                             ; 6768
        and     #$0F                    ; 6769
        pha                             ; 676B
        asl     a                       ; 676C
        asl     a                       ; 676D
        asl     a                       ; 676E
        asl     a                       ; 676F
        tay                             ; 6770
        ldx     #$0F                    ; 6771
        stx     $32                     ; 6773
L6775:  lda     L86DB,y                 ; 6775
        lsr     a                       ; 6778
        lsr     a                       ; 6779
        clc                             ; 677A
        adc     $F5                     ; 677B
        sta     $0800,x                 ; 677D
        lda     L87DB,y                 ; 6780
        lsr     a                       ; 6783
        lsr     a                       ; 6784
        clc                             ; 6785
        adc     #$50                    ; 6786
        sta     $0810,x                 ; 6788
        iny                             ; 678B
        dex                             ; 678C
        bpl     L6775                   ; 678D
L678F:  ldx     $32                     ; 678F
        lda     $07FF,x                 ; 6791
        sta     $29                     ; 6794
        lda     $080F,x                 ; 6796
        sta     $2B                     ; 6799
        lda     $0800,x                 ; 679B
        sta     $28                     ; 679E
        lda     $0810,x                 ; 67A0
        sta     $2A                     ; 67A3
        jsr     L7F04                   ; 67A5
        dec     $32                     ; 67A8
        bne     L678F                   ; 67AA
        pla                             ; 67AC
        tax                             ; 67AD
        lda     L6DFF,x                 ; 67AE
        bpl     L67CA                   ; 67B1
        lda     $0800                   ; 67B3
        sta     $28                     ; 67B6
        lda     $0810                   ; 67B8
        sta     $2A                     ; 67BB
        lda     $080F                   ; 67BD
        sta     $29                     ; 67C0
        lda     $081F                   ; 67C2
        sta     $2B                     ; 67C5
        jmp     L7F04                   ; 67C7

; ----------------------------------------------------------------------------
L67CA:  rts                             ; 67CA

; ----------------------------------------------------------------------------
L67CB:  lda     #$D8                    ; 67CB
        sta     $20                     ; 67CD
        lda     #$0F                    ; 67CF
        sta     $21                     ; 67D1
        lda     #$E2                    ; 67D3
        sta     $22                     ; 67D5
        lda     #$0F                    ; 67D7
        sta     $23                     ; 67D9
        lda     #$29                    ; 67DB
        sta     $32                     ; 67DD
L67DF:  ldy     #$1D                    ; 67DF
L67E1:  lda     ($20),y                 ; 67E1
        sta     ($22),y                 ; 67E3
        dey                             ; 67E5
        bpl     L67E1                   ; 67E6
        lda     #$00                    ; 67E8
        ldy     #$09                    ; 67EA
L67EC:  sta     ($20),y                 ; 67EC
        dey                             ; 67EE
        bpl     L67EC                   ; 67EF
        clc                             ; 67F1
        lda     $22                     ; 67F2
        adc     #$28                    ; 67F4
        sta     $22                     ; 67F6
        lda     $23                     ; 67F8
        adc     #$00                    ; 67FA
        sta     $23                     ; 67FC
        clc                             ; 67FE
        lda     $20                     ; 67FF
        adc     #$28                    ; 6801
        sta     $20                     ; 6803
        lda     $21                     ; 6805
        adc     #$00                    ; 6807
        sta     $21                     ; 6809
        dec     $32                     ; 680B
        bpl     L67DF                   ; 680D
        jmp     L66C8                   ; 680F

; ----------------------------------------------------------------------------
L6812:  lda     #$D8                    ; 6812
        sta     $22                     ; 6814
        lda     #$0F                    ; 6816
        sta     $23                     ; 6818
        lda     #$E2                    ; 681A
        sta     $20                     ; 681C
        lda     #$0F                    ; 681E
        sta     $21                     ; 6820
        lda     #$29                    ; 6822
        sta     $32                     ; 6824
L6826:  ldy     #$00                    ; 6826
L6828:  lda     ($20),y                 ; 6828
        sta     ($22),y                 ; 682A
        iny                             ; 682C
        cpy     #$1E                    ; 682D
        bne     L6828                   ; 682F
        lda     #$00                    ; 6831
L6833:  sta     ($22),y                 ; 6833
        iny                             ; 6835
        cpy     #$28                    ; 6836
        bne     L6833                   ; 6838
        clc                             ; 683A
        lda     $22                     ; 683B
        adc     #$28                    ; 683D
        sta     $22                     ; 683F
        lda     $23                     ; 6841
        adc     #$00                    ; 6843
        sta     $23                     ; 6845
        clc                             ; 6847
        lda     $20                     ; 6848
        adc     #$28                    ; 684A
        sta     $20                     ; 684C
        lda     $21                     ; 684E
        adc     #$00                    ; 6850
        sta     $21                     ; 6852
        dec     $32                     ; 6854
        bpl     L6826                   ; 6856
        jmp     L66C8                   ; 6858

; ----------------------------------------------------------------------------
L685B:  .byte   $04,$0E,$18,$22         ; 685B
L685F:  .byte   $00,$28,$50,$78         ; 685F
L6863:  .byte   $00,$01,$02,$00,$01,$02 ; 6863
L6869:  .byte   $55,$AA,$FF,$55,$AA,$FF ; 6869
L686F:  .byte   $01,$03,$05,$07,$09,$11,$13,$15; 686F
        .byte   $17,$20,$22,$24,$26,$28,$31,$33; 6877
        .byte   $36,$40,$44,$47,$49,$52,$56,$60; 687F
        .byte   $63,$65,$73,$81         ; 6887
L688B:  .byte   $00,$00,$01,$03,$05,$07,$09,$11; 688B
        .byte   $13,$15,$17,$18,$20,$22,$24,$26; 6893
        .byte   $30,$34,$38,$41,$43,$47,$53,$58; 689B
        .byte   $62,$65,$76,$89         ; 68A3
L68A7:  .byte   $00,$60,$60,$20,$40,$40,$40,$40; 68A7
        .byte   $40,$20,$00,$80,$80,$60,$80,$60; 68AF
        .byte   $00,$00,$20,$50,$90,$20,$10,$10; 68B7
        .byte   $40,$60,$60,$80         ; 68BF
L68C3:  .byte   $94,$34,$18,$AC,$04,$C6,$C6; 68C3
; ----------------------------------------------------------------------------
L68CA:  lda     #$80                    ; 68CA
        sta     $1CE7                   ; 68CC
        asl     a                       ; 68CF
        sta     $1C98                   ; 68D0
        sta     $1C99                   ; 68D3
        sta     $1CEC                   ; 68D6
        sta     $1CEA                   ; 68D9
        sta     $1CEB                   ; 68DC
        sta     $1CE9                   ; 68DF
        sta     $1CED                   ; 68E2
        sta     $1CEE                   ; 68E5
        sta     $1CEF                   ; 68E8
        sta     $1CF2                   ; 68EB
        ldy     #$09                    ; 68EE
L68F0:  sta     $1CBC,y                 ; 68F0
        dey                             ; 68F3
        bpl     L68F0                   ; 68F4
        ldy     #$07                    ; 68F6
L68F8:  sta     $1C90,y                 ; 68F8
        dey                             ; 68FB
        bpl     L68F8                   ; 68FC
        ldy     #$10                    ; 68FE
L6900:  sta     $1C7F,y                 ; 6900
        dey                             ; 6903
        bne     L6900                   ; 6904
L6906:  sta     $3F00,y                 ; 6906
        dey                             ; 6909
        bne     L6906                   ; 690A
        ldy     $34                     ; 690C
        cpy     #$42                    ; 690E
        lda     L8D7F,y                 ; 6910
        bcc     L691D                   ; 6913
        tya                             ; 6915
        lsr     a                       ; 6916
        lda     #$A0                    ; 6917
        bcc     L691D                   ; 6919
        lda     #$BF                    ; 691B
L691D:  sta     $1CF0                   ; 691D
        tya                             ; 6920
        lsr     a                       ; 6921
        lsr     a                       ; 6922
        lsr     a                       ; 6923
        lsr     a                       ; 6924
        sta     $35                     ; 6925
        tax                             ; 6927
        lda     L8BEB,x                 ; 6928
        sta     $19                     ; 692B
        lda     L8BF2,x                 ; 692D
        sta     $1A                     ; 6930
        lda     L8BF9,x                 ; 6932
        sta     COLOR0                  ; 6935
        lda     L8C00,x                 ; 6937
        sta     $1C                     ; 693A
        lda     L8C07,x                 ; 693C
        sta     $1B                     ; 693F
        lda     L8C15,x                 ; 6941
        sta     $1F                     ; 6944
        lda     #$0A                    ; 6946
        sta     $1D                     ; 6948
        tya                             ; 694A
        and     #$0F                    ; 694B
        sta     $36                     ; 694D
        tax                             ; 694F
        ldy     L6DFF,x                 ; 6950
        sty     $3C                     ; 6953
        ldy     L8BDB,x                 ; 6955
        sty     $30                     ; 6958
        asl     a                       ; 695A
        asl     a                       ; 695B
        asl     a                       ; 695C
        asl     a                       ; 695D
        tay                             ; 695E
        ldx     #$0F                    ; 695F
L6961:  lda     L88DB,y                 ; 6961
        sta     $3E,x                   ; 6964
        lda     L86DB,y                 ; 6966
        sta     $60,x                   ; 6969
        lda     L89DB,y                 ; 696B
        sta     $4F,x                   ; 696E
        lda     L87DB,y                 ; 6970
        sta     $71,x                   ; 6973
        lda     L8ADB,y                 ; 6975
        pha                             ; 6978
        and     #$0F                    ; 6979
        sta     $1CAB,x                 ; 697B
        pla                             ; 697E
        lsr     a                       ; 697F
        lsr     a                       ; 6980
        lsr     a                       ; 6981
        lsr     a                       ; 6982
        sta     $1C9A,x                 ; 6983
        iny                             ; 6986
        dex                             ; 6987
        bpl     L6961                   ; 6988
        lda     $4D                     ; 698A
        sta     $3D                     ; 698C
        lda     $5E                     ; 698E
        sta     $4E                     ; 6990
        lda     $6F                     ; 6992
        sta     $5F                     ; 6994
        lda     $80                     ; 6996
        sta     $70                     ; 6998
        lda     $1CAB                   ; 699A
        sta     $1CBB                   ; 699D
        lda     $1CBA                   ; 69A0
        sta     $1CAA                   ; 69A3
        lda     $35                     ; 69A6
        beq     L69C6                   ; 69A8
        cmp     #$01                    ; 69AA
        bne     L69B7                   ; 69AC
        lda     $36                     ; 69AE
        lsr     a                       ; 69B0
        bcs     L69C0                   ; 69B1
        lda     #$00                    ; 69B3
        beq     L69C6                   ; 69B5
L69B7:  cmp     #$02                    ; 69B7
        bne     L69C4                   ; 69B9
        lda     $36                     ; 69BB
        lsr     a                       ; 69BD
        bcs     L69C4                   ; 69BE
L69C0:  lda     #$08                    ; 69C0
        bne     L69C6                   ; 69C2
L69C4:  lda     #$80                    ; 69C4
L69C6:  sta     $1CF1                   ; 69C6
        lda     #$3D                    ; 69C9
        sta     $21                     ; 69CB
        lda     #$3E                    ; 69CD
        sta     $23                     ; 69CF
        ldx     #$0F                    ; 69D1
        stx     $32                     ; 69D3
L69D5:  jsr     L6A58                   ; 69D5
        clc                             ; 69D8
        lda     $3E,x                   ; 69D9
        adc     $3D,x                   ; 69DB
        ror     a                       ; 69DD
        sta     $81,x                   ; 69DE
        sta     $28                     ; 69E0
        clc                             ; 69E2
        lda     $4F,x                   ; 69E3
        adc     $4E,x                   ; 69E5
        ror     a                       ; 69E7
        sta     $91,x                   ; 69E8
        sta     $2A                     ; 69EA
        clc                             ; 69EC
        lda     $60,x                   ; 69ED
        adc     $5F,x                   ; 69EF
        ror     a                       ; 69F1
        sta     $29                     ; 69F2
        sec                             ; 69F4
        sbc     $28                     ; 69F5
        sta     $2E                     ; 69F7
        clc                             ; 69F9
        lda     $71,x                   ; 69FA
        adc     $70,x                   ; 69FC
        ror     a                       ; 69FE
        sta     $2B                     ; 69FF
        sec                             ; 6A01
        sbc     $2A                     ; 6A02
        sta     $2F                     ; 6A04
        jsr     L6A64                   ; 6A06
        lda     $32                     ; 6A09
        asl     a                       ; 6A0B
        tay                             ; 6A0C
        lda     $F5                     ; 6A0D
        sta     $C1,y                   ; 6A0F
        txa                             ; 6A12
        sta     $A1,y                   ; 6A13
        dec     $32                     ; 6A16
        bpl     L69D5                   ; 6A18
        lda     #$1E                    ; 6A1A
        sta     $21                     ; 6A1C
        lda     #$1F                    ; 6A1E
        sta     $23                     ; 6A20
        ldx     #$0F                    ; 6A22
        stx     $32                     ; 6A24
L6A26:  jsr     L6A58                   ; 6A26
        lda     $3E,x                   ; 6A29
        sta     $28                     ; 6A2B
        lda     $4F,x                   ; 6A2D
        sta     $2A                     ; 6A2F
        lda     $60,x                   ; 6A31
        sta     $29                     ; 6A33
        sec                             ; 6A35
        sbc     $28                     ; 6A36
        sta     $2E                     ; 6A38
        lda     $71,x                   ; 6A3A
        sta     $2B                     ; 6A3C
        sec                             ; 6A3E
        sbc     $2A                     ; 6A3F
        sta     $2F                     ; 6A41
        jsr     L6A64                   ; 6A43
        lda     $32                     ; 6A46
        asl     a                       ; 6A48
        tay                             ; 6A49
        lda     $F5                     ; 6A4A
        sta     $C2,y                   ; 6A4C
        txa                             ; 6A4F
        sta     $A2,y                   ; 6A50
        dec     $32                     ; 6A53
        bpl     L6A26                   ; 6A55
        rts                             ; 6A57

; ----------------------------------------------------------------------------
L6A58:  ldx     $32                     ; 6A58
        txa                             ; 6A5A
        asl     a                       ; 6A5B
        asl     a                       ; 6A5C
        asl     a                       ; 6A5D
        asl     a                       ; 6A5E
        sta     $20                     ; 6A5F
        sta     $22                     ; 6A61
        rts                             ; 6A63

; ----------------------------------------------------------------------------
L6A64:  lda     #$0F                    ; 6A64
        sta     $31                     ; 6A66
        ldx     $28                     ; 6A68
        lda     $2E                     ; 6A6A
        bpl     L6A96                   ; 6A6C
        eor     #$FF                    ; 6A6E
        clc                             ; 6A70
        adc     #$01                    ; 6A71
        sta     $24                     ; 6A73
        lda     $2F                     ; 6A75
        bpl     L6A8A                   ; 6A77
        eor     #$FF                    ; 6A79
        clc                             ; 6A7B
        adc     #$01                    ; 6A7C
        sta     $25                     ; 6A7E
        cmp     $24                     ; 6A80
        bcs     L6A87                   ; 6A82
        jmp     L6BCA                   ; 6A84

; ----------------------------------------------------------------------------
L6A87:  jmp     L6D36                   ; 6A87

; ----------------------------------------------------------------------------
L6A8A:  sta     $25                     ; 6A8A
        cmp     $24                     ; 6A8C
        bcs     L6A93                   ; 6A8E
        jmp     L6B6F                   ; 6A90

; ----------------------------------------------------------------------------
L6A93:  jmp     L6C80                   ; 6A93

; ----------------------------------------------------------------------------
L6A96:  sta     $24                     ; 6A96
        lda     $2F                     ; 6A98
        bpl     L6AAD                   ; 6A9A
        eor     #$FF                    ; 6A9C
        clc                             ; 6A9E
        adc     #$01                    ; 6A9F
        sta     $25                     ; 6AA1
        cmp     $24                     ; 6AA3
        bcs     L6AAA                   ; 6AA5
        jmp     L6B14                   ; 6AA7

; ----------------------------------------------------------------------------
L6AAA:  jmp     L6CDB                   ; 6AAA

; ----------------------------------------------------------------------------
L6AAD:  sta     $25                     ; 6AAD
        cmp     $24                     ; 6AAF
        bcs     L6AB6                   ; 6AB1
        jmp     L6AB9                   ; 6AB3

; ----------------------------------------------------------------------------
L6AB6:  jmp     L6C25                   ; 6AB6

; ----------------------------------------------------------------------------
L6AB9:  jsr     L6D91                   ; 6AB9
L6ABC:  cpx     $2F                     ; 6ABC
        bne     L6ADF                   ; 6ABE
        tya                             ; 6AC0
        ldy     $31                     ; 6AC1
        bmi     L6ADE                   ; 6AC3
        pha                             ; 6AC5
        sta     ($22),y                 ; 6AC6
        txa                             ; 6AC8
        sta     ($20),y                 ; 6AC9
        clc                             ; 6ACB
        lda     $2D                     ; 6ACC
        adc     $2C                     ; 6ACE
        sta     $2D                     ; 6AD0
        lda     $2F                     ; 6AD2
        adc     $2E                     ; 6AD4
        sta     $2F                     ; 6AD6
        pla                             ; 6AD8
        tay                             ; 6AD9
        dec     $31                     ; 6ADA
        bpl     L6ABC                   ; 6ADC
L6ADE:  tay                             ; 6ADE
L6ADF:  inx                             ; 6ADF
        clc                             ; 6AE0
        lda     $26                     ; 6AE1
        adc     $25                     ; 6AE3
        cmp     $24                     ; 6AE5
        bcc     L6AEC                   ; 6AE7
        sbc     $24                     ; 6AE9
        iny                             ; 6AEB
L6AEC:  sta     $26                     ; 6AEC
        dec     $27                     ; 6AEE
        bne     L6ABC                   ; 6AF0
        lda     $F4                     ; 6AF2
        bne     L6B00                   ; 6AF4
        dec     $F4                     ; 6AF6
        sta     $2F                     ; 6AF8
        lda     #$08                    ; 6AFA
        sta     $27                     ; 6AFC
        bne     L6ABC                   ; 6AFE
L6B00:  sty     $F5                     ; 6B00
        ldy     $31                     ; 6B02
        bpl     L6B08                   ; 6B04
        ldy     #$00                    ; 6B06
L6B08:  lda     $2B                     ; 6B08
        sta     ($22),y                 ; 6B0A
        lda     $29                     ; 6B0C
        sta     ($20),y                 ; 6B0E
        dey                             ; 6B10
        bpl     L6B08                   ; 6B11
        rts                             ; 6B13

; ----------------------------------------------------------------------------
L6B14:  jsr     L6D91                   ; 6B14
L6B17:  cpx     $2F                     ; 6B17
        bne     L6B3A                   ; 6B19
        tya                             ; 6B1B
        ldy     $31                     ; 6B1C
        bmi     L6B39                   ; 6B1E
        pha                             ; 6B20
        sta     ($22),y                 ; 6B21
        txa                             ; 6B23
        sta     ($20),y                 ; 6B24
        clc                             ; 6B26
        lda     $2D                     ; 6B27
        adc     $2C                     ; 6B29
        sta     $2D                     ; 6B2B
        lda     $2F                     ; 6B2D
        adc     $2E                     ; 6B2F
        sta     $2F                     ; 6B31
        pla                             ; 6B33
        tay                             ; 6B34
        dec     $31                     ; 6B35
        bpl     L6B17                   ; 6B37
L6B39:  tay                             ; 6B39
L6B3A:  inx                             ; 6B3A
        clc                             ; 6B3B
        lda     $26                     ; 6B3C
        adc     $25                     ; 6B3E
        cmp     $24                     ; 6B40
        bcc     L6B47                   ; 6B42
        sbc     $24                     ; 6B44
        dey                             ; 6B46
L6B47:  sta     $26                     ; 6B47
        dec     $27                     ; 6B49
        bne     L6B17                   ; 6B4B
        lda     $F4                     ; 6B4D
        bne     L6B5B                   ; 6B4F
        dec     $F4                     ; 6B51
        sta     $2F                     ; 6B53
        lda     #$08                    ; 6B55
        sta     $27                     ; 6B57
        bne     L6B17                   ; 6B59
L6B5B:  sty     $F5                     ; 6B5B
        ldy     $31                     ; 6B5D
        bpl     L6B63                   ; 6B5F
        ldy     #$00                    ; 6B61
L6B63:  lda     $2B                     ; 6B63
        sta     ($22),y                 ; 6B65
        lda     $29                     ; 6B67
        sta     ($20),y                 ; 6B69
        dey                             ; 6B6B
        bpl     L6B63                   ; 6B6C
        rts                             ; 6B6E

; ----------------------------------------------------------------------------
L6B6F:  jsr     L6D91                   ; 6B6F
L6B72:  cpx     $2F                     ; 6B72
        bne     L6B95                   ; 6B74
        tya                             ; 6B76
        ldy     $31                     ; 6B77
        bmi     L6B94                   ; 6B79
        pha                             ; 6B7B
        sta     ($22),y                 ; 6B7C
        txa                             ; 6B7E
        sta     ($20),y                 ; 6B7F
        clc                             ; 6B81
        lda     $2D                     ; 6B82
        adc     $2C                     ; 6B84
        sta     $2D                     ; 6B86
        lda     $2F                     ; 6B88
        adc     $2E                     ; 6B8A
        sta     $2F                     ; 6B8C
        pla                             ; 6B8E
        tay                             ; 6B8F
        dec     $31                     ; 6B90
        bpl     L6B72                   ; 6B92
L6B94:  tay                             ; 6B94
L6B95:  dex                             ; 6B95
        clc                             ; 6B96
        lda     $26                     ; 6B97
        adc     $25                     ; 6B99
        cmp     $24                     ; 6B9B
        bcc     L6BA2                   ; 6B9D
        sbc     $24                     ; 6B9F
        iny                             ; 6BA1
L6BA2:  sta     $26                     ; 6BA2
        dec     $27                     ; 6BA4
        bne     L6B72                   ; 6BA6
        lda     $F4                     ; 6BA8
        bne     L6BB6                   ; 6BAA
        dec     $F4                     ; 6BAC
        sta     $2F                     ; 6BAE
        lda     #$08                    ; 6BB0
        sta     $27                     ; 6BB2
        bne     L6B72                   ; 6BB4
L6BB6:  sty     $F5                     ; 6BB6
        ldy     $31                     ; 6BB8
        bpl     L6BBE                   ; 6BBA
        ldy     #$00                    ; 6BBC
L6BBE:  lda     $2B                     ; 6BBE
        sta     ($22),y                 ; 6BC0
        lda     $29                     ; 6BC2
        sta     ($20),y                 ; 6BC4
        dey                             ; 6BC6
        bpl     L6BBE                   ; 6BC7
        rts                             ; 6BC9

; ----------------------------------------------------------------------------
L6BCA:  jsr     L6D91                   ; 6BCA
L6BCD:  cpx     $2F                     ; 6BCD
        bne     L6BF0                   ; 6BCF
        tya                             ; 6BD1
        ldy     $31                     ; 6BD2
        bmi     L6BEF                   ; 6BD4
        pha                             ; 6BD6
        sta     ($22),y                 ; 6BD7
        txa                             ; 6BD9
        sta     ($20),y                 ; 6BDA
        clc                             ; 6BDC
        lda     $2D                     ; 6BDD
        adc     $2C                     ; 6BDF
        sta     $2D                     ; 6BE1
        lda     $2F                     ; 6BE3
        adc     $2E                     ; 6BE5
        sta     $2F                     ; 6BE7
        pla                             ; 6BE9
        tay                             ; 6BEA
        dec     $31                     ; 6BEB
        bpl     L6BCD                   ; 6BED
L6BEF:  tay                             ; 6BEF
L6BF0:  dex                             ; 6BF0
        clc                             ; 6BF1
        lda     $26                     ; 6BF2
        adc     $25                     ; 6BF4
        cmp     $24                     ; 6BF6
        bcc     L6BFD                   ; 6BF8
        sbc     $24                     ; 6BFA
        dey                             ; 6BFC
L6BFD:  sta     $26                     ; 6BFD
        dec     $27                     ; 6BFF
        bne     L6BCD                   ; 6C01
        lda     $F4                     ; 6C03
        bne     L6C11                   ; 6C05
        dec     $F4                     ; 6C07
        sta     $2F                     ; 6C09
        lda     #$08                    ; 6C0B
        sta     $27                     ; 6C0D
        bne     L6BCD                   ; 6C0F
L6C11:  sty     $F5                     ; 6C11
        ldy     $31                     ; 6C13
        bpl     L6C19                   ; 6C15
        ldy     #$00                    ; 6C17
L6C19:  lda     $2B                     ; 6C19
        sta     ($22),y                 ; 6C1B
        lda     $29                     ; 6C1D
        sta     ($20),y                 ; 6C1F
        dey                             ; 6C21
        bpl     L6C19                   ; 6C22
        rts                             ; 6C24

; ----------------------------------------------------------------------------
L6C25:  jsr     L6DC9                   ; 6C25
L6C28:  cpy     $2E                     ; 6C28
        bne     L6C4B                   ; 6C2A
        tya                             ; 6C2C
        ldy     $31                     ; 6C2D
        bmi     L6C4A                   ; 6C2F
        pha                             ; 6C31
        sta     ($22),y                 ; 6C32
        txa                             ; 6C34
        sta     ($20),y                 ; 6C35
        clc                             ; 6C37
        lda     $2C                     ; 6C38
        adc     $2D                     ; 6C3A
        sta     $2C                     ; 6C3C
        lda     $2E                     ; 6C3E
        adc     $2F                     ; 6C40
        sta     $2E                     ; 6C42
        pla                             ; 6C44
        tay                             ; 6C45
        dec     $31                     ; 6C46
        bpl     L6C28                   ; 6C48
L6C4A:  tay                             ; 6C4A
L6C4B:  iny                             ; 6C4B
        clc                             ; 6C4C
        lda     $26                     ; 6C4D
        adc     $24                     ; 6C4F
        cmp     $25                     ; 6C51
        bcc     L6C58                   ; 6C53
        sbc     $25                     ; 6C55
        inx                             ; 6C57
L6C58:  sta     $26                     ; 6C58
        dec     $27                     ; 6C5A
        bne     L6C28                   ; 6C5C
        lda     $F4                     ; 6C5E
        bne     L6C6C                   ; 6C60
        dec     $F4                     ; 6C62
        sta     $2F                     ; 6C64
        lda     #$08                    ; 6C66
        sta     $27                     ; 6C68
        bne     L6C28                   ; 6C6A
L6C6C:  sty     $F5                     ; 6C6C
        ldy     $31                     ; 6C6E
        bpl     L6C74                   ; 6C70
        ldy     #$00                    ; 6C72
L6C74:  lda     $2B                     ; 6C74
        sta     ($22),y                 ; 6C76
        lda     $29                     ; 6C78
        sta     ($20),y                 ; 6C7A
        dey                             ; 6C7C
        bpl     L6C74                   ; 6C7D
        rts                             ; 6C7F

; ----------------------------------------------------------------------------
L6C80:  jsr     L6DC9                   ; 6C80
L6C83:  cpy     $2E                     ; 6C83
        bne     L6CA6                   ; 6C85
        tya                             ; 6C87
        ldy     $31                     ; 6C88
        bmi     L6CA5                   ; 6C8A
        pha                             ; 6C8C
        sta     ($22),y                 ; 6C8D
        txa                             ; 6C8F
        sta     ($20),y                 ; 6C90
        clc                             ; 6C92
        lda     $2C                     ; 6C93
        adc     $2D                     ; 6C95
        sta     $2C                     ; 6C97
        lda     $2E                     ; 6C99
        adc     $2F                     ; 6C9B
        sta     $2E                     ; 6C9D
        pla                             ; 6C9F
        tay                             ; 6CA0
        dec     $31                     ; 6CA1
        bpl     L6C83                   ; 6CA3
L6CA5:  tay                             ; 6CA5
L6CA6:  iny                             ; 6CA6
        clc                             ; 6CA7
        lda     $26                     ; 6CA8
        adc     $24                     ; 6CAA
        cmp     $25                     ; 6CAC
        bcc     L6CB3                   ; 6CAE
        sbc     $25                     ; 6CB0
        dex                             ; 6CB2
L6CB3:  sta     $26                     ; 6CB3
        dec     $27                     ; 6CB5
        bne     L6C83                   ; 6CB7
        lda     $F4                     ; 6CB9
        bne     L6CC7                   ; 6CBB
        dec     $F4                     ; 6CBD
        sta     $2F                     ; 6CBF
        lda     #$08                    ; 6CC1
        sta     $27                     ; 6CC3
        bne     L6C83                   ; 6CC5
L6CC7:  sty     $F5                     ; 6CC7
        ldy     $31                     ; 6CC9
        bpl     L6CCF                   ; 6CCB
        ldy     #$00                    ; 6CCD
L6CCF:  lda     $2B                     ; 6CCF
        sta     ($22),y                 ; 6CD1
        lda     $29                     ; 6CD3
        sta     ($20),y                 ; 6CD5
        dey                             ; 6CD7
        bpl     L6CCF                   ; 6CD8
        rts                             ; 6CDA

; ----------------------------------------------------------------------------
L6CDB:  jsr     L6DC9                   ; 6CDB
L6CDE:  cpy     $2E                     ; 6CDE
        bne     L6D01                   ; 6CE0
        tya                             ; 6CE2
        ldy     $31                     ; 6CE3
        bmi     L6D00                   ; 6CE5
        pha                             ; 6CE7
        sta     ($22),y                 ; 6CE8
        txa                             ; 6CEA
        sta     ($20),y                 ; 6CEB
        clc                             ; 6CED
        lda     $2C                     ; 6CEE
        adc     $2D                     ; 6CF0
        sta     $2C                     ; 6CF2
        lda     $2E                     ; 6CF4
        adc     $2F                     ; 6CF6
        sta     $2E                     ; 6CF8
        pla                             ; 6CFA
        tay                             ; 6CFB
        dec     $31                     ; 6CFC
        bpl     L6CDE                   ; 6CFE
L6D00:  tay                             ; 6D00
L6D01:  dey                             ; 6D01
        clc                             ; 6D02
        lda     $26                     ; 6D03
        adc     $24                     ; 6D05
        cmp     $25                     ; 6D07
        bcc     L6D0E                   ; 6D09
        sbc     $25                     ; 6D0B
        inx                             ; 6D0D
L6D0E:  sta     $26                     ; 6D0E
        dec     $27                     ; 6D10
        bne     L6CDE                   ; 6D12
        lda     $F4                     ; 6D14
        bne     L6D22                   ; 6D16
        dec     $F4                     ; 6D18
        sta     $2F                     ; 6D1A
        lda     #$08                    ; 6D1C
        sta     $27                     ; 6D1E
        bne     L6CDE                   ; 6D20
L6D22:  sty     $F5                     ; 6D22
        ldy     $31                     ; 6D24
        bpl     L6D2A                   ; 6D26
        ldy     #$00                    ; 6D28
L6D2A:  lda     $2B                     ; 6D2A
        sta     ($22),y                 ; 6D2C
        lda     $29                     ; 6D2E
        sta     ($20),y                 ; 6D30
        dey                             ; 6D32
        bpl     L6D2A                   ; 6D33
        rts                             ; 6D35

; ----------------------------------------------------------------------------
L6D36:  jsr     L6DC9                   ; 6D36
L6D39:  cpy     $2E                     ; 6D39
        bne     L6D5C                   ; 6D3B
        tya                             ; 6D3D
        ldy     $31                     ; 6D3E
        bmi     L6D5B                   ; 6D40
        pha                             ; 6D42
        sta     ($22),y                 ; 6D43
        txa                             ; 6D45
        sta     ($20),y                 ; 6D46
        clc                             ; 6D48
        lda     $2C                     ; 6D49
        adc     $2D                     ; 6D4B
        sta     $2C                     ; 6D4D
        lda     $2E                     ; 6D4F
        adc     $2F                     ; 6D51
        sta     $2E                     ; 6D53
        pla                             ; 6D55
        tay                             ; 6D56
        dec     $31                     ; 6D57
        bpl     L6D39                   ; 6D59
L6D5B:  tay                             ; 6D5B
L6D5C:  dey                             ; 6D5C
        clc                             ; 6D5D
        lda     $26                     ; 6D5E
        adc     $24                     ; 6D60
        cmp     $25                     ; 6D62
        bcc     L6D69                   ; 6D64
        sbc     $25                     ; 6D66
        dex                             ; 6D68
L6D69:  sta     $26                     ; 6D69
        dec     $27                     ; 6D6B
        bne     L6D39                   ; 6D6D
        lda     $F4                     ; 6D6F
        bne     L6D7D                   ; 6D71
        dec     $F4                     ; 6D73
        sta     $2F                     ; 6D75
        lda     #$08                    ; 6D77
        sta     $27                     ; 6D79
        bne     L6D39                   ; 6D7B
L6D7D:  sty     $F5                     ; 6D7D
        ldy     $31                     ; 6D7F
        bpl     L6D85                   ; 6D81
        ldy     #$00                    ; 6D83
L6D85:  lda     $2B                     ; 6D85
        sta     ($22),y                 ; 6D87
        lda     $29                     ; 6D89
        sta     ($20),y                 ; 6D8B
        dey                             ; 6D8D
        bpl     L6D85                   ; 6D8E
        rts                             ; 6D90

; ----------------------------------------------------------------------------
L6D91:  lda     $24                     ; 6D91
        sta     $27                     ; 6D93
        lsr     a                       ; 6D95
        sta     $26                     ; 6D96
        lda     #$00                    ; 6D98
        sta     $2C                     ; 6D9A
        sta     $2D                     ; 6D9C
        sta     $F4                     ; 6D9E
        ldy     #$03                    ; 6DA0
        lda     $2E                     ; 6DA2
        bmi     L6DAE                   ; 6DA4
L6DA6:  lsr     a                       ; 6DA6
        ror     $2C                     ; 6DA7
        dey                             ; 6DA9
        bpl     L6DA6                   ; 6DAA
        bmi     L6DB5                   ; 6DAC
L6DAE:  sec                             ; 6DAE
        ror     a                       ; 6DAF
        ror     $2C                     ; 6DB0
        dey                             ; 6DB2
        bpl     L6DAE                   ; 6DB3
L6DB5:  sta     $2E                     ; 6DB5
        ldy     $2A                     ; 6DB7
        stx     $2F                     ; 6DB9
        clc                             ; 6DBB
        lda     $2D                     ; 6DBC
        adc     $2C                     ; 6DBE
        sta     $2D                     ; 6DC0
        lda     $2F                     ; 6DC2
        adc     $2E                     ; 6DC4
        sta     $2F                     ; 6DC6
        rts                             ; 6DC8

; ----------------------------------------------------------------------------
L6DC9:  sta     $27                     ; 6DC9
        lsr     a                       ; 6DCB
        sta     $26                     ; 6DCC
        lda     #$00                    ; 6DCE
        sta     $2D                     ; 6DD0
        sta     $2C                     ; 6DD2
        sta     $F4                     ; 6DD4
        ldy     #$03                    ; 6DD6
        lda     $2F                     ; 6DD8
        bmi     L6DE4                   ; 6DDA
L6DDC:  lsr     a                       ; 6DDC
        ror     $2D                     ; 6DDD
        dey                             ; 6DDF
        bpl     L6DDC                   ; 6DE0
        bmi     L6DEB                   ; 6DE2
L6DE4:  sec                             ; 6DE4
        ror     a                       ; 6DE5
        ror     $2D                     ; 6DE6
        dey                             ; 6DE8
        bpl     L6DE4                   ; 6DE9
L6DEB:  sta     $2F                     ; 6DEB
        ldy     $2A                     ; 6DED
        sty     $2E                     ; 6DEF
        clc                             ; 6DF1
        lda     $2C                     ; 6DF2
        adc     $2D                     ; 6DF4
        sta     $2C                     ; 6DF6
        lda     $2E                     ; 6DF8
        adc     $2F                     ; 6DFA
        sta     $2E                     ; 6DFC
        rts                             ; 6DFE

; ----------------------------------------------------------------------------
L6DFF:  .byte   $FF,$FF,$FF,$FF,$FF,$FF,$FF,$00; 6DFF
        .byte   $00,$00,$00,$FF,$FF,$00,$00,$FF; 6E07
; ----------------------------------------------------------------------------
L6E0F:  ldy     #$06                    ; 6E0F
        jsr     L8219                   ; 6E11
        jsr     L6414                   ; 6E14
        lda     #$22                    ; 6E17
        sta     SDMCTL                  ; 6E19
        jsr     L6EAA                   ; 6E1B
        jsr     L6E4B                   ; 6E1E
        ldy     #$08                    ; 6E21
        jsr     L8219                   ; 6E23
        jsr     L6EAB                   ; 6E26
        lda     #$3E                    ; 6E29
        sta     SDMCTL                  ; 6E2B
        bne     L6E32                   ; 6E2D
L6E2F:  jsr     L6E9F                   ; 6E2F
L6E32:  jsr     L63FC                   ; 6E32
        jsr     L6EC2                   ; 6E35
        ldy     $37                     ; 6E38
        bne     L6E43                   ; 6E3A
        bit     $3C                     ; 6E3C
        bmi     L6E43                   ; 6E3E
        iny                             ; 6E40
        sty     $37                     ; 6E41
L6E43:  jsr     L7129                   ; 6E43
        ldy     #$00                    ; 6E46
        jmp     L6541                   ; 6E48

; ----------------------------------------------------------------------------
L6E4B:  ldy     #$06                    ; 6E4B
        lda     $0295                   ; 6E4D
        ora     $0296                   ; 6E50
        beq     L6E59                   ; 6E53
        iny                             ; 6E55
        jsr     L8219                   ; 6E56
L6E59:  jsr     L6541                   ; 6E59
        sed                             ; 6E5C
        clc                             ; 6E5D
        lda     $028C                   ; 6E5E
        adc     $0295                   ; 6E61
        sta     $028C                   ; 6E64
        lda     $028D                   ; 6E67
        adc     $0296                   ; 6E6A
        sta     $028D                   ; 6E6D
        jsr     L64AC                   ; 6E70
        lda     #$00                    ; 6E73
        sta     $0295                   ; 6E75
        sta     $0296                   ; 6E78
        clc                             ; 6E7B
        lda     $0282                   ; 6E7C
        adc     #$01                    ; 6E7F
        cld                             ; 6E81
        bcc     L6E8D                   ; 6E82
        lda     SKRES_RANDOM            ; 6E84
        and     #$0F                    ; 6E87
        ora     #$40                    ; 6E89
        bne     L6E93                   ; 6E8B
L6E8D:  sta     $0282                   ; 6E8D
        jsr     L6EAC                   ; 6E90
L6E93:  sta     $34                     ; 6E93
        tay                             ; 6E95
        lda     L8D1C,y                 ; 6E96
        sta     $1CE8                   ; 6E99
        jmp     L68CA                   ; 6E9C

; ----------------------------------------------------------------------------
L6E9F:  lda     $0282                   ; 6E9F
        jsr     L6EAC                   ; 6EA2
        sta     $34                     ; 6EA5
        jmp     L68CA                   ; 6EA7

; ----------------------------------------------------------------------------
L6EAA:  rts                             ; 6EAA

; ----------------------------------------------------------------------------
L6EAB:  rts                             ; 6EAB

; ----------------------------------------------------------------------------
L6EAC:  tay                             ; 6EAC
        and     #$F0                    ; 6EAD
        lsr     a                       ; 6EAF
        sta     $F4                     ; 6EB0
        lsr     a                       ; 6EB2
        lsr     a                       ; 6EB3
        clc                             ; 6EB4
        adc     $F4                     ; 6EB5
        sta     $F4                     ; 6EB7
        tya                             ; 6EB9
        and     #$0F                    ; 6EBA
        clc                             ; 6EBC
        adc     $F4                     ; 6EBD
        sbc     #$00                    ; 6EBF
        rts                             ; 6EC1

; ----------------------------------------------------------------------------
L6EC2:  ldx     #$0F                    ; 6EC2
        stx     $32                     ; 6EC4
L6EC6:  ldx     $32                     ; 6EC6
        lda     $3D,x                   ; 6EC8
        sta     $29                     ; 6ECA
        lda     $4E,x                   ; 6ECC
        sta     $2B                     ; 6ECE
        lda     $3E,x                   ; 6ED0
        sta     $28                     ; 6ED2
        lda     $4F,x                   ; 6ED4
        sta     $2A                     ; 6ED6
        jsr     L7D4F                   ; 6ED8
        ldx     $32                     ; 6EDB
        lda     $60,x                   ; 6EDD
        sta     $29                     ; 6EDF
        lda     $71,x                   ; 6EE1
        sta     $2B                     ; 6EE3
        jsr     L7D4F                   ; 6EE5
        ldx     $32                     ; 6EE8
        lda     $5F,x                   ; 6EEA
        sta     $28                     ; 6EEC
        lda     $70,x                   ; 6EEE
        sta     $2A                     ; 6EF0
        jsr     L7D4F                   ; 6EF2
        dec     $32                     ; 6EF5
        bmi     L6F12                   ; 6EF7
        bne     L6EC6                   ; 6EF9
        bit     $3C                     ; 6EFB
        bmi     L6EC6                   ; 6EFD
        lda     $3E                     ; 6EFF
        sta     $28                     ; 6F01
        lda     $4F                     ; 6F03
        sta     $2A                     ; 6F05
        lda     $60                     ; 6F07
L6F09:  sta     $29                     ; 6F09
        lda     $71                     ; 6F0B
        sta     $2B                     ; 6F0D
        jsr     L7D4F                   ; 6F0F
L6F12:  jmp     L7599                   ; 6F12

; ----------------------------------------------------------------------------
        .byte   $00,$01,$02,$02,$02,$02,$03,$04; 6F15
; ----------------------------------------------------------------------------
L6F1D:  lda     $37                     ; 6F1D
        sta     $39                     ; 6F1F
        lda     $38                     ; 6F21
        sta     $3A                     ; 6F23
        jsr     L81A6                   ; 6F25
        beq     L6F2F                   ; 6F28
        bpl     L6F35                   ; 6F2A
        jmp     L6FE3                   ; 6F2C

; ----------------------------------------------------------------------------
L6F2F:  lda     L6F09,y                 ; 6F2F
L6F32:  jmp     L6FD6                   ; 6F32

; ----------------------------------------------------------------------------
L6F35:  clc                             ; 6F35
        adc     $38                     ; 6F36
        cmp     #$05                    ; 6F38
        bcc     L6F32                   ; 6F3A
        sbc     #$05                    ; 6F3C
        sta     $38                     ; 6F3E
        ldx     $37                     ; 6F40
        cpx     #$0F                    ; 6F42
        bne     L6F53                   ; 6F44
        bit     $3C                     ; 6F46
        bmi     L6F51                   ; 6F48
        lda     #$04                    ; 6F4A
        sta     $38                     ; 6F4C
        jmp     L6FD6                   ; 6F4E

; ----------------------------------------------------------------------------
L6F51:  ldx     #$FF                    ; 6F51
L6F53:  inx                             ; 6F53
        stx     $37                     ; 6F54
        jsr     L7160                   ; 6F56
        ldy     #$03                    ; 6F59
        jsr     L8219                   ; 6F5B
        lda     #$55                    ; 6F5E
        sta     $1E                     ; 6F60
        ldx     $39                     ; 6F62
        lda     $3D,x                   ; 6F64
        sta     $28                     ; 6F66
        lda     $4E,x                   ; 6F68
        sta     $2A                     ; 6F6A
        lda     $5F,x                   ; 6F6C
        sta     $29                     ; 6F6E
        lda     $70,x                   ; 6F70
        sta     $2B                     ; 6F72
        jsr     L7F18                   ; 6F74
        ldx     $37                     ; 6F77
        lda     $3E,x                   ; 6F79
        sta     $28                     ; 6F7B
        lda     $4F,x                   ; 6F7D
        sta     $2A                     ; 6F7F
        lda     $60,x                   ; 6F81
        sta     $29                     ; 6F83
        lda     $71,x                   ; 6F85
        sta     $2B                     ; 6F87
        jsr     L7F18                   ; 6F89
        lda     $38                     ; 6F8C
        cmp     #$05                    ; 6F8E
        bcc     L6FD3                   ; 6F90
        sbc     #$05                    ; 6F92
        sta     $38                     ; 6F94
        ldx     $37                     ; 6F96
        cpx     #$0F                    ; 6F98
        bne     L6FA8                   ; 6F9A
        bit     $3C                     ; 6F9C
        bmi     L6FA6                   ; 6F9E
        lda     #$04                    ; 6FA0
        sta     $38                     ; 6FA2
        bne     L6FD3                   ; 6FA4
L6FA6:  ldx     #$FF                    ; 6FA6
L6FA8:  inx                             ; 6FA8
        stx     $37                     ; 6FA9
        lda     $3E,x                   ; 6FAB
        sta     $28                     ; 6FAD
        lda     $4F,x                   ; 6FAF
        sta     $2A                     ; 6FB1
        lda     $60,x                   ; 6FB3
        sta     $29                     ; 6FB5
        lda     $71,x                   ; 6FB7
        sta     $2B                     ; 6FB9
        jsr     L7F18                   ; 6FBB
        ldx     $39                     ; 6FBE
        lda     $3E,x                   ; 6FC0
        sta     $28                     ; 6FC2
        lda     $4F,x                   ; 6FC4
        sta     $2A                     ; 6FC6
        lda     $60,x                   ; 6FC8
        sta     $29                     ; 6FCA
        lda     $71,x                   ; 6FCC
        sta     $2B                     ; 6FCE
        jsr     L7F18                   ; 6FD0
L6FD3:  jmp     L7082                   ; 6FD3

; ----------------------------------------------------------------------------
L6FD6:  cmp     $3A                     ; 6FD6
        beq     L6FE2                   ; 6FD8
        sta     $38                     ; 6FDA
        jsr     L7160                   ; 6FDC
        jmp     L7157                   ; 6FDF

; ----------------------------------------------------------------------------
L6FE2:  rts                             ; 6FE2

; ----------------------------------------------------------------------------
L6FE3:  clc                             ; 6FE3
        adc     $38                     ; 6FE4
        bpl     L6FD6                   ; 6FE6
        clc                             ; 6FE8
        adc     #$05                    ; 6FE9
        sta     $38                     ; 6FEB
        ldx     $37                     ; 6FED
        beq     L6FFF                   ; 6FEF
        cpx     #$01                    ; 6FF1
        bne     L7001                   ; 6FF3
        bit     $3C                     ; 6FF5
        bmi     L7001                   ; 6FF7
        lda     #$00                    ; 6FF9
        sta     $38                     ; 6FFB
        beq     L6FD6                   ; 6FFD
L6FFF:  ldx     #$10                    ; 6FFF
L7001:  dex                             ; 7001
        stx     $37                     ; 7002
        jsr     L7160                   ; 7004
        ldy     #$03                    ; 7007
        jsr     L8219                   ; 7009
        lda     #$55                    ; 700C
        sta     $1E                     ; 700E
        ldx     $39                     ; 7010
        lda     $3E,x                   ; 7012
        sta     $28                     ; 7014
        lda     $4F,x                   ; 7016
        sta     $2A                     ; 7018
        lda     $60,x                   ; 701A
        sta     $29                     ; 701C
        lda     $71,x                   ; 701E
        sta     $2B                     ; 7020
        jsr     L7F18                   ; 7022
        ldx     $37                     ; 7025
        lda     $3D,x                   ; 7027
        sta     $28                     ; 7029
        lda     $4E,x                   ; 702B
        sta     $2A                     ; 702D
        lda     $5F,x                   ; 702F
        sta     $29                     ; 7031
        lda     $70,x                   ; 7033
        sta     $2B                     ; 7035
        jsr     L7F18                   ; 7037
        lda     $38                     ; 703A
        bpl     L7082                   ; 703C
        clc                             ; 703E
        adc     #$05                    ; 703F
        sta     $38                     ; 7041
        ldx     $37                     ; 7043
        beq     L7055                   ; 7045
        cpx     #$01                    ; 7047
        bne     L7057                   ; 7049
        bit     $3C                     ; 704B
        bmi     L7057                   ; 704D
        lda     #$00                    ; 704F
        sta     $38                     ; 7051
        beq     L7082                   ; 7053
L7055:  ldx     #$10                    ; 7055
L7057:  dex                             ; 7057
        stx     $37                     ; 7058
        lda     $3D,x                   ; 705A
        sta     $28                     ; 705C
        lda     $4E,x                   ; 705E
        sta     $2A                     ; 7060
        lda     $5F,x                   ; 7062
        sta     $29                     ; 7064
        lda     $70,x                   ; 7066
        sta     $2B                     ; 7068
        jsr     L7F18                   ; 706A
        ldx     $39                     ; 706D
        lda     $3D,x                   ; 706F
        sta     $28                     ; 7071
        lda     $4E,x                   ; 7073
        sta     $2A                     ; 7075
        lda     $5F,x                   ; 7077
        sta     $29                     ; 7079
        lda     $70,x                   ; 707B
        sta     $2B                     ; 707D
        jsr     L7F18                   ; 707F
L7082:  jsr     L7157                   ; 7082
        ldy     $37                     ; 7085
        sec                             ; 7087
        lda     $1CAC,y                 ; 7088
        eor     #$08                    ; 708B
        sbc     $1CAB,y                 ; 708D
        bcc     L7094                   ; 7090
        sbc     #$10                    ; 7092
L7094:  ror     a                       ; 7094
        clc                             ; 7095
        adc     $1CAB,y                 ; 7096
        and     #$0F                    ; 7099
        sta     $F5                     ; 709B
        sec                             ; 709D
        lda     $1CAB,y                 ; 709E
        eor     #$08                    ; 70A1
        sbc     $1CAA,y                 ; 70A3
        bcc     L70AA                   ; 70A6
        sbc     #$10                    ; 70A8
L70AA:  ror     a                       ; 70AA
        clc                             ; 70AB
        adc     $1CAA,y                 ; 70AC
        and     #$0F                    ; 70AF
        sta     $F4                     ; 70B1
        ldx     #$04                    ; 70B3
L70B5:  lda     $1CCA,x                 ; 70B5
        and     #$0F                    ; 70B8
        bne     L70F0                   ; 70BA
        ldy     $1CBC,x                 ; 70BC
        cpy     #$02                    ; 70BF
        bne     L70C8                   ; 70C1
        jsr     L70FE                   ; 70C3
        bpl     L70CF                   ; 70C6
L70C8:  cpy     #$03                    ; 70C8
        bne     L70EC                   ; 70CA
        jsr     L70FA                   ; 70CC
L70CF:  cpy     $37                     ; 70CF
        bne     L70D8                   ; 70D1
        jsr     L7110                   ; 70D3
        bmi     L70E6                   ; 70D6
L70D8:  dey                             ; 70D8
        bpl     L70DD                   ; 70D9
        ldy     #$0F                    ; 70DB
L70DD:  cpy     $37                     ; 70DD
        bne     L70F0                   ; 70DF
        jsr     L7116                   ; 70E1
        bmi     L70F0                   ; 70E4
L70E6:  lda     #$01                    ; 70E6
        sta     $1CFA                   ; 70E8
        rts                             ; 70EB

; ----------------------------------------------------------------------------
L70EC:  cpy     #$09                    ; 70EC
        bne     L70F0                   ; 70EE
L70F0:  dex                             ; 70F0
        bpl     L70B5                   ; 70F1
        rts                             ; 70F3

; ----------------------------------------------------------------------------
        .byte   $A9,$02,$8D,$FA,$1C,$60 ; 70F4
; ----------------------------------------------------------------------------
L70FA:  lda     #$00                    ; 70FA
        beq     L7100                   ; 70FC
L70FE:  lda     #$10                    ; 70FE
L7100:  clc                             ; 7100
        adc     $1CCA,x                 ; 7101
        lsr     a                       ; 7104
        lsr     a                       ; 7105
        lsr     a                       ; 7106
        lsr     a                       ; 7107
        tay                             ; 7108
        lda     $1CC3,x                 ; 7109
        lsr     a                       ; 710C
        lsr     a                       ; 710D
        lsr     a                       ; 710E
        rts                             ; 710F

; ----------------------------------------------------------------------------
L7110:  sec                             ; 7110
        sbc     $F4                     ; 7111
        jmp     L7119                   ; 7113

; ----------------------------------------------------------------------------
L7116:  sec                             ; 7116
        sbc     $F5                     ; 7117
L7119:  bcc     L7122                   ; 7119
        cmp     #$08                    ; 711B
        bcs     L7126                   ; 711D
L711F:  lda     #$01                    ; 711F
        rts                             ; 7121

; ----------------------------------------------------------------------------
L7122:  cmp     #$F9                    ; 7122
        bcc     L711F                   ; 7124
L7126:  lda     #$FF                    ; 7126
        rts                             ; 7128

; ----------------------------------------------------------------------------
L7129:  lda     #$55                    ; 7129
        sta     $1E                     ; 712B
        ldx     $37                     ; 712D
        lda     $3D,x                   ; 712F
        sta     $28                     ; 7131
        lda     $4E,x                   ; 7133
        sta     $2A                     ; 7135
        lda     $5F,x                   ; 7137
        sta     $29                     ; 7139
        lda     $70,x                   ; 713B
        sta     $2B                     ; 713D
        jsr     L7F18                   ; 713F
        ldx     $37                     ; 7142
        lda     $3E,x                   ; 7144
        sta     $28                     ; 7146
        lda     $4F,x                   ; 7148
        sta     $2A                     ; 714A
        lda     $60,x                   ; 714C
        sta     $29                     ; 714E
        lda     $71,x                   ; 7150
        sta     $2B                     ; 7152
        jsr     L7F18                   ; 7154
L7157:  ldy     $38                     ; 7157
        lda     $37                     ; 7159
        sta     $3B                     ; 715B
        jmp     L7166                   ; 715D

; ----------------------------------------------------------------------------
L7160:  ldy     $3A                     ; 7160
        lda     $39                     ; 7162
        sta     $3B                     ; 7164
L7166:  lda     #$AA                    ; 7166
        sta     $1E                     ; 7168
        ldx     $3B                     ; 716A
        lda     L7175,y                 ; 716C
        pha                             ; 716F
        lda     L717A,y                 ; 7170
        pha                             ; 7173
        rts                             ; 7174

; ----------------------------------------------------------------------------
L7175:  .byte   $71,$71,$72,$72,$72     ; 7175
L717A:  .byte   $7E,$E8,$46,$9C,$F4     ; 717A
; ----------------------------------------------------------------------------
        lda     $5F,x                   ; 717F
        sta     $29                     ; 7181
        lda     $70,x                   ; 7183
        sta     $2B                     ; 7185
        txa                             ; 7187
        asl     a                       ; 7188
        asl     a                       ; 7189
        asl     a                       ; 718A
        asl     a                       ; 718B
        pha                             ; 718C
        ora     #$03                    ; 718D
        tax                             ; 718F
        lda     $3D00,x                 ; 7190
        clc                             ; 7193
        adc     $29                     ; 7194
        ror     a                       ; 7196
        sta     $28                     ; 7197
        lda     $3E00,x                 ; 7199
        adc     $2B                     ; 719C
        ror     a                       ; 719E
        sta     $2A                     ; 719F
        jsr     L7F18                   ; 71A1
        lda     $3B                     ; 71A4
        asl     a                       ; 71A6
        ora     #$01                    ; 71A7
        tax                             ; 71A9
        dex                             ; 71AA
        dex                             ; 71AB
        bpl     L71B0                   ; 71AC
        ldx     #$1F                    ; 71AE
L71B0:  lda     $A1,x                   ; 71B0
        sta     $28                     ; 71B2
        lda     $C1,x                   ; 71B4
        sta     $2A                     ; 71B6
        jsr     L7F18                   ; 71B8
        pla                             ; 71BB
        pha                             ; 71BC
        tax                             ; 71BD
        lda     $3D00,x                 ; 71BE
        sta     $29                     ; 71C1
        lda     $3E00,x                 ; 71C3
        sta     $2B                     ; 71C6
        jsr     L7F18                   ; 71C8
        pla                             ; 71CB
        ora     #$02                    ; 71CC
        tax                             ; 71CE
        lda     $3D00,x                 ; 71CF
        sta     $28                     ; 71D2
        lda     $3E00,x                 ; 71D4
        sta     $2A                     ; 71D7
        jsr     L7F18                   ; 71D9
        lda     $29                     ; 71DC
        sta     $28                     ; 71DE
        lda     $2B                     ; 71E0
        sta     $2A                     ; 71E2
        lsr     $1E                     ; 71E4
        jmp     L7F18                   ; 71E6

; ----------------------------------------------------------------------------
        lda     $5F,x                   ; 71E9
        sta     $29                     ; 71EB
        lda     $70,x                   ; 71ED
        sta     $2B                     ; 71EF
        txa                             ; 71F1
        asl     a                       ; 71F2
        pha                             ; 71F3
        asl     a                       ; 71F4
        asl     a                       ; 71F5
        asl     a                       ; 71F6
        ora     #$03                    ; 71F7
        tax                             ; 71F9
        lda     $3D00,x                 ; 71FA
        sta     $F4                     ; 71FD
        clc                             ; 71FF
        adc     $29                     ; 7200
        ror     a                       ; 7202
        sta     $28                     ; 7203
        lda     $3E00,x                 ; 7205
        sta     $F5                     ; 7208
        adc     $2B                     ; 720A
        ror     a                       ; 720C
        sta     $2A                     ; 720D
        jsr     L7F18                   ; 720F
        pla                             ; 7212
        ora     #$01                    ; 7213
        tax                             ; 7215
        dex                             ; 7216
        dex                             ; 7217
        bpl     L721C                   ; 7218
        ldx     #$1F                    ; 721A
L721C:  lda     $A1,x                   ; 721C
        sta     $28                     ; 721E
        lda     $C1,x                   ; 7220
        sta     $2A                     ; 7222
        jsr     L7F18                   ; 7224
        ldx     $3B                     ; 7227
        lda     $60,x                   ; 7229
        sta     $29                     ; 722B
        lda     $71,x                   ; 722D
        sta     $2B                     ; 722F
        jsr     L7F18                   ; 7231
        lda     $2B                     ; 7234
        clc                             ; 7236
        adc     $F5                     ; 7237
        ror     a                       ; 7239
        sta     $2A                     ; 723A
        lda     $29                     ; 723C
        clc                             ; 723E
        adc     $F4                     ; 723F
        ror     a                       ; 7241
        sta     $28                     ; 7242
        jmp     L7F18                   ; 7244

; ----------------------------------------------------------------------------
        lda     $5F,x                   ; 7247
        sta     $29                     ; 7249
        lda     $70,x                   ; 724B
        sta     $2B                     ; 724D
        txa                             ; 724F
        asl     a                       ; 7250
        pha                             ; 7251
        asl     a                       ; 7252
        asl     a                       ; 7253
        asl     a                       ; 7254
        ora     #$03                    ; 7255
        tax                             ; 7257
        lda     $3D00,x                 ; 7258
        sta     $F4                     ; 725B
        clc                             ; 725D
        adc     $29                     ; 725E
        ror     a                       ; 7260
        sta     $28                     ; 7261
        lda     $3E00,x                 ; 7263
        sta     $F5                     ; 7266
        adc     $2B                     ; 7268
        ror     a                       ; 726A
        sta     $2A                     ; 726B
        jsr     L7F18                   ; 726D
        pla                             ; 7270
        tax                             ; 7271
        lda     $A1,x                   ; 7272
        sta     $28                     ; 7274
        lda     $C1,x                   ; 7276
        sta     $2A                     ; 7278
        jsr     L7F18                   ; 727A
        ldx     $3B                     ; 727D
        lda     $60,x                   ; 727F
        sta     $29                     ; 7281
        lda     $71,x                   ; 7283
        sta     $2B                     ; 7285
        jsr     L7F18                   ; 7287
        lda     $2B                     ; 728A
        clc                             ; 728C
        adc     $F5                     ; 728D
        ror     a                       ; 728F
        sta     $2A                     ; 7290
        lda     $29                     ; 7292
        clc                             ; 7294
        adc     $F4                     ; 7295
        ror     a                       ; 7297
        sta     $28                     ; 7298
        jmp     L7F18                   ; 729A

; ----------------------------------------------------------------------------
        lda     $5F,x                   ; 729D
        sta     $29                     ; 729F
        lda     $70,x                   ; 72A1
        sta     $2B                     ; 72A3
        txa                             ; 72A5
        asl     a                       ; 72A6
        pha                             ; 72A7
        asl     a                       ; 72A8
        asl     a                       ; 72A9
        asl     a                       ; 72AA
        ora     #$03                    ; 72AB
        tax                             ; 72AD
        lda     $3D00,x                 ; 72AE
        sta     $F4                     ; 72B1
        clc                             ; 72B3
        adc     $29                     ; 72B4
        ror     a                       ; 72B6
        sta     $28                     ; 72B7
        lda     $3E00,x                 ; 72B9
        sta     $F5                     ; 72BC
        adc     $2B                     ; 72BE
        ror     a                       ; 72C0
        sta     $2A                     ; 72C1
        jsr     L7F18                   ; 72C3
        pla                             ; 72C6
        ora     #$01                    ; 72C7
        tax                             ; 72C9
        lda     $A1,x                   ; 72CA
        sta     $28                     ; 72CC
        lda     $C1,x                   ; 72CE
        sta     $2A                     ; 72D0
        jsr     L7F18                   ; 72D2
        ldx     $3B                     ; 72D5
        lda     $60,x                   ; 72D7
        sta     $29                     ; 72D9
        lda     $71,x                   ; 72DB
        sta     $2B                     ; 72DD
        jsr     L7F18                   ; 72DF
        lda     $2B                     ; 72E2
        clc                             ; 72E4
        adc     $F5                     ; 72E5
        ror     a                       ; 72E7
        sta     $2A                     ; 72E8
        lda     $29                     ; 72EA
        clc                             ; 72EC
        adc     $F4                     ; 72ED
        ror     a                       ; 72EF
        sta     $28                     ; 72F0
        jmp     L7F18                   ; 72F2

; ----------------------------------------------------------------------------
        lda     $60,x                   ; 72F5
        sta     $29                     ; 72F7
        lda     $71,x                   ; 72F9
        sta     $2B                     ; 72FB
        txa                             ; 72FD
        asl     a                       ; 72FE
        asl     a                       ; 72FF
        asl     a                       ; 7300
        asl     a                       ; 7301
        pha                             ; 7302
        ora     #$03                    ; 7303
        tax                             ; 7305
        lda     $3D00,x                 ; 7306
        clc                             ; 7309
        adc     $29                     ; 730A
        ror     a                       ; 730C
        sta     $28                     ; 730D
        lda     $3E00,x                 ; 730F
        adc     $2B                     ; 7312
        ror     a                       ; 7314
        sta     $2A                     ; 7315
        jsr     L7F18                   ; 7317
        lda     $3B                     ; 731A
        asl     a                       ; 731C
        ora     #$01                    ; 731D
        tax                             ; 731F
        lda     $A1,x                   ; 7320
        sta     $28                     ; 7322
        lda     $C1,x                   ; 7324
        sta     $2A                     ; 7326
        jsr     L7F18                   ; 7328
        pla                             ; 732B
        pha                             ; 732C
        tax                             ; 732D
        lda     $3D00,x                 ; 732E
        sta     $29                     ; 7331
        lda     $3E00,x                 ; 7333
        sta     $2B                     ; 7336
        jsr     L7F18                   ; 7338
        pla                             ; 733B
        ora     #$02                    ; 733C
        tax                             ; 733E
        lda     $3D00,x                 ; 733F
        sta     $28                     ; 7342
        lda     $3E00,x                 ; 7344
        sta     $2A                     ; 7347
        jsr     L7F18                   ; 7349
        lda     $29                     ; 734C
        sta     $28                     ; 734E
        lda     $2B                     ; 7350
        sta     $2A                     ; 7352
        lsr     $1E                     ; 7354
        jmp     L7F18                   ; 7356

; ----------------------------------------------------------------------------
L7359:  lda     L7369,y                 ; 7359
        pha                             ; 735C
        lda     L736D,y                 ; 735D
        pha                             ; 7360
        jsr     L8257                   ; 7361
        ldy     #$01                    ; 7364
        jsr     L8219                   ; 7366
L7369:  rts                             ; 7369

; ----------------------------------------------------------------------------
        .byte   $73,$73,$73             ; 736A
L736D:  .byte   $73,$71,$77,$7D,$8E,$A9,$00,$8D; 736D
        .byte   $FA,$1C,$60,$A9,$00,$8D,$FA,$1C; 7375
        .byte   $60,$38,$A9,$04,$88,$D0,$FD,$CA; 737D
        .byte   $D0,$FA,$E9,$01,$D0,$F6,$8D,$FA; 7385
        .byte   $1C,$60,$38,$A9,$04,$88,$D0,$FD; 738D
        .byte   $CA,$D0,$FA,$E9,$01,$D0,$F6,$8D; 7395
        .byte   $FA,$1C,$60             ; 739D
; ----------------------------------------------------------------------------
L73A0:  ldx     #$08                    ; 73A0
        stx     $E2                     ; 73A2
L73A4:  ldx     $E2                     ; 73A4
        ldy     $1C8F,x                 ; 73A6
        bne     L73AF                   ; 73A9
        stx     $F5                     ; 73AB
        beq     L73D7                   ; 73AD
L73AF:  lda     $3F00,y                 ; 73AF
        and     #$80                    ; 73B2
        sta     $3F00,y                 ; 73B4
        iny                             ; 73B7
        tya                             ; 73B8
        and     #$0F                    ; 73B9
        bne     L73C9                   ; 73BB
        sta     $1C8F,x                 ; 73BD
        stx     $F5                     ; 73C0
        dec     $1C98                   ; 73C2
        dey                             ; 73C5
        jmp     L73D4                   ; 73C6

; ----------------------------------------------------------------------------
        .if FIXES
L73C9:  jsr     SHOTSPK                 ; shots wear spikes down
        .else
L73C9:  jsr     L7423                   ; 73C9
        .endif
        ldx     $E2                     ; 73CC
        ldy     $1C8F,x                 ; 73CE
        inc     $1C8F,x                 ; 73D1
L73D4:  jsr     L7423                   ; 73D4
L73D7:  dec     $E2                     ; 73D7
        bne     L73A4                   ; 73D9
        lda     $1C98                   ; 73DB
        cmp     #$08                    ; 73DE
        bcs     L73F7                   ; 73E0
        ldx     #$00                    ; 73E2
        bit     $1CF4                   ; 73E4
        bmi     L73EF                   ; 73E7
        bit     $1CF5                   ; 73E9
        bpl     L73EF                   ; 73EC
        inx                             ; 73EE
L73EF:  lda     GRAFP3_TRIG0,x          ; 73EF
        bne     L73F7                   ; 73F2
        jsr     L740E                   ; 73F4
L73F7:  ldx     #$08                    ; 73F7
L73F9:  ldy     $1C8F,x                 ; 73F9
        beq     L740A                   ; 73FC
        stx     $F4                     ; 73FE
        lda     $3F00,y                 ; 7400
        and     #$80                    ; 7403
        ora     $F4                     ; 7405
        sta     $3F00,y                 ; 7407
L740A:  dex                             ; 740A
        bne     L73F9                   ; 740B
        rts                             ; 740D

; ----------------------------------------------------------------------------
L740E:  tay                             ; 740E
        jsr     L8219                   ; 740F
        inc     $1C98                   ; 7412
        ldx     $F5                     ; 7415
        lda     $37                     ; 7417
        asl     a                       ; 7419
        asl     a                       ; 741A
        asl     a                       ; 741B
        asl     a                       ; 741C
        ora     #$01                    ; 741D
        sta     $1C8F,x                 ; 741F
        tay                             ; 7422
L7423:  ldx     #$03                    ; 7423
        stx     $32                     ; 7425
        lda     $3D00,y                 ; 7427
        sta     $28                     ; 742A
        lsr     $28                     ; 742C
        lsr     $28                     ; 742E
        and     #$03                    ; 7430
        sta     $29                     ; 7432
        ldx     $3E00,y                 ; 7434
        dex                             ; 7437
        dex                             ; 7438
        lda     L859B,x                 ; 7439
        sta     $22                     ; 743C
        lda     L863B,x                 ; 743E
        sta     $23                     ; 7441
        tya                             ; 7443
        and     #$0E                    ; 7444
        asl     a                       ; 7446
        tax                             ; 7447
L7448:  lda     #$00                    ; 7448
        sta     $F4                     ; 744A
        lda     L748D,x                 ; 744C
        inx                             ; 744F
        ldy     $29                     ; 7450
        beq     L745D                   ; 7452
L7454:  lsr     a                       ; 7454
        ror     $F4                     ; 7455
        lsr     a                       ; 7457
        ror     $F4                     ; 7458
        dey                             ; 745A
        bne     L7454                   ; 745B
L745D:  ldy     $28                     ; 745D
        eor     ($22),y                 ; 745F
        sta     ($22),y                 ; 7461
        lda     $F4                     ; 7463
        iny                             ; 7465
        eor     ($22),y                 ; 7466
        sta     ($22),y                 ; 7468
        clc                             ; 746A
        lda     $22                     ; 746B
        adc     #$28                    ; 746D
        sta     $22                     ; 746F
        bcc     L7475                   ; 7471
        inc     $23                     ; 7473
L7475:  dec     $32                     ; 7475
        bpl     L7448                   ; 7477
        rts                             ; 7479

; ----------------------------------------------------------------------------
L747A:  lda     $3F00,y                 ; 747A
        and     #$80                    ; 747D
        sta     $3F00,y                 ; 747F
        asl     a                       ; 7482
        sta     $1C8F,x                 ; 7483
        dec     $1C98                   ; 7486
        jmp     L7423                   ; 7489

; ----------------------------------------------------------------------------
        .byte   $60                     ; 748C
L748D:  .byte   $A8,$88,$88,$A8,$00,$A8,$88,$A8; 748D
        .byte   $00,$A8,$88,$A8,$00,$28,$28,$28; 7495
        .byte   $00,$28,$28,$00,$00,$28,$28,$00; 749D
        .byte   $00,$20,$20,$00,$00,$00,$20,$00; 74A5
; ----------------------------------------------------------------------------
L74AD:  ldx     #$06                    ; 74AD
        stx     $E2                     ; 74AF
L74B1:  ldx     $E2                     ; 74B1
        jsr     L74BB                   ; 74B3
        dec     $E2                     ; 74B6
        bpl     L74B1                   ; 74B8
        rts                             ; 74BA

; ----------------------------------------------------------------------------
L74BB:  ldy     $1CBC,x                 ; 74BB
        lda     L74D1,y                 ; 74BE
        pha                             ; 74C1
        lda     L74DE,y                 ; 74C2
        pha                             ; 74C5
        ldy     $1CCA,x                 ; 74C6
        tya                             ; 74C9
        lsr     a                       ; 74CA
        lsr     a                       ; 74CB
        lsr     a                       ; 74CC
        lsr     a                       ; 74CD
        sta     $E1                     ; 74CE
        rts                             ; 74D0

; ----------------------------------------------------------------------------
        .if FIXES
L74D1:  .byte   $74,$76,$76,$77,$78,$78,$7A,>(PULSAR-1)
        .else
L74D1:  .byte   $74,$76,$76,$77,$78,$78,$7A,$7B; 74D1
        .endif
        .if FIXES
        .byte   $7C,$74,$7B,>(SPIKER-1),>(SPIKR2-1)
        .else
        .byte   $7C,$74,$7B,$7B,$7B     ; 74D9
        .endif
        .if FIXES
L74DE:  .byte   $EA,$3F,$81,$27,$FD,$C2,$17,<(PULSAR-1)
        .else
L74DE:  .byte   $EA,$3F,$81,$27,$FD,$C2,$17,$8C; 74DE
        .endif
        .if FIXES
        .byte   $64,$CF,$84,<(SPIKER-1),<(SPIKR2-1)
        .else
        .byte   $64,$CF,$84,$A6,$A7     ; 74E6
        .endif
; ----------------------------------------------------------------------------
        lda     $1CF9                   ; 74EB
        bne     L755F                   ; 74EE
        lda     $1CE8                   ; 74F0
        beq     L755F                   ; 74F3
        inc     $1CF3                   ; 74F5
        bpl     L755F                   ; 74F8
        lda     SKRES_RANDOM            ; 74FA
        and     #$F0                    ; 74FD
        bne     L7507                   ; 74FF
        bit     $3C                     ; 7501
        bmi     L7507                   ; 7503
        ora     #$10                    ; 7505
L7507:  clc                             ; 7507
        adc     #$10                    ; 7508
        sta     $1CCA,x                 ; 750A
        .if FIXES
        jmp     SPAWN                   ; pick enemy type (was: pulsars only)
        .else
        jmp     L756E                   ; 750D
        .endif

; ----------------------------------------------------------------------------
        .byte   $A9,$06,$9D,$BC,$1C,$A9,$00,$9D; 7510
        .byte   $E2,$1C,$8D,$F3,$1C,$EE,$EE,$1C; 7518
        .byte   $DE,$CA,$1C,$D0,$62,$AC,$E7,$1C; 7520
        .byte   $30,$2D,$99,$CA,$1C,$F0,$0D,$C4; 7528
        .byte   $E2,$B0,$09,$A9,$09,$9D,$BC,$1C; 7530
        .byte   $98,$AA,$A4,$E2,$98,$9D,$E2,$1C; 7538
        .byte   $A9,$04,$9D,$BC,$1C,$8D,$F3,$1C; 7540
        .byte   $EE,$EB,$1C,$A9,$01,$99,$E2,$1C; 7548
        .byte   $A9,$FF,$8D,$E7,$1C,$30,$30,$8E; 7550
        .byte   $E7,$1C,$A9,$09,$9D,$BC,$1C; 7558
; ----------------------------------------------------------------------------
L755F:  rts                             ; 755F

; ----------------------------------------------------------------------------
        .byte   $A9,$01,$9D,$BC,$1C,$9D,$E2,$1C; 7560
        .byte   $8D,$F3,$1C,$EE,$E9,$1C ; 7568
; ----------------------------------------------------------------------------
L756E:  lda     #$07                    ; 756E
        sta     $1CBC,x                 ; 7570
        lda     #$00                    ; 7573
        sta     $1CE2,x                 ; 7575
        sta     $1CF3                   ; 7578
        inc     $1CEC                   ; 757B
        dec     $1CCA,x                 ; 757E
        ldy     $1CCA,x                 ; 7581
        jsr     L7BA9                   ; 7584
        dec     $1CE8                   ; 7587
        lda     $1CE8                   ; 758A
        cmp     #$08                    ; 758D
        bcs     L755F                   ; 758F
        adc     $1CF2                   ; 7591
        tax                             ; 7594
        lda     #$01                    ; 7595
        bne     L75C6                   ; 7597
L7599:  lda     #$08                    ; 7599
        ldx     #$00                    ; 759B
        beq     L75C6                   ; 759D
L759F:  lda     $E9                     ; 759F
        lsr     a                       ; 75A1
        bcc     L75FF                   ; 75A2
        lda     $1CE8                   ; 75A4
        cmp     #$08                    ; 75A7
        bcc     L75AD                   ; 75A9
        lda     #$08                    ; 75AB
L75AD:  pha                             ; 75AD
        ldx     $1CF2                   ; 75AE
        jsr     L75C6                   ; 75B1
        lda     $1CF2                   ; 75B4
        cmp     #$38                    ; 75B7
        bcc     L75BF                   ; 75B9
        ldx     #$00                    ; 75BB
        beq     L75C2                   ; 75BD
L75BF:  adc     #$08                    ; 75BF
        tax                             ; 75C1
L75C2:  stx     $1CF2                   ; 75C2
        pla                             ; 75C5
L75C6:  sta     $E2                     ; 75C6
        stx     $F4                     ; 75C8
L75CA:  dec     $E2                     ; 75CA
        bmi     L75FF                   ; 75CC
        ldx     $F4                     ; 75CE
        lda     L9317,x                 ; 75D0
        sta     $F5                     ; 75D3
        clc                             ; 75D5
        and     #$07                    ; 75D6
        adc     $30                     ; 75D8
        tax                             ; 75DA
        lda     L863B,x                 ; 75DB
        sta     $23                     ; 75DE
        lda     L859B,x                 ; 75E0
        sta     $22                     ; 75E3
        ldy     #$13                    ; 75E5
        lda     $F5                     ; 75E7
        rol     a                       ; 75E9
        rol     a                       ; 75EA
        rol     a                       ; 75EB
        bcc     L75EF                   ; 75EC
        iny                             ; 75EE
L75EF:  and     #$03                    ; 75EF
        tax                             ; 75F1
        lda     L7600,x                 ; 75F2
        and     $1F                     ; 75F5
        eor     ($22),y                 ; 75F7
        sta     ($22),y                 ; 75F9
        inc     $F4                     ; 75FB
        bne     L75CA                   ; 75FD
L75FF:  rts                             ; 75FF

; ----------------------------------------------------------------------------
L7600:  .byte   $03,$0C,$30,$C0         ; 7600
; ----------------------------------------------------------------------------
L7604:  tay                             ; 7604
        lda     $1CC3,x                 ; 7605
        lsr     a                       ; 7608
        lsr     a                       ; 7609
        lsr     a                       ; 760A
        ror     $1CBC,x                 ; 760B
        bcs     L7612                   ; 760E
        eor     #$08                    ; 7610
L7612:  rol     $1CBC,x                 ; 7612
        cmp     $1CAB,y                 ; 7615
        bne     L7624                   ; 7618
L761A:  ldy     $1CCA,x                 ; 761A
L761D:  lda     $3F00,y                 ; 761D
        bmi     L7624                   ; 7620
        bne     L7625                   ; 7622
L7624:  rts                             ; 7624

; ----------------------------------------------------------------------------
L7625:  pla                             ; 7625
        pla                             ; 7626
        jsr     L781F                   ; 7627
        dec     $1CE9                   ; 762A
        ldy     $1CCA,x                 ; 762D
L7630:  ldx     $3F00,y                 ; 7630
        jsr     L747A                   ; 7633
        ldy     #$05                    ; 7636
        jsr     L8219                   ; 7638
        ldy     #$03                    ; 763B
        jmp     L648E                   ; 763D

; ----------------------------------------------------------------------------
        jsr     L761D                   ; 7640
        clc                             ; 7643
        lda     $1CD1,x                 ; 7644
        adc     $1CF0                   ; 7647
        sta     $1CD1,x                 ; 764A
        bcc     L7664                   ; 764D
        dey                             ; 764F
        tya                             ; 7650
        sta     $1CCA,x                 ; 7651
        jsr     L761D                   ; 7654
        jsr     L77F0                   ; 7657
        lda     $1CCA,x                 ; 765A
        and     #$0F                    ; 765D
        beq     L7665                   ; 765F
        jmp     L7838                   ; 7661

; ----------------------------------------------------------------------------
L7664:  rts                             ; 7664

; ----------------------------------------------------------------------------
L7665:  lda     $37                     ; 7665
        cmp     $E1                     ; 7667
        bne     L7670                   ; 7669
        lda     #$01                    ; 766B
        sta     $1CFA                   ; 766D
L7670:  inc     $1CEA                   ; 7670
        dec     $1CE9                   ; 7673
        jsr     L78B1                   ; 7676
        sta     $1CBC,x                 ; 7679
        lsr     a                       ; 767C
        bcc     L7664                   ; 767D
        jmp     L77E7                   ; 767F

; ----------------------------------------------------------------------------
        jsr     L7604                   ; 7682
        lda     $E1                     ; 7685
        cmp     #$0F                    ; 7687
        bne     L769C                   ; 7689
        bit     $3C                     ; 768B
        bmi     L769C                   ; 768D
        lda     #$03                    ; 768F
        sta     $1CBC,x                 ; 7691
        lda     #$01                    ; 7694
        sta     $1CE2,x                 ; 7696
        jmp     L77E7                   ; 7699

; ----------------------------------------------------------------------------
L769C:  lda     #$02                    ; 769C
        sta     $31                     ; 769E
        ldy     $E1                     ; 76A0
L76A2:  clc                             ; 76A2
        lda     $1CD1,x                 ; 76A3
        adc     $1CF0                   ; 76A6
        sta     $1CD1,x                 ; 76A9
        bcc     L76C2                   ; 76AC
        lda     $1CC3,x                 ; 76AE
        sbc     #$08                    ; 76B1
        and     #$7F                    ; 76B3
        sta     $1CC3,x                 ; 76B5
        lsr     a                       ; 76B8
        lsr     a                       ; 76B9
        lsr     a                       ; 76BA
        eor     #$08                    ; 76BB
        cmp     $1CAC,y                 ; 76BD
        beq     L76EC                   ; 76C0
L76C2:  dec     $31                     ; 76C2
        bpl     L76A2                   ; 76C4
        lda     $1CCA,x                 ; 76C6
        and     #$0F                    ; 76C9
        bne     L771F                   ; 76CB
        dec     $1CE2,x                 ; 76CD
        bpl     L771F                   ; 76D0
        tya                             ; 76D2
        asl     a                       ; 76D3
        asl     a                       ; 76D4
        asl     a                       ; 76D5
        asl     a                       ; 76D6
        adc     #$11                    ; 76D7
        tay                             ; 76D9
        lda     $3F00,y                 ; 76DA
        beq     L771F                   ; 76DD
        sty     $F6                     ; 76DF
        jsr     L781C                   ; 76E1
        dec     $1CEA                   ; 76E4
        ldy     $F6                     ; 76E7
        jmp     L7630                   ; 76E9

; ----------------------------------------------------------------------------
L76EC:  clc                             ; 76EC
        lda     $1CCA,x                 ; 76ED
        adc     #$10                    ; 76F0
        sta     $1CCA,x                 ; 76F2
        inc     $E1                     ; 76F5
        lda     $E1                     ; 76F7
        and     #$0F                    ; 76F9
        sta     $E1                     ; 76FB
        jsr     L77E7                   ; 76FD
        lda     $1CCA,x                 ; 7700
        and     #$0F                    ; 7703
        bne     L7717                   ; 7705
        lda     #$01                    ; 7707
        sta     $1CE2,x                 ; 7709
        ldy     $E1                     ; 770C
        cpy     $37                     ; 770E
        bne     L771F                   ; 7710
        sta     $1CFA                   ; 7712
        beq     L771F                   ; 7715
L7717:  lda     #$01                    ; 7717
        sta     $1CBC,x                 ; 7719
        jsr     L761A                   ; 771C
L771F:  ldy     $1CC3,x                 ; 771F
        lda     $1CCA,x                 ; 7722
        jmp     L77CC                   ; 7725

; ----------------------------------------------------------------------------
        jsr     L7604                   ; 7728
        lda     $E1                     ; 772B
        cmp     #$01                    ; 772D
        bne     L7742                   ; 772F
        bit     $3C                     ; 7731
        bmi     L7742                   ; 7733
        lda     #$02                    ; 7735
        sta     $1CBC,x                 ; 7737
        lda     #$FF                    ; 773A
        sta     $1CE2,x                 ; 773C
        jmp     L77E7                   ; 773F

; ----------------------------------------------------------------------------
L7742:  lda     #$02                    ; 7742
        sta     $31                     ; 7744
        ldy     $E1                     ; 7746
L7748:  clc                             ; 7748
        lda     $1CD1,x                 ; 7749
        adc     $1CF0                   ; 774C
        sta     $1CD1,x                 ; 774F
        bcc     L7766                   ; 7752
        lda     $1CC3,x                 ; 7754
        adc     #$07                    ; 7757
        and     #$7F                    ; 7759
        sta     $1CC3,x                 ; 775B
        lsr     a                       ; 775E
        lsr     a                       ; 775F
        lsr     a                       ; 7760
        cmp     $1CAA,y                 ; 7761
        beq     L7790                   ; 7764
L7766:  dec     $31                     ; 7766
        bpl     L7748                   ; 7768
        lda     $1CCA,x                 ; 776A
        and     #$0F                    ; 776D
        bne     L77C3                   ; 776F
        dec     $1CE2,x                 ; 7771
        bpl     L77C3                   ; 7774
        tya                             ; 7776
        asl     a                       ; 7777
        asl     a                       ; 7778
        asl     a                       ; 7779
        asl     a                       ; 777A
        sbc     #$0E                    ; 777B
        tay                             ; 777D
        lda     $3F00,y                 ; 777E
        beq     L77C3                   ; 7781
        sty     $F6                     ; 7783
        jsr     L781C                   ; 7785
        dec     $1CEA                   ; 7788
        ldy     $F6                     ; 778B
        jmp     L7630                   ; 778D

; ----------------------------------------------------------------------------
L7790:  sec                             ; 7790
        lda     $1CCA,x                 ; 7791
        sbc     #$10                    ; 7794
        sta     $1CCA,x                 ; 7796
        dec     $E1                     ; 7799
        lda     $E1                     ; 779B
        and     #$0F                    ; 779D
        sta     $E1                     ; 779F
        jsr     L77E7                   ; 77A1
        lda     $1CCA,x                 ; 77A4
        and     #$0F                    ; 77A7
        bne     L77BB                   ; 77A9
        lda     #$01                    ; 77AB
        sta     $1CE2,x                 ; 77AD
        ldy     $E1                     ; 77B0
        cpy     $37                     ; 77B2
        bne     L77C3                   ; 77B4
        sta     $1CFA                   ; 77B6
        beq     L77C3                   ; 77B9
L77BB:  lda     #$01                    ; 77BB
        sta     $1CBC,x                 ; 77BD
        jsr     L761A                   ; 77C0
L77C3:  ldy     $1CC3,x                 ; 77C3
        lda     $1CCA,x                 ; 77C6
        sec                             ; 77C9
        sbc     #$10                    ; 77CA
L77CC:  tax                             ; 77CC
        clc                             ; 77CD
        lda     $1E00,x                 ; 77CE
        adc     L8C1C,y                 ; 77D1
        sta     $28                     ; 77D4
        clc                             ; 77D6
        lda     $1F00,x                 ; 77D7
        adc     L8C9C,y                 ; 77DA
        sta     $2A                     ; 77DD
        tya                             ; 77DF
        and     #$3F                    ; 77E0
        ldy     $1B                     ; 77E2
        jmp     L7BCC                   ; 77E4

; ----------------------------------------------------------------------------
L77E7:  lda     $1CC3,x                 ; 77E7
        eor     #$40                    ; 77EA
        sta     $1CC3,x                 ; 77EC
        rts                             ; 77EF

; ----------------------------------------------------------------------------
L77F0:  lda     $3D00,y                 ; 77F0
        sta     $28                     ; 77F3
        lda     $3E00,y                 ; 77F5
        sta     $2A                     ; 77F8
        tya                             ; 77FA
        and     #$0F                    ; 77FB
        lsr     a                       ; 77FD
        ldy     $E1                     ; 77FE
        cmp     $1C9A,y                 ; 7800
        bcs     L7808                   ; 7803
        lda     $1C9A,y                 ; 7805
L7808:  sta     $F4                     ; 7808
        lda     $1CAB,y                 ; 780A
        asl     a                       ; 780D
        asl     a                       ; 780E
        asl     a                       ; 780F
        ora     $F4                     ; 7810
        sta     $1CC3,x                 ; 7812
        and     #$3F                    ; 7815
        ldy     $1B                     ; 7817
        jmp     L7BCC                   ; 7819

; ----------------------------------------------------------------------------
L781C:  ldy     $1CCA,x                 ; 781C
L781F:  lda     #$05                    ; 781F
        sta     $1CBC,x                 ; 7821
        lda     $3D00,y                 ; 7824
        sta     $28                     ; 7827
        lda     $3E00,y                 ; 7829
        sta     $2A                     ; 782C
        lda     #$5E                    ; 782E
        sta     $1CC3,x                 ; 7830
        ldy     #$0F                    ; 7833
        jmp     L7BCC                   ; 7835

; ----------------------------------------------------------------------------
L7838:  ldy     $36                     ; 7838
        lda     L7847,y                 ; 783A
        tay                             ; 783D
        lda     L7857,y                 ; 783E
        pha                             ; 7841
        lda     L785D,y                 ; 7842
        pha                             ; 7845
        rts                             ; 7846

; ----------------------------------------------------------------------------
L7847:  .byte   $00,$01,$02,$03,$04,$01,$03,$02; 7847
        .byte   $04,$05,$03,$02,$04,$00,$05,$03; 784F
L7857:  .byte   $78,$78,$78,$78,$78,$78 ; 7857
L785D:  .byte   $7A,$62,$68,$84,$7B,$94 ; 785D
; ----------------------------------------------------------------------------
        lda     $1CCA,x                 ; 7863
        lsr     a                       ; 7866
        bcs     L787B                   ; 7867
L7869:  lda     $1CE2,x                 ; 7869
L786C:  bmi     L7876                   ; 786C
        lda     #$03                    ; 786E
        sta     $1CBC,x                 ; 7870
        jmp     L77E7                   ; 7873

; ----------------------------------------------------------------------------
L7876:  lda     #$02                    ; 7876
        sta     $1CBC,x                 ; 7878
L787B:  rts                             ; 787B

; ----------------------------------------------------------------------------
        ldy     $1CCA,x                 ; 787C
        lda     $3F00,y                 ; 787F
        bpl     L7869                   ; 7882
        rts                             ; 7884

; ----------------------------------------------------------------------------
        clc                             ; 7885
        lda     $1CE2,x                 ; 7886
        adc     #$05                    ; 7889
        tay                             ; 788B
        lda     L78A6,y                 ; 788C
        sta     $1CE2,x                 ; 788F
        jmp     L786C                   ; 7892

; ----------------------------------------------------------------------------
        lda     $1CCA,x                 ; 7895
        lsr     a                       ; 7898
        bcs     L7869                   ; 7899
        jsr     L78B1                   ; 789B
        clc                             ; 789E
        adc     #$7D                    ; 789F
        sta     $1CE2,x                 ; 78A1
        bne     L786C                   ; 78A4
L78A6:  ora     ($FB,x)                 ; 78A6
        .byte   $04,$FD,$FE,$00,$02,$03,$FC,$05; 78A8
        .byte   $FF                     ; 78B0
; ----------------------------------------------------------------------------
L78B1:  sec                             ; 78B1
        lda     $37                     ; 78B2
        sbc     $E1                     ; 78B4
        and     #$0F                    ; 78B6
        sec                             ; 78B8
        sbc     #$08                    ; 78B9
        bpl     L78C0                   ; 78BB
        lda     #$02                    ; 78BD
        rts                             ; 78BF

; ----------------------------------------------------------------------------
L78C0:  lda     #$03                    ; 78C0
        rts                             ; 78C2

; ----------------------------------------------------------------------------
        lda     $3D00,y                 ; 78C3
        sta     $28                     ; 78C6
        lda     $3E00,y                 ; 78C8
        sta     $2A                     ; 78CB
        tya                             ; 78CD
        and     #$0F                    ; 78CE
        lsr     a                       ; 78D0
        ldy     $E1                     ; 78D1
        cmp     $1C9A,y                 ; 78D3
        bcs     L78DB                   ; 78D6
        lda     $1C9A,y                 ; 78D8
L78DB:  sta     $F4                     ; 78DB
        lda     $1CC3,x                 ; 78DD
        and     #$03                    ; 78E0
        asl     a                       ; 78E2
        cmp     $F4                     ; 78E3
        beq     L78F1                   ; 78E5
        bcc     L78F1                   ; 78E7
        dec     $1CC3,x                 ; 78E9
        lda     $1CC3,x                 ; 78EC
        bne     L78F8                   ; 78EF
L78F1:  lda     #$00                    ; 78F1
        sta     $1CBC,x                 ; 78F3
        lda     #$5F                    ; 78F6
L78F8:  ldy     #$0F                    ; 78F8
        jmp     L7BCC                   ; 78FA

; ----------------------------------------------------------------------------
L78FD:  rts                             ; 78FD

; ----------------------------------------------------------------------------
        lda     $3F00,y                 ; 78FE
        bmi     L7905                   ; 7901
        bne     L795C                   ; 7903
L7905:  clc                             ; 7905
        lda     $1CD1,x                 ; 7906
        adc     $1CF0                   ; 7909
        sta     $1CD1,x                 ; 790C
        bcc     L78FD                   ; 790F
        dey                             ; 7911
        tya                             ; 7912
        sta     $1CCA,x                 ; 7913
        and     #$0F                    ; 7916
        cmp     #$05                    ; 7918
        bcc     L796C                   ; 791A
        lda     $3F00,y                 ; 791C
        bmi     L7923                   ; 791F
        bne     L795C                   ; 7921
L7923:  lda     $3D00,y                 ; 7923
        sta     $28                     ; 7926
        lda     $3E00,y                 ; 7928
        sta     $2A                     ; 792B
        tya                             ; 792D
        and     #$0F                    ; 792E
        lsr     a                       ; 7930
        ldy     $E1                     ; 7931
        cmp     $1C9A,y                 ; 7933
        bcs     L793B                   ; 7936
        lda     $1C9A,y                 ; 7938
L793B:  ora     #$50                    ; 793B
        ldy     $1C                     ; 793D
        jsr     L7BCC                   ; 793F
        lda     $E2                     ; 7942
        pha                             ; 7944
        tay                             ; 7945
        ldx     $1CE2,y                 ; 7946
        lda     $1CCA,y                 ; 7949
        sta     $1CCA,x                 ; 794C
        tay                             ; 794F
        lda     $1CE2,x                 ; 7950
L7953:  stx     $E2                     ; 7953
        jsr     L77F0                   ; 7955
        pla                             ; 7958
        sta     $E2                     ; 7959
        rts                             ; 795B

; ----------------------------------------------------------------------------
L795C:  tax                             ; 795C
        jsr     L747A                   ; 795D
        ldy     #$05                    ; 7960
        jsr     L8219                   ; 7962
        ldy     #$02                    ; 7965
        jsr     L648E                   ; 7967
        ldx     $E2                     ; 796A
L796C:  dec     $1CEB                   ; 796C
        inc     $1CE9                   ; 796F
        inc     $1CE9                   ; 7972
        dec     $E1                     ; 7975
        bmi     L7983                   ; 7977
        bne     L7987                   ; 7979
        bit     $3C                     ; 797B
        bmi     L7987                   ; 797D
        inc     $E1                     ; 797F
        bne     L7990                   ; 7981
L7983:  lda     #$10                    ; 7983
        sta     $E1                     ; 7985
L7987:  sec                             ; 7987
        lda     $1CCA,x                 ; 7988
        sbc     #$10                    ; 798B
        sta     $1CCA,x                 ; 798D
L7990:  ldy     $1CCA,x                 ; 7990
        jsr     L77F0                   ; 7993
        lda     $E2                     ; 7996
        pha                             ; 7998
        tay                             ; 7999
        ldx     $1CE2,y                 ; 799A
        lda     #$01                    ; 799D
        sta     $1CBC,x                 ; 799F
        sta     $1CBC,y                 ; 79A2
        sta     $1CD1,x                 ; 79A5
        sta     $1CD1,y                 ; 79A8
        lda     #$FD                    ; 79AB
        sta     $1CE2,x                 ; 79AD
        lda     #$03                    ; 79B0
        sta     $1CE2,y                 ; 79B2
        lda     $1CCA,x                 ; 79B5
        clc                             ; 79B8
        adc     #$0F                    ; 79B9
        sta     $1CCA,x                 ; 79BB
        tay                             ; 79BE
        and     #$F0                    ; 79BF
        bne     L79D1                   ; 79C1
        bit     $3C                     ; 79C3
        bmi     L79D1                   ; 79C5
        sec                             ; 79C7
        lda     $1CCA,x                 ; 79C8
        sbc     #$10                    ; 79CB
        sta     $1CCA,x                 ; 79CD
        tay                             ; 79D0
L79D1:  lsr     a                       ; 79D1
        lsr     a                       ; 79D2
        lsr     a                       ; 79D3
        lsr     a                       ; 79D4
        sta     $E1                     ; 79D5
        jmp     L7953                   ; 79D7

; ----------------------------------------------------------------------------
        .if FIXES
L79DA:  jsr     FUSEDEC                 ; count from the right pool
        .else
L79DA:  dec     $1CEE                   ; 79DA
        .endif
        lda     #$0A                    ; 79DD
        sta     $1CBC,x                 ; 79DF
        lda     $3D00,y                 ; 79E2
        sta     $28                     ; 79E5
        lda     $3E00,y                 ; 79E7
        sta     $2A                     ; 79EA
        ldy     #$05                    ; 79EC
        lda     #$10                    ; 79EE
        sta     $1CE2,x                 ; 79F0
        bit     SKRES_RANDOM            ; 79F3
        bmi     L79FE                   ; 79F6
        bvc     L79FE                   ; 79F8
        beq     L79FD                   ; 79FA
        iny                             ; 79FC
L79FD:  iny                             ; 79FD
L79FE:  jsr     L648E                   ; 79FE
        clc                             ; 7A01
        tya                             ; 7A02
        adc     #$53                    ; 7A03
        ldy     #$0F                    ; 7A05
        jsr     L7BCC                   ; 7A07
        ldy     $1CCA,x                 ; 7A0A
        ldx     $3F00,y                 ; 7A0D
        jsr     L747A                   ; 7A10
        ldy     #$05                    ; 7A13
        jmp     L8219                   ; 7A15

; ----------------------------------------------------------------------------
        lda     $E9                     ; 7A18
        and     #$03                    ; 7A1A
        bne     L7A25                   ; 7A1C
        clc                             ; 7A1E
        lda     $1D                     ; 7A1F
        adc     #$70                    ; 7A21
        sta     $1D                     ; 7A23
L7A25:  lda     $1CE2,x                 ; 7A25
        and     #$07                    ; 7A28
        beq     L7A69                   ; 7A2A
        lda     $3F00,y                 ; 7A2C
        bmi     L7A33                   ; 7A2F
        bne     L79DA                   ; 7A31
L7A33:  clc                             ; 7A33
        lda     $1CD1,x                 ; 7A34
        adc     $1CF0                   ; 7A37
        sta     $1CD1,x                 ; 7A3A
        bcs     L7A42                   ; 7A3D
L7A3F:  jmp     L7AD6                   ; 7A3F

; ----------------------------------------------------------------------------
L7A42:  inc     $1CE2,x                 ; 7A42
        lda     $1CE2,x                 ; 7A45
        asl     a                       ; 7A48
        asl     a                       ; 7A49
        and     #$14                    ; 7A4A
        bne     L7A3F                   ; 7A4C
        bcs     L7A57                   ; 7A4E
        tya                             ; 7A50
        sbc     #$0F                    ; 7A51
        sta     $1CCA,x                 ; 7A53
        tay                             ; 7A56
L7A57:  lda     $1CE8                   ; 7A57
        beq     L7A66                   ; 7A5A
        lda     $1CE2,x                 ; 7A5C
        and     #$80                    ; 7A5F
        eor     #$80                    ; 7A61
        sta     $1CE2,x                 ; 7A63
L7A66:  jmp     L7AE0                   ; 7A66

; ----------------------------------------------------------------------------
L7A69:  clc                             ; 7A69
        lda     $1CD1,x                 ; 7A6A
        adc     $1CF0                   ; 7A6D
        php                             ; 7A70
        adc     $1CF0                   ; 7A71
        sta     $1CD1,x                 ; 7A74
        bcc     L7A7C                   ; 7A77
        jsr     L7B1C                   ; 7A79
L7A7C:  plp                             ; 7A7C
        bcc     L7A82                   ; 7A7D
        jsr     L7B1C                   ; 7A7F
L7A82:  lda     $1CE8                   ; 7A82
        bne     L7A8C                   ; 7A85
        tya                             ; 7A87
        and     #$0F                    ; 7A88
        bne     L7AE0                   ; 7A8A
L7A8C:  tya                             ; 7A8C
        eor     $E9                     ; 7A8D
        and     #$0F                    ; 7A8F
        bne     L7AE0                   ; 7A91
        lda     $1CF1                   ; 7A93
        beq     L7AA6                   ; 7A96
        bmi     L7A9F                   ; 7A98
        bit     SKRES_RANDOM            ; 7A9A
        beq     L7AA6                   ; 7A9D
L7A9F:  jsr     L7B69                   ; 7A9F
        bcc     L7AAD                   ; 7AA2
        bcs     L7ACB                   ; 7AA4
L7AA6:  lda     SKRES_RANDOM            ; 7AA6
        rol     a                       ; 7AA9
        rol     a                       ; 7AAA
        bmi     L7ACB                   ; 7AAB
L7AAD:  bit     $3C                     ; 7AAD
        bmi     L7AB7                   ; 7AAF
        lda     $E1                     ; 7AB1
        cmp     #$0F                    ; 7AB3
        beq     L7AD3                   ; 7AB5
L7AB7:  clc                             ; 7AB7
        tya                             ; 7AB8
        adc     #$10                    ; 7AB9
        sta     $1CCA,x                 ; 7ABB
        tay                             ; 7ABE
        lda     $1CE2,x                 ; 7ABF
        and     #$80                    ; 7AC2
        ora     #$41                    ; 7AC4
        sta     $1CE2,x                 ; 7AC6
        bne     L7AD6                   ; 7AC9
L7ACB:  bit     $3C                     ; 7ACB
        bmi     L7AD3                   ; 7ACD
        lda     $E1                     ; 7ACF
        beq     L7AB7                   ; 7AD1
L7AD3:  inc     $1CE2,x                 ; 7AD3
L7AD6:  lda     $3D00,y                 ; 7AD6
        sta     $28                     ; 7AD9
        lda     $3E00,y                 ; 7ADB
        bne     L7AE8                   ; 7ADE
L7AE0:  lda     $1E00,y                 ; 7AE0
        sta     $28                     ; 7AE3
        lda     $1F00,y                 ; 7AE5
L7AE8:  sta     $2A                     ; 7AE8
        tya                             ; 7AEA
        and     #$0F                    ; 7AEB
        bne     L7B0B                   ; 7AED
        tya                             ; 7AEF
        jsr     L7B77                   ; 7AF0
        lda     $1CE2,x                 ; 7AF3
        and     #$07                    ; 7AF6
        bne     L7B0A                   ; 7AF8
        bit     $3C                     ; 7AFA
        bmi     L7B03                   ; 7AFC
        tya                             ; 7AFE
        and     #$F0                    ; 7AFF
        beq     L7B0A                   ; 7B01
L7B03:  tya                             ; 7B03
        clc                             ; 7B04
        adc     #$10                    ; 7B05
        jsr     L7B77                   ; 7B07
L7B0A:  tya                             ; 7B0A
L7B0B:  and     #$0E                    ; 7B0B
        lsr     $1CC3,x                 ; 7B0D
        adc     #$00                    ; 7B10
        eor     #$41                    ; 7B12
        sta     $1CC3,x                 ; 7B14
        ldy     $1D                     ; 7B17
        jmp     L7BCC                   ; 7B19

; ----------------------------------------------------------------------------
L7B1C:  lda     $1CE2,x                 ; 7B1C
        bpl     L7B43                   ; 7B1F
        lda     $1CE8                   ; 7B21
        bne     L7B2D                   ; 7B24
        lda     #$00                    ; 7B26
        sta     $1CE2,x                 ; 7B28
        beq     L7B58                   ; 7B2B
L7B2D:  tya                             ; 7B2D
        and     #$0F                    ; 7B2E
        cmp     #$0F                    ; 7B30
        bcs     L7B64                   ; 7B32
        tya                             ; 7B34
        and     #$0F                    ; 7B35
        bne     L7B3F                   ; 7B37
        inc     $1CEE                   ; 7B39
        dec     $1CEF                   ; 7B3C
L7B3F:  iny                             ; 7B3F
        jmp     L7B64                   ; 7B40

; ----------------------------------------------------------------------------
L7B43:  lda     $1CE8                   ; 7B43
        beq     L7B53                   ; 7B46
        lda     $35                     ; 7B48
        bne     L7B53                   ; 7B4A
        tya                             ; 7B4C
        and     #$0F                    ; 7B4D
        cmp     #$04                    ; 7B4F
        bcc     L7B68                   ; 7B51
L7B53:  tya                             ; 7B53
        and     #$0F                    ; 7B54
        beq     L7B64                   ; 7B56
L7B58:  dey                             ; 7B58
        tya                             ; 7B59
        and     #$0F                    ; 7B5A
        bne     L7B64                   ; 7B5C
        inc     $1CEF                   ; 7B5E
        dec     $1CEE                   ; 7B61
L7B64:  tya                             ; 7B64
        sta     $1CCA,x                 ; 7B65
L7B68:  rts                             ; 7B68

; ----------------------------------------------------------------------------
L7B69:  bit     $3C                     ; 7B69
        bpl     L7B72                   ; 7B6B
        jsr     L78B1                   ; 7B6D
        lsr     a                       ; 7B70
        rts                             ; 7B71

; ----------------------------------------------------------------------------
L7B72:  lda     $E1                     ; 7B72
        cmp     $37                     ; 7B74
        rts                             ; 7B76

; ----------------------------------------------------------------------------
L7B77:  lsr     a                       ; 7B77
        lsr     a                       ; 7B78
        lsr     a                       ; 7B79
        lsr     a                       ; 7B7A
        cmp     $37                     ; 7B7B
        bne     L7B84                   ; 7B7D
        lda     #$02                    ; 7B7F
        sta     $1CFA                   ; 7B81
L7B84:  rts                             ; 7B84

; ----------------------------------------------------------------------------
        dec     $1CE2,x                 ; 7B85
        bne     L7B68                   ; 7B88
        jmp     L78F1                   ; 7B8A

; ----------------------------------------------------------------------------
        clc                             ; 7B8D
        lda     $1CD1,x                 ; 7B8E
        adc     #$51                    ; 7B91
        sta     $1CD1,x                 ; 7B93
        bcc     L7BA6                   ; 7B96
        jsr     L7BA9                   ; 7B98
        ldx     $E2                     ; 7B9B
        dec     $1CCA,x                 ; 7B9D
        ldy     $1CCA,x                 ; 7BA0
        jsr     L7BA9                   ; 7BA3
L7BA6:  rts                             ; 7BA6

; ----------------------------------------------------------------------------
        rts                             ; 7BA7

; ----------------------------------------------------------------------------
        rts                             ; 7BA8

; ----------------------------------------------------------------------------
L7BA9:  ldx     $35                     ; 7BA9
        lda     L8C0E,x                 ; 7BAB
        sta     $1E                     ; 7BAE
        lda     $1E00,y                 ; 7BB0
        sta     $28                     ; 7BB3
        lda     $1F00,y                 ; 7BB5
        sta     $2A                     ; 7BB8
        clc                             ; 7BBA
        tya                             ; 7BBB
        adc     #$10                    ; 7BBC
        tay                             ; 7BBE
        lda     $1E00,y                 ; 7BBF
        sta     $29                     ; 7BC2
        lda     $1F00,y                 ; 7BC4
        sta     $2B                     ; 7BC7
        jmp     L7F18                   ; 7BC9

; ----------------------------------------------------------------------------
L7BCC:  sta     $F4                     ; 7BCC
        ldx     $E2                     ; 7BCE
        bne     L7BD9                   ; 7BD0
        sty     COLOR3                  ; 7BD2
        sty     COLPF3                  ; 7BD4
        beq     L7BDF                   ; 7BD7
L7BD9:  tya                             ; 7BD9
        sta     SDMCTL,x                ; 7BDA
        sta     GRAFM_TRIG1,x           ; 7BDC
L7BDF:  clc                             ; 7BDF
        txa                             ; 7BE0
        adc     #$03                    ; 7BE1
        sta     $23                     ; 7BE3
        lda     $1CD8,x                 ; 7BE5
        sta     $22                     ; 7BE8
        lda     #$00                    ; 7BEA
        ldy     $1CDD,x                 ; 7BEC
L7BEF:  sta     ($22),y                 ; 7BEF
        dey                             ; 7BF1
        bpl     L7BEF                   ; 7BF2
        ldy     $F4                     ; 7BF4
        lda     L8DC1,y                 ; 7BF6
        sta     $20                     ; 7BF9
        lda     L8E21,y                 ; 7BFB
        sta     $21                     ; 7BFE
        lda     L8E81,y                 ; 7C00
        bpl     L7C13                   ; 7C03
        and     #$7F                    ; 7C05
        sta     $1CDD,x                 ; 7C07
        clc                             ; 7C0A
        lda     #$28                    ; 7C0B
        adc     $28                     ; 7C0D
        ldy     #$01                    ; 7C0F
        bne     L7C1D                   ; 7C11
L7C13:  sta     $1CDD,x                 ; 7C13
        clc                             ; 7C16
        lda     #$2C                    ; 7C17
        adc     $28                     ; 7C19
        ldy     #$00                    ; 7C1B
L7C1D:  cpx     #$00                    ; 7C1D
        beq     L7C2A                   ; 7C1F
        sta     $BFFF,x                 ; 7C21
        tya                             ; 7C24
        sta     HPOSM3_P3PF,x           ; 7C25
        bpl     L7C4A                   ; 7C28
L7C2A:  pha                             ; 7C2A
        lda     L7C63,y                 ; 7C2B
        sta     SIZEM_P0PL              ; 7C2E
        tya                             ; 7C31
        asl     a                       ; 7C32
        adc     #$02                    ; 7C33
        sta     $F5                     ; 7C35
        pla                             ; 7C37
        sta     HPOSM3_P3PF             ; 7C38
        adc     $F5                     ; 7C3B
        sta     HPOSM2_P2PF             ; 7C3D
        adc     $F5                     ; 7C40
        sta     HPOSM1_P1PF             ; 7C42
        adc     $F5                     ; 7C45
        sta     HPOSM0_P0PF             ; 7C47
L7C4A:  ldy     $1CDD,x                 ; 7C4A
        tya                             ; 7C4D
        lsr     a                       ; 7C4E
        eor     #$FF                    ; 7C4F
        sec                             ; 7C51
        adc     $2A                     ; 7C52
        adc     #$3C                    ; 7C54
        sta     $1CD8,x                 ; 7C56
        sta     $22                     ; 7C59
L7C5B:  lda     ($20),y                 ; 7C5B
        sta     ($22),y                 ; 7C5D
        dey                             ; 7C5F
        bpl     L7C5B                   ; 7C60
        rts                             ; 7C62

; ----------------------------------------------------------------------------
L7C63:  .byte   $00,$55                 ; 7C63
; ----------------------------------------------------------------------------
L7C65:  rts                             ; 7C65

; ----------------------------------------------------------------------------
        ldx     #$0F                    ; 7C66
        stx     $33                     ; 7C68
        lda     #$08                    ; 7C6A
        bit     RTCLOK                  ; 7C6C
        beq     L7C73                   ; 7C6E
        jmp     L7CAC                   ; 7C70

; ----------------------------------------------------------------------------
L7C73:  ldx     $33                     ; 7C73
        txa                             ; 7C75
        eor     SKRES_RANDOM            ; 7C76
        and     #$0F                    ; 7C79
        cmp     $1C80,x                 ; 7C7B
        bne     L7CA1                   ; 7C7E
        lda     $1C80,x                 ; 7C80
        beq     L7C8A                   ; 7C83
        bpl     L7C90                   ; 7C85
        inc     $1C80,x                 ; 7C87
L7C8A:  inc     $1C80,x                 ; 7C8A
        jmp     L7CDB                   ; 7C8D

; ----------------------------------------------------------------------------
L7C90:  cmp     #$0D                    ; 7C90
        beq     L7CA1                   ; 7C92
        sec                             ; 7C94
        sbc     #$01                    ; 7C95
        inc     $1C80,x                 ; 7C97
        eor     #$0F                    ; 7C9A
        sta     $F4                     ; 7C9C
        jmp     L7CFE                   ; 7C9E

; ----------------------------------------------------------------------------
L7CA1:  dec     $33                     ; 7CA1
        bmi     L7CAB                   ; 7CA3
        bne     L7C73                   ; 7CA5
        bit     $3C                     ; 7CA7
        bmi     L7C73                   ; 7CA9
L7CAB:  rts                             ; 7CAB

; ----------------------------------------------------------------------------
L7CAC:  ldx     $33                     ; 7CAC
        txa                             ; 7CAE
        eor     SKRES_RANDOM            ; 7CAF
        and     #$0F                    ; 7CB2
        cmp     $1C80,x                 ; 7CB4
        bne     L7CD0                   ; 7CB7
        lda     $1C80,x                 ; 7CB9
        bmi     L7CD0                   ; 7CBC
        dec     $1C80,x                 ; 7CBE
        bpl     L7CC6                   ; 7CC1
        jmp     L7CDB                   ; 7CC3

; ----------------------------------------------------------------------------
L7CC6:  lda     $1C80,x                 ; 7CC6
        eor     #$0F                    ; 7CC9
        sta     $F4                     ; 7CCB
        jmp     L7CFE                   ; 7CCD

; ----------------------------------------------------------------------------
L7CD0:  dec     $33                     ; 7CD0
        bmi     L7CAB                   ; 7CD2
        bne     L7CAC                   ; 7CD4
        bit     $3C                     ; 7CD6
        bmi     L7CAC                   ; 7CD8
        rts                             ; 7CDA

; ----------------------------------------------------------------------------
L7CDB:  lda     #$55                    ; 7CDB
        sta     $1E                     ; 7CDD
        ldx     $33                     ; 7CDF
        lda     $81,x                   ; 7CE1
        sta     $28                     ; 7CE3
        lda     $91,x                   ; 7CE5
        sta     $2A                     ; 7CE7
        txa                             ; 7CE9
        asl     a                       ; 7CEA
        asl     a                       ; 7CEB
        asl     a                       ; 7CEC
        asl     a                       ; 7CED
        ora     #$0F                    ; 7CEE
        tay                             ; 7CF0
        lda     $3D00,y                 ; 7CF1
        sta     $29                     ; 7CF4
        lda     $3E00,y                 ; 7CF6
        sta     $2B                     ; 7CF9
        jmp     L7F04                   ; 7CFB

; ----------------------------------------------------------------------------
L7CFE:  lda     #$55                    ; 7CFE
        sta     $1E                     ; 7D00
        lda     $33                     ; 7D02
        asl     a                       ; 7D04
        asl     a                       ; 7D05
        asl     a                       ; 7D06
        asl     a                       ; 7D07
        ora     $F4                     ; 7D08
        tay                             ; 7D0A
        lda     $3D00,y                 ; 7D0B
        sta     $28                     ; 7D0E
        lda     $3E00,y                 ; 7D10
        sta     $2A                     ; 7D13
        lda     $3CFF,y                 ; 7D15
        sta     $29                     ; 7D18
        lda     $3DFF,y                 ; 7D1A
        sta     $2B                     ; 7D1D
        jmp     L7F04                   ; 7D1F

; ----------------------------------------------------------------------------
L7D22:  sta     $27                     ; 7D22
        lsr     a                       ; 7D24
        sta     $26                     ; 7D25
L7D27:  clc                             ; 7D27
        lda     $22                     ; 7D28
        adc     #$28                    ; 7D2A
        sta     $22                     ; 7D2C
        bcc     L7D33                   ; 7D2E
        inc     $23                     ; 7D30
        clc                             ; 7D32
L7D33:  lda     $26                     ; 7D33
        adc     $24                     ; 7D35
        cmp     $25                     ; 7D37
        bcc     L7D3E                   ; 7D39
        sbc     $25                     ; 7D3B
        inx                             ; 7D3D
L7D3E:  sta     $26                     ; 7D3E
        ldy     L83BB,x                 ; 7D40
        lda     L845B,x                 ; 7D43
        ora     ($22),y                 ; 7D46
        sta     ($22),y                 ; 7D48
        dec     $27                     ; 7D4A
        bne     L7D27                   ; 7D4C
        rts                             ; 7D4E

; ----------------------------------------------------------------------------
L7D4F:  ldy     $2A                     ; 7D4F
        lda     L859B,y                 ; 7D51
        sta     $22                     ; 7D54
        lda     L863B,y                 ; 7D56
        sec                             ; 7D59
        sbc     $E7                     ; 7D5A
        sta     $23                     ; 7D5C
        ldx     $28                     ; 7D5E
        ldy     L83BB,x                 ; 7D60
        lda     L845B,x                 ; 7D63
        ora     ($22),y                 ; 7D66
        sta     ($22),y                 ; 7D68
        sec                             ; 7D6A
        txa                             ; 7D6B
        sbc     $29                     ; 7D6C
        bcs     L7D96                   ; 7D6E
        eor     #$FF                    ; 7D70
        adc     #$01                    ; 7D72
        sta     $24                     ; 7D74
        sec                             ; 7D76
        lda     $2A                     ; 7D77
        sbc     $2B                     ; 7D79
        bcs     L7D8A                   ; 7D7B
        eor     #$FF                    ; 7D7D
        adc     #$01                    ; 7D7F
        sta     $25                     ; 7D81
        cmp     $24                     ; 7D83
        bcs     L7D22                   ; 7D85
        jmp     L7E17                   ; 7D87

; ----------------------------------------------------------------------------
L7D8A:  sta     $25                     ; 7D8A
        cmp     $24                     ; 7D8C
        bcs     L7D93                   ; 7D8E
        jmp     L7E48                   ; 7D90

; ----------------------------------------------------------------------------
L7D93:  jmp     L7ED7                   ; 7D93

; ----------------------------------------------------------------------------
L7D96:  sta     $24                     ; 7D96
        sec                             ; 7D98
        lda     $2A                     ; 7D99
        sbc     $2B                     ; 7D9B
        bcs     L7DAF                   ; 7D9D
        eor     #$FF                    ; 7D9F
        adc     #$01                    ; 7DA1
        sta     $25                     ; 7DA3
        cmp     $24                     ; 7DA5
        bcs     L7DAC                   ; 7DA7
        jmp     L7E79                   ; 7DA9

; ----------------------------------------------------------------------------
L7DAC:  jmp     L7EAA                   ; 7DAC

; ----------------------------------------------------------------------------
L7DAF:  sta     $25                     ; 7DAF
        cmp     $24                     ; 7DB1
        bcs     L7DE6                   ; 7DB3
        lda     $24                     ; 7DB5
        sta     $27                     ; 7DB7
        lsr     a                       ; 7DB9
        sta     $26                     ; 7DBA
L7DBC:  dex                             ; 7DBC
        clc                             ; 7DBD
        lda     $26                     ; 7DBE
        adc     $25                     ; 7DC0
        sta     $26                     ; 7DC2
        cmp     $24                     ; 7DC4
        bcc     L7DD7                   ; 7DC6
        sbc     $24                     ; 7DC8
        sta     $26                     ; 7DCA
        sec                             ; 7DCC
        lda     $22                     ; 7DCD
        sbc     #$28                    ; 7DCF
        sta     $22                     ; 7DD1
        bcs     L7DD7                   ; 7DD3
        dec     $23                     ; 7DD5
L7DD7:  ldy     L83BB,x                 ; 7DD7
        lda     L845B,x                 ; 7DDA
        ora     ($22),y                 ; 7DDD
        sta     ($22),y                 ; 7DDF
        dec     $27                     ; 7DE1
        bne     L7DBC                   ; 7DE3
        rts                             ; 7DE5

; ----------------------------------------------------------------------------
L7DE6:  lda     $25                     ; 7DE6
        beq     L7E16                   ; 7DE8
        sta     $27                     ; 7DEA
        lsr     a                       ; 7DEC
        sta     $26                     ; 7DED
L7DEF:  sec                             ; 7DEF
        lda     $22                     ; 7DF0
        sbc     #$28                    ; 7DF2
        sta     $22                     ; 7DF4
        bcs     L7DFA                   ; 7DF6
        dec     $23                     ; 7DF8
L7DFA:  clc                             ; 7DFA
        lda     $26                     ; 7DFB
        adc     $24                     ; 7DFD
        cmp     $25                     ; 7DFF
        bcc     L7E06                   ; 7E01
        sbc     $25                     ; 7E03
        dex                             ; 7E05
L7E06:  sta     $26                     ; 7E06
        ldy     L83BB,x                 ; 7E08
        lda     L845B,x                 ; 7E0B
        ora     ($22),y                 ; 7E0E
        sta     ($22),y                 ; 7E10
        dec     $27                     ; 7E12
        bne     L7DEF                   ; 7E14
L7E16:  rts                             ; 7E16

; ----------------------------------------------------------------------------
L7E17:  lda     $24                     ; 7E17
        sta     $27                     ; 7E19
        lsr     a                       ; 7E1B
        sta     $26                     ; 7E1C
L7E1E:  inx                             ; 7E1E
        clc                             ; 7E1F
        lda     $26                     ; 7E20
        adc     $25                     ; 7E22
        sta     $26                     ; 7E24
        cmp     $24                     ; 7E26
        bcc     L7E39                   ; 7E28
        sbc     $24                     ; 7E2A
        sta     $26                     ; 7E2C
        clc                             ; 7E2E
        lda     $22                     ; 7E2F
        adc     #$28                    ; 7E31
        sta     $22                     ; 7E33
        bcc     L7E39                   ; 7E35
        inc     $23                     ; 7E37
L7E39:  ldy     L83BB,x                 ; 7E39
        lda     L845B,x                 ; 7E3C
        ora     ($22),y                 ; 7E3F
        sta     ($22),y                 ; 7E41
        dec     $27                     ; 7E43
        bne     L7E1E                   ; 7E45
        rts                             ; 7E47

; ----------------------------------------------------------------------------
L7E48:  lda     $24                     ; 7E48
        sta     $27                     ; 7E4A
        lsr     a                       ; 7E4C
        sta     $26                     ; 7E4D
L7E4F:  inx                             ; 7E4F
        clc                             ; 7E50
        lda     $26                     ; 7E51
        adc     $25                     ; 7E53
        sta     $26                     ; 7E55
        cmp     $24                     ; 7E57
        bcc     L7E6A                   ; 7E59
        sbc     $24                     ; 7E5B
        sta     $26                     ; 7E5D
        sec                             ; 7E5F
        lda     $22                     ; 7E60
        sbc     #$28                    ; 7E62
        sta     $22                     ; 7E64
        bcs     L7E6A                   ; 7E66
        dec     $23                     ; 7E68
L7E6A:  ldy     L83BB,x                 ; 7E6A
        lda     L845B,x                 ; 7E6D
        ora     ($22),y                 ; 7E70
        sta     ($22),y                 ; 7E72
        dec     $27                     ; 7E74
        bne     L7E4F                   ; 7E76
        rts                             ; 7E78

; ----------------------------------------------------------------------------
L7E79:  lda     $24                     ; 7E79
        sta     $27                     ; 7E7B
        lsr     a                       ; 7E7D
        sta     $26                     ; 7E7E
L7E80:  dex                             ; 7E80
        clc                             ; 7E81
        lda     $26                     ; 7E82
        adc     $25                     ; 7E84
        sta     $26                     ; 7E86
        cmp     $24                     ; 7E88
        bcc     L7E9B                   ; 7E8A
        sbc     $24                     ; 7E8C
        sta     $26                     ; 7E8E
        clc                             ; 7E90
        lda     $22                     ; 7E91
        adc     #$28                    ; 7E93
        sta     $22                     ; 7E95
        bcc     L7E9B                   ; 7E97
        inc     $23                     ; 7E99
L7E9B:  ldy     L83BB,x                 ; 7E9B
        lda     L845B,x                 ; 7E9E
        ora     ($22),y                 ; 7EA1
        sta     ($22),y                 ; 7EA3
        dec     $27                     ; 7EA5
        bne     L7E80                   ; 7EA7
        rts                             ; 7EA9

; ----------------------------------------------------------------------------
L7EAA:  sta     $27                     ; 7EAA
        lsr     a                       ; 7EAC
        sta     $26                     ; 7EAD
L7EAF:  clc                             ; 7EAF
        lda     $22                     ; 7EB0
        adc     #$28                    ; 7EB2
        sta     $22                     ; 7EB4
        bcc     L7EBB                   ; 7EB6
        inc     $23                     ; 7EB8
        clc                             ; 7EBA
L7EBB:  lda     $26                     ; 7EBB
        adc     $24                     ; 7EBD
        cmp     $25                     ; 7EBF
        bcc     L7EC6                   ; 7EC1
        sbc     $25                     ; 7EC3
        dex                             ; 7EC5
L7EC6:  sta     $26                     ; 7EC6
        ldy     L83BB,x                 ; 7EC8
        lda     L845B,x                 ; 7ECB
        ora     ($22),y                 ; 7ECE
        sta     ($22),y                 ; 7ED0
        dec     $27                     ; 7ED2
        bne     L7EAF                   ; 7ED4
        rts                             ; 7ED6

; ----------------------------------------------------------------------------
L7ED7:  sta     $27                     ; 7ED7
        lsr     a                       ; 7ED9
        sta     $26                     ; 7EDA
L7EDC:  sec                             ; 7EDC
        lda     $22                     ; 7EDD
        sbc     #$28                    ; 7EDF
        sta     $22                     ; 7EE1
        bcs     L7EE7                   ; 7EE3
        dec     $23                     ; 7EE5
L7EE7:  clc                             ; 7EE7
        lda     $26                     ; 7EE8
        adc     $24                     ; 7EEA
        cmp     $25                     ; 7EEC
        bcc     L7EF3                   ; 7EEE
        sbc     $25                     ; 7EF0
        inx                             ; 7EF2
L7EF3:  sta     $26                     ; 7EF3
        ldy     L83BB,x                 ; 7EF5
        lda     L845B,x                 ; 7EF8
        ora     ($22),y                 ; 7EFB
        sta     ($22),y                 ; 7EFD
        dec     $27                     ; 7EFF
        bne     L7EDC                   ; 7F01
        rts                             ; 7F03

; ----------------------------------------------------------------------------
L7F04:  ldy     $2A                     ; 7F04
        lda     L859B,y                 ; 7F06
        sta     $22                     ; 7F09
        lda     L863B,y                 ; 7F0B
        sec                             ; 7F0E
        sbc     $E7                     ; 7F0F
        sta     $23                     ; 7F11
        ldx     $28                     ; 7F13
        jmp     L7F35                   ; 7F15

; ----------------------------------------------------------------------------
L7F18:  ldy     $2A                     ; 7F18
        lda     L859B,y                 ; 7F1A
        sta     $22                     ; 7F1D
        lda     L863B,y                 ; 7F1F
        sec                             ; 7F22
        sbc     $E7                     ; 7F23
        sta     $23                     ; 7F25
        ldx     $28                     ; 7F27
        ldy     L83BB,x                 ; 7F29
        lda     L845B,x                 ; 7F2C
        and     $1E                     ; 7F2F
        eor     ($22),y                 ; 7F31
        sta     ($22),y                 ; 7F33
L7F35:  sec                             ; 7F35
        txa                             ; 7F36
        sbc     $29                     ; 7F37
        bcs     L7F64                   ; 7F39
        eor     #$FF                    ; 7F3B
        adc     #$01                    ; 7F3D
        sta     $24                     ; 7F3F
        sec                             ; 7F41
        lda     $2A                     ; 7F42
        sbc     $2B                     ; 7F44
        bcs     L7F58                   ; 7F46
        eor     #$FF                    ; 7F48
        adc     #$01                    ; 7F4A
        sta     $25                     ; 7F4C
        cmp     $24                     ; 7F4E
        bcs     L7F55                   ; 7F50
        jmp     L7F89                   ; 7F52

; ----------------------------------------------------------------------------
L7F55:  jmp     L8055                   ; 7F55

; ----------------------------------------------------------------------------
L7F58:  sta     $25                     ; 7F58
        cmp     $24                     ; 7F5A
        bcs     L7F61                   ; 7F5C
        jmp     L7FBC                   ; 7F5E

; ----------------------------------------------------------------------------
L7F61:  jmp     L80B3                   ; 7F61

; ----------------------------------------------------------------------------
L7F64:  sta     $24                     ; 7F64
        sec                             ; 7F66
        lda     $2A                     ; 7F67
        sbc     $2B                     ; 7F69
        bcs     L7F7D                   ; 7F6B
        eor     #$FF                    ; 7F6D
        adc     #$01                    ; 7F6F
        sta     $25                     ; 7F71
        cmp     $24                     ; 7F73
        bcs     L7F7A                   ; 7F75
        jmp     L7FEF                   ; 7F77

; ----------------------------------------------------------------------------
L7F7A:  jmp     L8084                   ; 7F7A

; ----------------------------------------------------------------------------
L7F7D:  sta     $25                     ; 7F7D
        cmp     $24                     ; 7F7F
        bcs     L7F86                   ; 7F81
        jmp     L8022                   ; 7F83

; ----------------------------------------------------------------------------
L7F86:  jmp     L80E2                   ; 7F86

; ----------------------------------------------------------------------------
L7F89:  lda     $24                     ; 7F89
        sta     $27                     ; 7F8B
        lsr     a                       ; 7F8D
        sta     $26                     ; 7F8E
L7F90:  inx                             ; 7F90
        clc                             ; 7F91
        lda     $26                     ; 7F92
        adc     $25                     ; 7F94
        sta     $26                     ; 7F96
        cmp     $24                     ; 7F98
        bcc     L7FAB                   ; 7F9A
        sbc     $24                     ; 7F9C
        sta     $26                     ; 7F9E
        clc                             ; 7FA0
        lda     $22                     ; 7FA1
        adc     #$28                    ; 7FA3
        sta     $22                     ; 7FA5
        bcc     L7FAB                   ; 7FA7
        inc     $23                     ; 7FA9
L7FAB:  ldy     L83BB,x                 ; 7FAB
        lda     L845B,x                 ; 7FAE
        and     $1E                     ; 7FB1
        eor     ($22),y                 ; 7FB3
        sta     ($22),y                 ; 7FB5
        dec     $27                     ; 7FB7
        bne     L7F90                   ; 7FB9
        rts                             ; 7FBB

; ----------------------------------------------------------------------------
L7FBC:  lda     $24                     ; 7FBC
        sta     $27                     ; 7FBE
        lsr     a                       ; 7FC0
        sta     $26                     ; 7FC1
L7FC3:  inx                             ; 7FC3
        clc                             ; 7FC4
        lda     $26                     ; 7FC5
        adc     $25                     ; 7FC7
        sta     $26                     ; 7FC9
        cmp     $24                     ; 7FCB
        bcc     L7FDE                   ; 7FCD
        sbc     $24                     ; 7FCF
        sta     $26                     ; 7FD1
        sec                             ; 7FD3
        lda     $22                     ; 7FD4
        sbc     #$28                    ; 7FD6
        sta     $22                     ; 7FD8
        bcs     L7FDE                   ; 7FDA
        dec     $23                     ; 7FDC
L7FDE:  ldy     L83BB,x                 ; 7FDE
        lda     L845B,x                 ; 7FE1
        and     $1E                     ; 7FE4
        eor     ($22),y                 ; 7FE6
        sta     ($22),y                 ; 7FE8
        dec     $27                     ; 7FEA
        bne     L7FC3                   ; 7FEC
        rts                             ; 7FEE

; ----------------------------------------------------------------------------
L7FEF:  lda     $24                     ; 7FEF
        sta     $27                     ; 7FF1
        lsr     a                       ; 7FF3
        sta     $26                     ; 7FF4
L7FF6:  dex                             ; 7FF6
        clc                             ; 7FF7
        lda     $26                     ; 7FF8
        adc     $25                     ; 7FFA
        sta     $26                     ; 7FFC
        cmp     $24                     ; 7FFE
        bcc     L8011                   ; 8000
        sbc     $24                     ; 8002
        sta     $26                     ; 8004
        clc                             ; 8006
        lda     $22                     ; 8007
        adc     #$28                    ; 8009
        sta     $22                     ; 800B
        bcc     L8011                   ; 800D
        inc     $23                     ; 800F
L8011:  ldy     L83BB,x                 ; 8011
        lda     L845B,x                 ; 8014
        and     $1E                     ; 8017
        eor     ($22),y                 ; 8019
        sta     ($22),y                 ; 801B
        dec     $27                     ; 801D
        bne     L7FF6                   ; 801F
        rts                             ; 8021

; ----------------------------------------------------------------------------
L8022:  lda     $24                     ; 8022
        sta     $27                     ; 8024
        lsr     a                       ; 8026
        sta     $26                     ; 8027
L8029:  dex                             ; 8029
        clc                             ; 802A
        lda     $26                     ; 802B
        adc     $25                     ; 802D
        sta     $26                     ; 802F
        cmp     $24                     ; 8031
        bcc     L8044                   ; 8033
        sbc     $24                     ; 8035
        sta     $26                     ; 8037
        sec                             ; 8039
        lda     $22                     ; 803A
        sbc     #$28                    ; 803C
        sta     $22                     ; 803E
        bcs     L8044                   ; 8040
        dec     $23                     ; 8042
L8044:  ldy     L83BB,x                 ; 8044
        lda     L845B,x                 ; 8047
        and     $1E                     ; 804A
        eor     ($22),y                 ; 804C
        sta     ($22),y                 ; 804E
        dec     $27                     ; 8050
        bne     L8029                   ; 8052
        rts                             ; 8054

; ----------------------------------------------------------------------------
L8055:  sta     $27                     ; 8055
        lsr     a                       ; 8057
        sta     $26                     ; 8058
L805A:  clc                             ; 805A
        lda     $22                     ; 805B
        adc     #$28                    ; 805D
        sta     $22                     ; 805F
        bcc     L8066                   ; 8061
        inc     $23                     ; 8063
        clc                             ; 8065
L8066:  lda     $26                     ; 8066
        adc     $24                     ; 8068
        cmp     $25                     ; 806A
        bcc     L8071                   ; 806C
        sbc     $25                     ; 806E
        inx                             ; 8070
L8071:  sta     $26                     ; 8071
        ldy     L83BB,x                 ; 8073
        lda     L845B,x                 ; 8076
        and     $1E                     ; 8079
        eor     ($22),y                 ; 807B
        sta     ($22),y                 ; 807D
        dec     $27                     ; 807F
        bne     L805A                   ; 8081
        rts                             ; 8083

; ----------------------------------------------------------------------------
L8084:  sta     $27                     ; 8084
        lsr     a                       ; 8086
        sta     $26                     ; 8087
L8089:  clc                             ; 8089
        lda     $22                     ; 808A
        adc     #$28                    ; 808C
        sta     $22                     ; 808E
        bcc     L8095                   ; 8090
        inc     $23                     ; 8092
        clc                             ; 8094
L8095:  lda     $26                     ; 8095
        adc     $24                     ; 8097
        cmp     $25                     ; 8099
        bcc     L80A0                   ; 809B
        sbc     $25                     ; 809D
        dex                             ; 809F
L80A0:  sta     $26                     ; 80A0
        ldy     L83BB,x                 ; 80A2
        lda     L845B,x                 ; 80A5
        and     $1E                     ; 80A8
        eor     ($22),y                 ; 80AA
        sta     ($22),y                 ; 80AC
        dec     $27                     ; 80AE
        bne     L8089                   ; 80B0
        rts                             ; 80B2

; ----------------------------------------------------------------------------
L80B3:  sta     $27                     ; 80B3
        lsr     a                       ; 80B5
        sta     $26                     ; 80B6
L80B8:  sec                             ; 80B8
        lda     $22                     ; 80B9
        sbc     #$28                    ; 80BB
        sta     $22                     ; 80BD
        bcs     L80C3                   ; 80BF
        dec     $23                     ; 80C1
L80C3:  clc                             ; 80C3
        lda     $26                     ; 80C4
        adc     $24                     ; 80C6
        cmp     $25                     ; 80C8
        bcc     L80CF                   ; 80CA
        sbc     $25                     ; 80CC
        inx                             ; 80CE
L80CF:  sta     $26                     ; 80CF
        ldy     L83BB,x                 ; 80D1
        lda     L845B,x                 ; 80D4
        and     $1E                     ; 80D7
        eor     ($22),y                 ; 80D9
        sta     ($22),y                 ; 80DB
        dec     $27                     ; 80DD
        bne     L80B8                   ; 80DF
        rts                             ; 80E1

; ----------------------------------------------------------------------------
L80E2:  lda     $25                     ; 80E2
        beq     L8114                   ; 80E4
        sta     $27                     ; 80E6
        lsr     a                       ; 80E8
        sta     $26                     ; 80E9
L80EB:  sec                             ; 80EB
        lda     $22                     ; 80EC
        sbc     #$28                    ; 80EE
        sta     $22                     ; 80F0
        bcs     L80F6                   ; 80F2
        dec     $23                     ; 80F4
L80F6:  clc                             ; 80F6
        lda     $26                     ; 80F7
        adc     $24                     ; 80F9
        cmp     $25                     ; 80FB
        bcc     L8102                   ; 80FD
        sbc     $25                     ; 80FF
        dex                             ; 8101
L8102:  sta     $26                     ; 8102
        ldy     L83BB,x                 ; 8104
        lda     L845B,x                 ; 8107
        and     $1E                     ; 810A
        eor     ($22),y                 ; 810C
        sta     ($22),y                 ; 810E
        dec     $27                     ; 8110
        bne     L80EB                   ; 8112
L8114:  rts                             ; 8114

; ----------------------------------------------------------------------------
L8115:  lda     #$80                    ; 8115
        sta     $1CF6                   ; 8117
        asl     a                       ; 811A
        sta     $1CF7                   ; 811B
        beq     L8166                   ; 811E
L8120:  lda     #$80                    ; 8120
        sta     $1CF7                   ; 8122
        asl     a                       ; 8125
        sta     $1CF6                   ; 8126
        beq     L8166                   ; 8129
        ldx     $0299                   ; 812B
        ldy     #$00                    ; 812E
        sty     $0299                   ; 8130
        sty     ATRACT                  ; 8133
        cpx     #$05                    ; 8135
        bcc     L8166                   ; 8137
        bit     $1CF7                   ; 8139
        bmi     L8115                   ; 813C
        cmp     #$0C                    ; 813E
        bcs     L8169                   ; 8140
        sta     $0298                   ; 8142
        bit     $1CF6                   ; 8145
        bpl     L8166                   ; 8148
        tay                             ; 814A
        beq     L8120                   ; 814B
        cmp     #$0A                    ; 814D
        bcc     L8166                   ; 814F
        beq     L815E                   ; 8151
        lda     $1CF4                   ; 8153
        eor     #$40                    ; 8156
        sta     $1CF4                   ; 8158
        jmp     L8161                   ; 815B

; ----------------------------------------------------------------------------
L815E:  inc     $1CF8                   ; 815E
L8161:  lda     #$80                    ; 8161
L8163:  sta     $1CF6                   ; 8163
L8166:  jmp     L6111                   ; 8166

; ----------------------------------------------------------------------------
L8169:  beq     L8178                   ; 8169
        cmp     #$0D                    ; 816B
        beq     L8184                   ; 816D
        bit     $1CF6                   ; 816F
        bmi     L8166                   ; 8172
        lda     #$C0                    ; 8174
        bne     L8163                   ; 8176
L8178:  bit     $1CF6                   ; 8178
        bpl     L8166                   ; 817B
        lda     #$00                    ; 817D
        sta     $1CF7                   ; 817F
        beq     L8163                   ; 8182
L8184:  bit     $1CF6                   ; 8184
        bpl     L8192                   ; 8187
        bvc     L8166                   ; 8189
        lda     $1CF6                   ; 818B
        ora     #$01                    ; 818E
        bne     L8163                   ; 8190
L8192:  lda     $1CF6                   ; 8192
        eor     #$40                    ; 8195
        jmp     L8163                   ; 8197

; ----------------------------------------------------------------------------
        bit     $1CF7                   ; 819A
        bmi     L81A4                   ; 819D
        lda     #$FF                    ; 819F
        sta     $0297                   ; 81A1
L81A4:  pla                             ; 81A4
        rti                             ; 81A5

; ----------------------------------------------------------------------------
L81A6:  lda     #$00                    ; 81A6
        sta     $F4                     ; 81A8
        sta     $F6                     ; 81AA
        bit     $1CF4                   ; 81AC
        tax                             ; 81AF
        bit     $1CF5                   ; 81B0
        bpl     L81B7                   ; 81B3
        ldx     #$02                    ; 81B5
L81B7:  lda     PADDL0,x                ; 81B7
        cmp     $E3,x                   ; 81B9
        bcs     L81BF                   ; 81BB
        sta     $E3,x                   ; 81BD
L81BF:  cmp     $E4,x                   ; 81BF
        bcc     L81C5                   ; 81C1
        sta     $E4,x                   ; 81C3
L81C5:  lda     $E4,x                   ; 81C5
        sec                             ; 81C7
        sbc     $E3,x                   ; 81C8
        lsr     a                       ; 81CA
        ror     $F4                     ; 81CB
        lsr     a                       ; 81CD
        ror     $F4                     ; 81CE
        lsr     a                       ; 81D0
        ror     $F4                     ; 81D1
        lsr     a                       ; 81D3
        ror     $F4                     ; 81D4
        lsr     a                       ; 81D6
        ror     $F4                     ; 81D7
        sta     $F5                     ; 81D9
        lda     $E4,x                   ; 81DB
        sta     $31                     ; 81DD
        ldy     #$1F                    ; 81DF
L81E1:  sec                             ; 81E1
        lda     $F6                     ; 81E2
        sbc     $F4                     ; 81E4
        sta     $F6                     ; 81E6
        lda     $31                     ; 81E8
        sbc     $F5                     ; 81EA
        cmp     PADDL0,x                ; 81EC
        bcc     L81F5                   ; 81EE
        sta     $31                     ; 81F0
        dey                             ; 81F2
        bne     L81E1                   ; 81F3
L81F5:  lda     L81F9,y                 ; 81F5
        rts                             ; 81F8

; ----------------------------------------------------------------------------
L81F9:  .byte   $F6,$F8,$FA,$FC,$FD,$FD,$FE,$FE; 81F9
        .byte   $FF,$FF,$FF,$FF,$00,$00,$00,$00; 8201
        .byte   $00,$00,$00,$00,$01,$01,$01,$01; 8209
        .byte   $02,$02,$03,$03,$04,$06,$08,$0A; 8211
; ----------------------------------------------------------------------------
L8219:  ldx     L83AF,y                 ; 8219
        bpl     L8232                   ; 821C
        ldx     #$06                    ; 821E
L8220:  lda     $02B0,x                 ; 8220
        beq     L8232                   ; 8223
        dex                             ; 8225
        dex                             ; 8226
        bpl     L8220                   ; 8227
        lda     L83AF,y                 ; 8229
        and     #$0F                    ; 822C
        bne     L8231                   ; 822E
        rts                             ; 8230

; ----------------------------------------------------------------------------
L8231:  tax                             ; 8231
L8232:  lda     L8397,y                 ; 8232
        sta     $EC,x                   ; 8235
        inx                             ; 8237
        lda     L83A3,y                 ; 8238
        sta     $EC,x                   ; 823B
        tay                             ; 823D
        jsr     L8244                   ; 823E
        dex                             ; 8241
        ldy     $EC,x                   ; 8242
L8244:  lda     L82DD,y                 ; 8244
        sta     $02A0,x                 ; 8247
        lda     L82DE,y                 ; 824A
        sta     $02A8,x                 ; 824D
        lda     L82E0,y                 ; 8250
        sta     $02B0,x                 ; 8253
        rts                             ; 8256

; ----------------------------------------------------------------------------
L8257:  ldx     #$07                    ; 8257
        lda     #$00                    ; 8259
L825B:  sta     AUDF1_POT0,x            ; 825B
        sta     $02A8,x                 ; 825E
        sta     $02A0,x                 ; 8261
        dex                             ; 8264
        bpl     L825B                   ; 8265
        rts                             ; 8267

; ----------------------------------------------------------------------------
L8268:  lda     #$00                    ; 8268
L826A:  sta     AUDF1_POT0,x            ; 826A
        dex                             ; 826D
        bpl     L826A                   ; 826E
        rts                             ; 8270

; ----------------------------------------------------------------------------
L8271:  ldx     #$07                    ; 8271
        bit     $1CF6                   ; 8273
        bvs     L8268                   ; 8276
        bmi     L8268                   ; 8278
L827A:  lda     $02A0,x                 ; 827A
        sta     AUDF1_POT0,x            ; 827D
        dex                             ; 8280
        bpl     L827A                   ; 8281
        ldx     #$07                    ; 8283
L8285:  lda     $02A8,x                 ; 8285
        beq     L82D9                   ; 8288
        dec     $02A8,x                 ; 828A
        bne     L82D9                   ; 828D
        ldy     $EC,x                   ; 828F
        dec     $02B0,x                 ; 8291
        bne     L82B2                   ; 8294
        iny                             ; 8296
        iny                             ; 8297
        iny                             ; 8298
        iny                             ; 8299
        lda     L82DE,y                 ; 829A
        beq     L82D6                   ; 829D
        sty     $EC,x                   ; 829F
        sta     $02A8,x                 ; 82A1
        lda     L82DD,y                 ; 82A4
        sta     $02A0,x                 ; 82A7
        lda     L82E0,y                 ; 82AA
        sta     $02B0,x                 ; 82AD
        bne     L82D9                   ; 82B0
L82B2:  lda     L82DE,y                 ; 82B2
        sta     $02A8,x                 ; 82B5
        txa                             ; 82B8
        lsr     a                       ; 82B9
        bcs     L82C5                   ; 82BA
        lda     $02A0,x                 ; 82BC
        adc     L82DF,y                 ; 82BF
        jmp     L82D6                   ; 82C2

; ----------------------------------------------------------------------------
L82C5:  lda     $02A0,x                 ; 82C5
        pha                             ; 82C8
        and     #$F0                    ; 82C9
        sta     $F8                     ; 82CB
        clc                             ; 82CD
        pla                             ; 82CE
        adc     L82DF,y                 ; 82CF
        and     #$0F                    ; 82D2
        ora     $F8                     ; 82D4
L82D6:  sta     $02A0,x                 ; 82D6
L82D9:  dex                             ; 82D9
        bpl     L8285                   ; 82DA
        rts                             ; 82DC

; ----------------------------------------------------------------------------
L82DD:  .byte   $10                     ; 82DD
L82DE:  .byte   $01                     ; 82DE
L82DF:  .byte   $0E                     ; 82DF
L82E0:  .byte   $10,$00,$00,$A2,$01,$F0,$10,$00; 82E0
        .byte   $00,$08,$02,$20,$0A,$08,$02,$01; 82E8
        .byte   $09,$10,$07,$04,$0C,$00,$00,$08; 82F0
        .byte   $02,$00,$0A,$68,$02,$00,$09,$68; 82F8
        .byte   $09,$FF,$09,$00,$00,$40,$01,$00; 8300
        .byte   $01,$40,$01,$FE,$20,$30,$01,$FE; 8308
        .byte   $18,$20,$01,$FE,$10,$18,$01,$FE; 8310
        .byte   $0C,$14,$01,$FE,$0A,$12,$01,$FE; 8318
        .byte   $09,$10,$01,$FE,$08,$00,$00,$A8; 8320
        .byte   $70,$00,$01,$00,$00,$0F,$02,$00; 8328
        .byte   $01,$00,$00,$A2,$02,$40,$01,$00; 8330
        .byte   $00,$00,$02,$02,$09,$00,$00,$08; 8338
        .byte   $02,$FF,$09,$00,$00,$80,$01,$D0; 8340
        .byte   $03,$00,$00,$A1,$01,$02,$03,$00; 8348
        .byte   $00,$01,$04,$02,$10,$00,$00,$86; 8350
        .byte   $10,$00,$04,$00,$00,$C0,$01,$FF; 8358
        .byte   $FF,$00,$00,$28,$FF,$00,$01,$00; 8360
        .byte   $00,$10,$06,$01,$40,$00,$00,$86; 8368
        .byte   $40,$00,$06,$00,$00,$B0,$01,$00; 8370
        .byte   $FF,$00,$00,$C8,$01,$04,$80,$C8; 8378
        .byte   $01,$04,$7F,$00,$00,$C0,$01,$00; 8380
        .byte   $01,$00,$00,$20,$40,$00,$03,$00; 8388
        .byte   $00,$A8,$20,$F8,$06,$00,$00; 8390
L8397:  .byte   $00,$0C,$68,$50,$5C,$74,$80,$28; 8397
        .byte   $8C,$98,$A8,$AE         ; 839F
L83A3:  .byte   $06,$1A,$6E,$56,$62,$7A,$86,$4A; 83A3
        .byte   $92,$9E,$A8,$B4         ; 83AB
L83AF:  .byte   $86,$00,$80,$80,$04,$04,$00,$02; 83AF
        .byte   $00,$00,$00,$00         ; 83B7
L83BB:  .byte   $00,$00,$00,$00,$01,$01,$01,$01; 83BB
        .byte   $02,$02,$02,$02,$03,$03,$03,$03; 83C3
        .byte   $04,$04,$04,$04,$05,$05,$05,$05; 83CB
        .byte   $06,$06,$06,$06,$07,$07,$07,$07; 83D3
        .byte   $08,$08,$08,$08,$09,$09,$09,$09; 83DB
        .byte   $0A,$0A,$0A,$0A,$0B,$0B,$0B,$0B; 83E3
        .byte   $0C,$0C,$0C,$0C,$0D,$0D,$0D,$0D; 83EB
        .byte   $0E,$0E,$0E,$0E,$0F,$0F,$0F,$0F; 83F3
        .byte   $10,$10,$10,$10,$11,$11,$11,$11; 83FB
        .byte   $12,$12,$12,$12,$13,$13,$13,$13; 8403
        .byte   $14,$14,$14,$14,$15,$15,$15,$15; 840B
        .byte   $16,$16,$16,$16,$17,$17,$17,$17; 8413
        .byte   $18,$18,$18,$18,$19,$19,$19,$19; 841B
        .byte   $1A,$1A,$1A,$1A,$1B,$1B,$1B,$1B; 8423
        .byte   $1C,$1C,$1C,$1C,$1D,$1D,$1D,$1D; 842B
        .byte   $1E,$1E,$1E,$1E,$1F,$1F,$1F,$1F; 8433
        .byte   $20,$20,$20,$20,$21,$21,$21,$21; 843B
        .byte   $22,$22,$22,$22,$23,$23,$23,$23; 8443
        .byte   $24,$24,$24,$24,$25,$25,$25,$25; 844B
        .byte   $26,$26,$26,$26,$27,$27,$27,$27; 8453
L845B:  .byte   $C0,$30,$0C,$03,$C0,$30,$0C,$03; 845B
        .byte   $C0,$30,$0C,$03,$C0,$30,$0C,$03; 8463
        .byte   $C0,$30,$0C,$03,$C0,$30,$0C,$03; 846B
        .byte   $C0,$30,$0C,$03,$C0,$30,$0C,$03; 8473
        .byte   $C0,$30,$0C,$03,$C0,$30,$0C,$03; 847B
        .byte   $C0,$30,$0C,$03,$C0,$30,$0C,$03; 8483
        .byte   $C0,$30,$0C,$03,$C0,$30,$0C,$03; 848B
        .byte   $C0,$30,$0C,$03,$C0,$30,$0C,$03; 8493
        .byte   $C0,$30,$0C,$03,$C0,$30,$0C,$03; 849B
        .byte   $C0,$30,$0C,$03,$C0,$30,$0C,$03; 84A3
        .byte   $C0,$30,$0C,$03,$C0,$30,$0C,$03; 84AB
        .byte   $C0,$30,$0C,$03,$C0,$30,$0C,$03; 84B3
        .byte   $C0,$30,$0C,$03,$C0,$30,$0C,$03; 84BB
        .byte   $C0,$30,$0C,$03,$C0,$30,$0C,$03; 84C3
        .byte   $C0,$30,$0C,$03,$C0,$30,$0C,$03; 84CB
        .byte   $C0,$30,$0C,$03,$C0,$30,$0C,$03; 84D3
        .byte   $C0,$30,$0C,$03,$C0,$30,$0C,$03; 84DB
        .byte   $C0,$30,$0C,$03,$C0,$30,$0C,$03; 84E3
        .byte   $C0,$30,$0C,$03,$C0,$30,$0C,$03; 84EB
        .byte   $C0,$30,$0C,$03,$C0,$30,$0C,$03; 84F3
        .byte   $3F,$CF,$F3,$FC,$3F,$CF,$F3,$FC; 84FB
        .byte   $3F,$CF,$F3,$FC,$3F,$CF,$F3,$FC; 8503
        .byte   $3F,$CF,$F3,$FC,$3F,$CF,$F3,$FC; 850B
        .byte   $3F,$CF,$F3,$FC,$3F,$CF,$F3,$FC; 8513
        .byte   $3F,$CF,$F3,$FC,$3F,$CF,$F3,$FC; 851B
        .byte   $3F,$CF,$F3,$FC,$3F,$CF,$F3,$FC; 8523
        .byte   $3F,$CF,$F3,$FC,$3F,$CF,$F3,$FC; 852B
        .byte   $3F,$CF,$F3,$FC,$3F,$CF,$F3,$FC; 8533
        .byte   $3F,$CF,$F3,$FC,$3F,$CF,$F3,$FC; 853B
        .byte   $3F,$CF,$F3,$FC,$3F,$CF,$F3,$FC; 8543
        .byte   $3F,$CF,$F3,$FC,$3F,$CF,$F3,$FC; 854B
        .byte   $3F,$CF,$F3,$FC,$3F,$CF,$F3,$FC; 8553
        .byte   $3F,$CF,$F3,$FC,$3F,$CF,$F3,$FC; 855B
        .byte   $3F,$CF,$F3,$FC,$3F,$CF,$F3,$FC; 8563
        .byte   $3F,$CF,$F3,$FC,$3F,$CF,$F3,$FC; 856B
        .byte   $3F,$CF,$F3,$FC,$3F,$CF,$F3,$FC; 8573
        .byte   $3F,$CF,$F3,$FC,$3F,$CF,$F3,$FC; 857B
        .byte   $3F,$CF,$F3,$FC,$3F,$CF,$F3,$FC; 8583
        .byte   $3F,$CF,$F3,$FC,$3F,$CF,$F3,$FC; 858B
        .byte   $3F,$CF,$F3,$FC,$3F,$CF,$F3,$FC; 8593
L859B:  .byte   $80,$A8,$D0,$F8,$20,$48,$70,$98; 859B
        .byte   $C0,$E8,$10,$38,$60,$88,$B0,$D8; 85A3
        .byte   $00,$28,$50,$78,$A0,$C8,$F0,$18; 85AB
        .byte   $40,$68,$90,$B8,$E0,$08,$30,$58; 85B3
        .byte   $80,$A8,$D0,$F8,$20,$48,$70,$98; 85BB
        .byte   $C0,$E8,$10,$38,$60,$88,$B0,$D8; 85C3
        .byte   $00,$28,$50,$78,$A0,$C8,$F0,$18; 85CB
        .byte   $40,$68,$90,$B8,$E0,$08,$30,$58; 85D3
        .byte   $80,$A8,$D0,$F8,$20,$48,$70,$98; 85DB
        .byte   $C0,$E8,$10,$38,$60,$88,$B0,$D8; 85E3
        .byte   $00,$28,$50,$78,$A0,$C8,$F0,$18; 85EB
        .byte   $40,$68,$90,$B8,$E0,$08,$30,$58; 85F3
        .byte   $80,$A8,$D0,$F8,$20,$48,$70,$98; 85FB
        .byte   $C0,$E8,$10,$38,$60,$88,$B0,$D8; 8603
        .byte   $00,$28,$50,$78,$A0,$C8,$F0,$18; 860B
        .byte   $40,$68,$90,$B8,$E0,$08,$30,$58; 8613
        .byte   $80,$A8,$D0,$F8,$20,$48,$70,$98; 861B
        .byte   $C0,$E8,$10,$38,$60,$88,$B0,$D8; 8623
        .byte   $00,$28,$50,$78,$A0,$C8,$F0,$18; 862B
        .byte   $40,$68,$90,$B8,$E0,$08,$30,$58; 8633
L863B:  .byte   $23,$23,$23,$23,$24,$24,$24,$24; 863B
        .byte   $24,$24,$25,$25,$25,$25,$25,$25; 8643
        .byte   $26,$26,$26,$26,$26,$26,$26,$27; 864B
        .byte   $27,$27,$27,$27,$27,$28,$28,$28; 8653
        .byte   $28,$28,$28,$28,$29,$29,$29,$29; 865B
        .byte   $29,$29,$2A,$2A,$2A,$2A,$2A,$2A; 8663
        .byte   $2B,$2B,$2B,$2B,$2B,$2B,$2B,$2C; 866B
        .byte   $2C,$2C,$2C,$2C,$2C,$2D,$2D,$2D; 8673
        .byte   $2D,$2D,$2D,$2D,$2E,$2E,$2E,$2E; 867B
        .byte   $2E,$2E,$2F,$2F,$2F,$2F,$2F,$2F; 8683
        .byte   $30,$30,$30,$30,$30,$30,$30,$31; 868B
        .byte   $31,$31,$31,$31,$31,$32,$32,$32; 8693
        .byte   $32,$32,$32,$32,$33,$33,$33,$33; 869B
        .byte   $33,$33,$34,$34,$34,$34,$34,$34; 86A3
        .byte   $35,$35,$35,$35,$35,$35,$35,$36; 86AB
        .byte   $36,$36,$36,$36,$36,$37,$37,$37; 86B3
        .byte   $37,$37,$37,$37,$38,$38,$38,$38; 86BB
        .byte   $38,$38,$39,$39,$39,$39,$39,$39; 86C3
        .byte   $3A,$3A,$3A,$3A,$3A,$3A,$3A,$3B; 86CB
        .byte   $3B,$3B,$3B,$3B,$3B,$3C,$3C,$3C; 86D3
L86DB:  .byte   $50,$61,$6E,$75,$78,$75,$6E,$62; 86DB
        .byte   $50,$3E,$32,$2B,$28,$2B,$32,$3F; 86E3
        .byte   $50,$60,$70,$70,$70,$70,$70,$60; 86EB
        .byte   $50,$40,$30,$30,$30,$30,$30,$40; 86F3
        .byte   $50,$60,$60,$70,$70,$70,$60,$60; 86FB
        .byte   $50,$40,$40,$30,$30,$30,$40,$40; 8703
        .byte   $2D,$3A,$48,$58,$66,$73,$78,$78; 870B
        .byte   $73,$66,$58,$48,$3A,$2D,$28,$28; 8713
        .byte   $48,$58,$5C,$69,$78,$78,$69,$5C; 871B
        .byte   $58,$48,$44,$37,$28,$28,$37,$44; 8723
        .byte   $50,$5A,$63,$6C,$74,$7E,$70,$60; 872B
        .byte   $50,$40,$30,$22,$2C,$34,$3D,$46; 8733
        .byte   $50,$5E,$6C,$6E,$65,$6E,$6C,$5E; 873B
        .byte   $50,$42,$34,$32,$3B,$32,$34,$42; 8743
        .byte   $93,$8A,$82,$79,$70,$68,$5F,$56; 874B
        .byte   $4A,$41,$38,$30,$27,$1E,$16,$0D; 8753
        .byte   $88,$88,$78,$78,$68,$68,$58,$58; 875B
        .byte   $48,$48,$38,$38,$28,$28,$18,$18; 8763
        .byte   $7B,$7B,$7B,$7B,$76,$6D,$63,$56; 876B
        .byte   $4A,$3D,$33,$2A,$25,$25,$25,$25; 8773
        .byte   $8C,$84,$7C,$74,$6C,$64,$5C,$54; 877B
        .byte   $4C,$44,$3C,$34,$2C,$24,$1C,$14; 8783
        .byte   $50,$58,$67,$71,$74,$71,$6A,$5F; 878B
        .byte   $50,$41,$36,$2F,$2C,$2F,$39,$48; 8793
        .byte   $50,$5E,$61,$70,$68,$70,$61,$5E; 879B
        .byte   $50,$42,$3F,$30,$38,$30,$3F,$42; 87A3
        .byte   $84,$80,$7E,$7A,$70,$64,$5C,$56; 87AB
        .byte   $4A,$44,$3C,$30,$26,$22,$20,$1C; 87B3
        .byte   $7B,$79,$74,$70,$64,$5F,$5E,$5A; 87BB
        .byte   $50,$46,$3E,$35,$2E,$28,$21,$19; 87C3
        .byte   $58,$66,$72,$76,$72,$66,$58,$50; 87CB
        .byte   $48,$3A,$2E,$2A,$2E,$3A,$48,$50; 87D3
L87DB:  .byte   $14,$16,$23,$38,$50,$68,$7D,$8E; 87DB
        .byte   $92,$8E,$7D,$68,$50,$38,$23,$16; 87E3
        .byte   $18,$18,$18,$34,$50,$6C,$88,$88; 87EB
        .byte   $88,$88,$88,$6C,$50,$34,$18,$18; 87F3
        .byte   $14,$14,$34,$34,$50,$6C,$6C,$8E; 87FB
        .byte   $8E,$8E,$6C,$6C,$50,$34,$34,$14; 8803
        .byte   $2A,$1E,$2A,$2A,$1E,$2A,$42,$5E; 880B
        .byte   $76,$82,$76,$76,$82,$76,$5E,$42; 8813
        .byte   $14,$14,$32,$3C,$42,$5E,$64,$6E; 881B
        .byte   $8E,$8E,$6E,$64,$5E,$42,$3C,$32; 8823
        .byte   $18,$30,$46,$5C,$70,$88,$88,$88; 882B
        .byte   $88,$88,$88,$88,$70,$5C,$46,$30; 8833
        .byte   $2E,$18,$20,$38,$52,$68,$80,$88; 883B
        .byte   $76,$88,$80,$68,$52,$38,$20,$18; 8843
        .byte   $1D,$2D,$3B,$4B,$5B,$69,$79,$88; 884B
        .byte   $88,$79,$69,$5B,$4B,$3B,$2D,$1D; 8853
        .byte   $18,$34,$34,$50,$50,$6C,$6C,$88; 885B
        .byte   $88,$6C,$6C,$50,$50,$34,$34,$18; 8863
        .byte   $1A,$30,$46,$5C,$70,$7E,$88,$8E; 886B
        .byte   $8E,$88,$7E,$70,$5C,$46,$30,$1A; 8873
        .byte   $88,$88,$88,$88,$88,$88,$88,$88; 887B
        .byte   $88,$88,$88,$88,$88,$88,$88,$88; 8883
        .byte   $36,$1E,$1C,$2F,$48,$61,$75,$85; 888B
        .byte   $8C,$85,$75,$61,$48,$2F,$1C,$1E; 8893
        .byte   $26,$18,$34,$34,$50,$6C,$6C,$88; 889B
        .byte   $7C,$88,$6C,$6C,$50,$34,$34,$18; 88A3
        .byte   $3C,$50,$64,$78,$84,$84,$74,$64; 88AB
        .byte   $64,$74,$84,$84,$78,$64,$50,$3C; 88B3
        .byte   $16,$29,$3D,$51,$51,$65,$79,$8C; 88BB
        .byte   $89,$96,$88,$7A,$69,$57,$48,$38; 88C3
        .byte   $34,$2A,$37,$50,$69,$76,$6C,$51; 88CB
        .byte   $34,$2A,$37,$50,$69,$76,$6C,$4F; 88D3
L88DB:  .byte   $50,$52,$54,$55,$57,$56,$54,$53; 88DB
        .byte   $50,$4D,$4C,$4A,$49,$4B,$4C,$4E; 88E3
        .byte   $50,$53,$55,$55,$55,$55,$55,$52; 88EB
        .byte   $50,$4E,$4B,$4B,$4B,$4B,$4B,$4D; 88F3
        .byte   $50,$54,$54,$58,$58,$58,$54,$54; 88FB
        .byte   $50,$4C,$4C,$48,$48,$48,$4C,$4C; 8903
        .byte   $49,$4C,$4E,$52,$54,$57,$58,$58; 890B
        .byte   $57,$54,$52,$4E,$4C,$49,$48,$48; 8913
        .byte   $4E,$52,$53,$56,$5A,$5A,$56,$53; 891B
        .byte   $52,$4E,$4D,$4A,$46,$46,$4A,$4D; 8923
        .byte   $50,$52,$53,$55,$56,$58,$55,$52; 892B
        .byte   $50,$4E,$4B,$49,$4A,$4B,$4D,$4E; 8933
        .byte   $50,$53,$55,$56,$54,$56,$55,$52; 893B
        .byte   $50,$4E,$4B,$4A,$4C,$4A,$4B,$4D; 8943
        .byte   $5B,$5A,$58,$57,$55,$54,$52,$51; 894B
        .byte   $4F,$4E,$4C,$4B,$49,$48,$46,$45; 8953
        .byte   $5A,$5A,$58,$58,$55,$55,$52,$52; 895B
        .byte   $4E,$4E,$4B,$4B,$48,$48,$46,$46; 8963
        .byte   $57,$57,$57,$57,$56,$55,$53,$51; 896B
        .byte   $4F,$4D,$4B,$4A,$49,$49,$49,$49; 8973
        .byte   $5D,$5B,$5A,$58,$56,$54,$53,$51; 897B
        .byte   $4F,$4D,$4C,$4A,$48,$46,$45,$43; 8983
        .byte   $50,$52,$55,$57,$58,$58,$57,$54; 898B
        .byte   $50,$4C,$49,$48,$48,$49,$4B,$4E; 8993
        .byte   $50,$52,$53,$55,$54,$56,$54,$53; 899B
        .byte   $50,$4D,$4C,$4A,$4C,$4B,$4D,$4E; 89A3
        .byte   $5D,$5C,$5B,$5A,$58,$55,$53,$52; 89AB
        .byte   $4E,$4D,$4B,$48,$46,$45,$44,$43; 89B3
        .byte   $5C,$5B,$5A,$59,$56,$54,$53,$52; 89BB
        .byte   $50,$4E,$4C,$4B,$4A,$49,$48,$47; 89C3
        .byte   $50,$54,$57,$58,$57,$54,$50,$50; 89CB
        .byte   $50,$4C,$49,$48,$49,$4C,$50,$50; 89D3
L89DB:  .byte   $61,$62,$64,$66,$69,$6D,$70,$72; 89DB
        .byte   $74,$72,$70,$6D,$69,$66,$64,$62; 89E3
        .byte   $5E,$5E,$5E,$63,$68,$6C,$70,$70; 89EB
        .byte   $70,$70,$70,$6C,$68,$63,$5E,$5E; 89F3
        .byte   $4B,$4B,$54,$54,$5B,$62,$62,$6B; 89FB
        .byte   $6B,$6B,$62,$62,$5B,$54,$54,$4B; 8A03
        .byte   $59,$57,$59,$59,$57,$59,$5D,$63; 8A0B
        .byte   $68,$6A,$68,$68,$6A,$68,$63,$5D; 8A13
        .byte   $4A,$4A,$51,$53,$54,$5B,$5C,$5F; 8A1B
        .byte   $68,$68,$5F,$5C,$5B,$54,$53,$51; 8A23
        .byte   $5D,$60,$63,$67,$6A,$6E,$6E,$6E; 8A2B
        .byte   $6E,$6E,$6E,$6E,$6A,$67,$63,$60; 8A33
        .byte   $56,$52,$54,$57,$5C,$61,$65,$66; 8A3B
        .byte   $62,$66,$65,$61,$5C,$57,$54,$52; 8A43
        .byte   $2A,$2D,$2F,$32,$34,$37,$38,$3A; 8A4B
        .byte   $3A,$38,$37,$34,$32,$2F,$2D,$2A; 8A53
        .byte   $1D,$22,$22,$28,$28,$2D,$2D,$32; 8A5B
        .byte   $32,$2D,$2D,$28,$28,$22,$22,$1D; 8A63
        .byte   $2C,$30,$34,$37,$3A,$3D,$3E,$3F; 8A6B
        .byte   $3F,$3E,$3D,$3A,$37,$34,$30,$2C; 8A73
        .byte   $3D,$3D,$3D,$3D,$3D,$3D,$3D,$3D; 8A7B
        .byte   $3D,$3D,$3D,$3D,$3D,$3D,$3D,$3D; 8A83
        .byte   $6B,$67,$66,$69,$6E,$72,$77,$7B; 8A8B
        .byte   $7D,$7B,$77,$72,$6E,$69,$66,$67; 8A93
        .byte   $57,$55,$58,$58,$5C,$61,$61,$67; 8A9B
        .byte   $65,$67,$61,$61,$5C,$58,$58,$55; 8AA3
        .byte   $1E,$23,$27,$2B,$2F,$2F,$2C,$28; 8AAB
        .byte   $28,$2C,$2F,$2F,$2B,$27,$23,$1E; 8AB3
        .byte   $3A,$40,$45,$4A,$4B,$4F,$53,$55; 8ABB
        .byte   $54,$57,$55,$51,$4E,$4B,$48,$45; 8AC3
        .byte   $50,$49,$4B,$50,$55,$57,$50,$50; 8ACB
        .byte   $50,$49,$4B,$50,$55,$57,$50,$50; 8AD3
L8ADB:  .byte   $1C,$1B,$19,$18,$17,$17,$16,$14; 8ADB
        .byte   $14,$12,$11,$10,$1F,$1E,$1D,$1C; 8AE3
        .byte   $0C,$0C,$08,$08,$08,$08,$04,$04; 8AEB
        .byte   $04,$04,$00,$00,$00,$00,$0C,$0C; 8AF3
        .byte   $0C,$08,$0C,$08,$08,$04,$08,$04; 8AFB
        .byte   $04,$00,$04,$00,$00,$0C,$00,$0C; 8B03
        .byte   $0D,$0B,$0C,$0D,$0B,$09,$08,$07; 8B0B
        .byte   $05,$03,$04,$05,$03,$01,$00,$0F; 8B13
        .byte   $0C,$09,$0B,$0B,$08,$05,$05,$07; 8B1B
        .byte   $04,$01,$03,$03,$00,$0D,$0D,$0F; 8B23
        .byte   $0A,$0A,$0A,$0A,$0A,$04,$04,$04; 8B2B
        .byte   $04,$04,$04,$0E,$0E,$0E,$0E,$0E; 8B33
        .byte   $0E,$0B,$08,$07,$0A,$08,$05,$02; 8B3B
        .byte   $06,$03,$00,$0E,$01,$00,$0D,$0A; 8B43
        .byte   $16,$16,$16,$16,$16,$16,$16,$14; 8B4B
        .byte   $12,$12,$12,$12,$12,$12,$12,$10; 8B53
        .byte   $08,$04,$08,$04,$08,$04,$08,$04; 8B5B
        .byte   $00,$04,$00,$04,$00,$04,$00,$00; 8B63
        .byte   $18,$18,$18,$17,$16,$15,$15,$14; 8B6B
        .byte   $13,$13,$12,$11,$10,$10,$10,$10; 8B73
        .byte   $34,$34,$34,$34,$34,$34,$34,$34; 8B7B
        .byte   $34,$34,$34,$34,$34,$34,$34,$30; 8B83
        .byte   $1E,$1C,$1A,$19,$18,$17,$16,$15; 8B8B
        .byte   $13,$12,$11,$10,$1F,$1E,$1C,$1A; 8B93
        .byte   $0D,$09,$0C,$07,$09,$04,$07,$03; 8B9B
        .byte   $05,$01,$04,$0E,$01,$0C,$0F,$0B; 8BA3
        .byte   $27,$27,$27,$25,$24,$22,$21,$24; 8BAB
        .byte   $27,$26,$24,$22,$21,$21,$21,$20; 8BB3
        .byte   $27,$27,$27,$24,$27,$27,$27,$24; 8BBB
        .byte   $25,$22,$22,$22,$22,$22,$22,$20; 8BC3
        .byte   $0D,$0A,$09,$07,$05,$03,$01,$01; 8BCB
        .byte   $03,$05,$07,$09,$0A,$0D,$0F,$0F; 8BD3
L8BDB:  .byte   $67,$63,$58,$5D,$55,$65,$59,$2B; 8BDB
        .byte   $20,$32,$32,$70,$5B,$1C,$44,$4C; 8BE3
L8BEB:  .byte   $94,$34,$18,$AC,$00,$C5,$C5; 8BEB
L8BF2:  .byte   $1C,$CD,$94,$94,$1C,$34,$34; 8BF2
L8BF9:  .byte   $C7,$AC,$34,$34,$C7,$94,$94; 8BF9
L8C00:  .byte   $64,$94,$AC,$64,$64,$64,$64; 8C00
L8C07:  .byte   $34,$64,$C5,$C5,$34,$18,$18; 8C07
L8C0E:  .byte   $AA,$55,$AA,$55,$55,$FF,$FF; 8C0E
L8C15:  .byte   $FF,$FF,$55,$55,$55,$AA,$AA; 8C15
L8C1C:  .byte   $FF,$FF,$FF,$00,$00,$00,$00,$01; 8C1C
        .byte   $FB,$FD,$FD,$FD,$FE,$FE,$FF,$00; 8C24
        .byte   $F9,$FB,$FB,$FD,$FD,$FE,$FF,$00; 8C2C
        .byte   $F9,$FB,$FB,$FD,$FD,$FE,$FF,$00; 8C34
        .byte   $F9,$FB,$FB,$FD,$FD,$FE,$FF,$FF; 8C3C
        .byte   $F9,$F9,$FB,$FB,$FD,$FE,$FF,$00; 8C44
        .byte   $FE,$FE,$FE,$FE,$FF,$FF,$00,$00; 8C4C
        .byte   $00,$00,$00,$00,$00,$00,$00,$00; 8C54
        .byte   $03,$03,$03,$02,$02,$02,$02,$02; 8C5C
        .byte   $06,$06,$06,$04,$03,$03,$02,$01; 8C64
        .byte   $08,$06,$06,$06,$04,$03,$02,$01; 8C6C
        .byte   $08,$08,$06,$06,$04,$03,$02,$01; 8C74
        .byte   $08,$08,$08,$06,$04,$03,$02,$00; 8C7C
        .byte   $08,$06,$06,$04,$04,$03,$02,$01; 8C84
        .byte   $03,$03,$03,$01,$02,$02,$01,$01; 8C8C
        .byte   $01,$FF,$FF,$01,$01,$01,$01,$01; 8C94
L8C9C:  .byte   $F1,$F2,$F5,$F6,$F7,$F9,$FB,$FD; 8C9C
        .byte   $F2,$F3,$F5,$F7,$F9,$FA,$FC,$FD; 8CA4
        .byte   $F8,$F9,$FA,$FB,$FB,$FC,$FD,$FE; 8CAC
        .byte   $FE,$FE,$FE,$FE,$FE,$FE,$FE,$FE; 8CB4
        .byte   $02,$02,$01,$01,$01,$00,$00,$FF; 8CBC
        .byte   $07,$06,$04,$03,$02,$01,$00,$FF; 8CC4
        .byte   $0B,$0A,$08,$06,$04,$03,$01,$FF; 8CCC
        .byte   $0D,$0C,$0A,$08,$06,$04,$02,$00; 8CD4
        .byte   $0C,$0B,$08,$07,$06,$04,$02,$00; 8CDC
        .byte   $0B,$0A,$08,$06,$04,$03,$01,$00; 8CE4
        .byte   $05,$04,$03,$02,$02,$01,$00,$FF; 8CEC
        .byte   $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF; 8CF4
        .byte   $FB,$FC,$FD,$FD,$FD,$FE,$FE,$FF; 8CFC
        .byte   $F6,$F7,$F9,$FA,$FB,$FC,$FD,$FE; 8D04
        .byte   $F2,$F4,$F5,$F7,$F9,$FA,$FC,$FE; 8D0C
        .byte   $F0,$F1,$F3,$F5,$F7,$F9,$FB,$FD; 8D14
L8D1C:  .byte   $0A,$0C,$0F,$11,$14,$16,$14,$18; 8D1C
        .byte   $1B,$1D,$1B,$18,$1A,$1C,$1E,$1B; 8D24
        .byte   $14,$15,$16,$17,$18,$19,$1A,$1B; 8D2C
        .byte   $1C,$1D,$1B,$1B,$1B,$1B,$1B,$1B; 8D34
        .byte   $1B,$1B,$1B,$1B,$1B,$1B,$1B,$1D; 8D3C
        .byte   $1E,$1F,$20,$21,$22,$23,$24,$25; 8D44
        .byte   $1F,$20,$21,$22,$23,$24,$25,$26; 8D4C
        .byte   $27,$28,$29,$2A,$2B,$2C,$2D,$2E; 8D54
        .byte   $23,$24,$25,$26,$27,$28,$29,$2A; 8D5C
        .byte   $2B,$2C,$2D,$2E,$2F,$30,$31,$32; 8D64
        .byte   $2B,$2C,$2D,$2E,$2F,$30,$31,$32; 8D6C
        .byte   $33,$34,$35,$36,$37,$38,$39,$3A; 8D74
        .byte   $3B,$3C,$3D             ; 8D7C
L8D7F:  .byte   $2C,$31,$36,$3B,$40,$45,$4A,$4F; 8D7F
        .byte   $51,$5E,$54,$54,$58,$5C,$60,$60; 8D87
        .byte   $51,$54,$57,$5A,$5D,$60,$63,$66; 8D8F
        .byte   $69,$63,$66,$69,$6C,$6F,$72,$75; 8D97
        .byte   $6C,$6F,$72,$75,$78,$7B,$7E,$6E; 8D9F
        .byte   $6F,$70,$71,$72,$73,$74,$75,$76; 8DA7
        .byte   $78,$79,$7A,$7B,$7C,$7D,$7E,$7F; 8DAF
        .byte   $80,$81,$82,$83,$84,$85,$86,$87; 8DB7
        .byte   $A0,$BF                 ; 8DBF
L8DC1:  .byte   $49,$2F,$1B,$09,$F9,$ED,$E5,$E1; 8DC1
        .byte   $78,$5C,$44,$30,$20,$14,$0C,$08; 8DC9
        .byte   $E3,$CC,$B8,$A8,$9C,$92,$8C,$8A; 8DD1
        .byte   $AA,$9A,$8E,$84,$7C,$76,$72,$70; 8DD9
        .byte   $82,$7B,$76,$71,$6C,$69,$66,$65; 8DE1
        .byte   $F6,$E6,$DA,$D0,$C8,$C2,$BE,$BC; 8DE9
        .byte   $56,$3F,$2B,$1B,$0F,$05,$FF,$FD; 8DF1
        .byte   $06,$EA,$D2,$BE,$AE,$A2,$9A,$96; 8DF9
        .byte   $FD,$F0,$E5,$DA,$D0,$C7,$BE,$B5; 8E01
        .byte   $AD,$A5,$9E,$97,$92,$8E,$8A,$87; 8E09
        .byte   $4C,$4C,$43,$3A,$32,$2C,$28,$24; 8E11
        .byte   $0A,$0E,$12,$76,$69,$5E,$57,$E0; 8E19
L8E21:  .byte   $8F,$8F,$8F,$8F,$8E,$8E,$8E,$8E; 8E21
        .byte   $91,$91,$91,$91,$91,$91,$91,$91; 8E29
        .byte   $8F,$8F,$8F,$8F,$8F,$8F,$8F,$8F; 8E31
        .byte   $90,$90,$90,$90,$90,$90,$90,$90; 8E39
        .byte   $8F,$8F,$8F,$8F,$8F,$8F,$8F,$8F; 8E41
        .byte   $90,$90,$90,$90,$90,$90,$90,$90; 8E49
        .byte   $90,$90,$90,$90,$90,$90,$8F,$8F; 8E51
        .byte   $92,$91,$91,$91,$91,$91,$91,$91; 8E59
        .byte   $92,$92,$92,$92,$92,$92,$92,$92; 8E61
        .byte   $92,$92,$92,$92,$92,$92,$92,$92; 8E69
        .byte   $92,$92,$92,$92,$92,$92,$92,$92; 8E71
        .byte   $93,$93,$93,$92,$92,$92,$92,$8E; 8E79
L8E81:  .byte   $1B,$19,$13,$11,$0F,$0B,$07,$03; 8E81
        .byte   $9D,$9B,$97,$13,$0F,$0B,$07,$03; 8E89
        .byte   $99,$96,$93,$8F,$0B,$09,$05,$01; 8E91
        .byte   $91,$8F,$8B,$89,$07,$05,$03,$01; 8E99
        .byte   $87,$86,$84,$84,$04,$02,$02,$00; 8EA1
        .byte   $91,$8F,$8B,$89,$07,$05,$03,$01; 8EA9
        .byte   $99,$96,$93,$8F,$0B,$09,$05,$01; 8EB1
        .byte   $9D,$9B,$97,$13,$0F,$0B,$07,$03; 8EB9
        .byte   $0C,$0C,$0A,$0A,$09,$08,$08,$08; 8EC1
        .byte   $07,$07,$06,$06,$04,$03,$03,$02; 8EC9
        .byte   $8A,$8A,$88,$08,$07,$05,$03,$01; 8ED1
        .byte   $04,$04,$04,$90,$8C,$0A,$06,$00; 8ED9
        .byte   $30,$10,$20,$30,$28,$38,$38,$10; 8EE1
        .byte   $10,$38,$38,$28,$28,$28,$38,$38; 8EE9
        .byte   $30,$10,$10,$18,$38,$38,$28,$28; 8EF1
        .byte   $28,$28,$28,$38,$38,$38,$30,$10; 8EF9
        .byte   $10,$18,$38,$38,$38,$28,$28,$28; 8F01
        .byte   $28,$28,$28,$38,$38,$38,$38,$30; 8F09
        .byte   $10,$10,$10,$18,$38,$38,$38,$28; 8F11
        .byte   $28,$28,$44,$6C,$6C,$28,$38,$38; 8F19
        .byte   $38,$38,$30,$10,$10,$10,$18,$38; 8F21
        .byte   $38,$38,$28,$6C,$6C,$44,$44,$44; 8F29
        .byte   $6C,$6C,$28,$38,$38,$38,$38,$38; 8F31
        .byte   $30,$10,$10,$10,$10,$18,$38,$38; 8F39
        .byte   $38,$38,$38,$28,$6C,$6C,$44,$44; 8F41
        .byte   $44,$44,$6C,$6C,$28,$38,$38,$38; 8F49
        .byte   $38,$38,$38,$30,$10,$10,$10,$10; 8F51
        .byte   $18,$38,$38,$38,$38,$38,$38,$28; 8F59
        .byte   $6C,$6C,$44,$44,$0C,$24,$18,$24; 8F61
        .byte   $66,$3C,$66,$81,$66,$3C,$66,$81; 8F69
        .byte   $44,$28,$38,$28,$44,$C6,$6C,$38; 8F71
        .byte   $6C,$C6,$82,$C6,$6C,$38,$6C,$C6; 8F79
        .byte   $82,$81,$C3,$66,$3C,$3C,$76,$C3; 8F81
        .byte   $81,$10,$08,$10,$30,$10,$08,$0C; 8F89
        .byte   $08,$20,$30,$70,$30,$10,$08,$0C; 8F91
        .byte   $0E,$0C,$04,$20,$20,$F0,$70,$30; 8F99
        .byte   $10,$08,$0C,$0E,$0F,$04,$04,$20; 8FA1
        .byte   $20,$20,$60,$70,$30,$30,$10,$10; 8FA9
        .byte   $18,$18,$1C,$0C,$08,$08,$08,$20; 8FB1
        .byte   $20,$20,$20,$70,$70,$30,$30,$10; 8FB9
        .byte   $10,$08,$08,$0C,$0C,$0E,$0E,$04; 8FC1
        .byte   $04,$04,$04,$20,$20,$20,$20,$20; 8FC9
        .byte   $60,$70,$30,$30,$30,$10,$10,$08; 8FD1
        .byte   $08,$0C,$0C,$0C,$0E,$06,$04,$04; 8FD9
        .byte   $04,$04,$20,$20,$20,$20,$20,$E0; 8FE1
        .byte   $F0,$70,$70,$30,$30,$10,$10,$08; 8FE9
        .byte   $08,$0C,$0C,$0E,$0E,$0F,$07,$04; 8FF1
        .byte   $04,$04,$04,$04,$08,$10,$08,$0C; 8FF9
        .byte   $08,$10,$30,$10,$04,$0C,$0E,$0C; 9001
        .byte   $08,$10,$30,$70,$30,$20,$04,$04; 9009
        .byte   $0F,$0E,$0C,$08,$10,$30,$70,$F0; 9011
        .byte   $20,$20,$04,$04,$04,$06,$0E,$0C; 9019
        .byte   $0C,$08,$08,$18,$18,$38,$30,$10; 9021
        .byte   $10,$10,$04,$04,$04,$04,$0E,$0E; 9029
        .byte   $0C,$0C,$08,$08,$10,$10,$30,$30; 9031
        .byte   $70,$70,$20,$20,$20,$20,$04,$04; 9039
        .byte   $04,$04,$04,$06,$0E,$0C,$0C,$0C; 9041
        .byte   $08,$08,$10,$10,$30,$30,$30,$70; 9049
        .byte   $60,$20,$20,$20,$20,$04,$04,$04; 9051
        .byte   $04,$04,$07,$0F,$0E,$0E,$0C,$0C; 9059
        .byte   $08,$08,$10,$10,$30,$30,$70,$70; 9061
        .byte   $F0,$E0,$20,$20,$20,$20,$20,$10; 9069
        .byte   $08,$20,$30,$0C,$04,$60,$20,$70; 9071
        .byte   $0E,$04,$06,$C0,$60,$60,$F0,$0F; 9079
        .byte   $06,$06,$03,$40,$20,$20,$70,$70; 9081
        .byte   $1C,$1C,$08,$08,$04,$40,$40,$20; 9089
        .byte   $30,$70,$70,$0E,$0E,$0C,$04,$02; 9091
        .byte   $02,$80,$80,$40,$40,$60,$60,$F0; 9099
        .byte   $F0,$1E,$1E,$0C,$0C,$04,$04,$02; 90A1
        .byte   $02,$80,$80,$40,$40,$60,$60,$70; 90A9
        .byte   $F0,$F0,$0F,$0F,$0E,$06,$06,$02; 90B1
        .byte   $02,$01,$01,$08,$10,$04,$0C,$30; 90B9
        .byte   $20,$06,$04,$0E,$70,$20,$60,$03; 90C1
        .byte   $06,$06,$0F,$F0,$60,$60,$C0,$02; 90C9
        .byte   $04,$04,$0E,$0E,$38,$38,$10,$10; 90D1
        .byte   $20,$02,$02,$04,$0C,$0E,$0E,$70; 90D9
        .byte   $70,$30,$20,$40,$40,$01,$01,$02; 90E1
        .byte   $02,$06,$06,$0F,$0F,$78,$78,$30; 90E9
        .byte   $30,$20,$20,$40,$40,$01,$01,$02; 90F1
        .byte   $02,$06,$06,$0E,$0F,$0F,$F0,$F0; 90F9
        .byte   $70,$60,$60,$40,$40,$80,$80,$10; 9101
        .byte   $10,$08,$08,$10,$30,$10,$10,$08; 9109
        .byte   $08,$0C,$08,$10,$50,$30,$30,$10; 9111
        .byte   $10,$08,$08,$0C,$0C,$0A,$08,$10; 9119
        .byte   $10,$50,$70,$30,$30,$10,$10,$08; 9121
        .byte   $08,$0C,$0C,$0E,$0A,$08,$08,$10; 9129
        .byte   $10,$D0,$70,$70,$70,$30,$30,$10; 9131
        .byte   $10,$08,$08,$0C,$0C,$0E,$0E,$0E; 9139
        .byte   $0B,$08,$08,$10,$10,$50,$50,$70; 9141
        .byte   $30,$30,$30,$10,$10,$10,$00,$10; 9149
        .byte   $10,$10,$10,$18,$18,$18,$1C,$14; 9151
        .byte   $14,$10,$10,$10,$10,$50,$50,$70; 9159
        .byte   $30,$30,$30,$30,$30,$10,$10,$10; 9161
        .byte   $10,$00,$10,$10,$10,$18,$18,$18; 9169
        .byte   $18,$18,$1C,$14,$14,$10,$10,$10; 9171
        .byte   $10,$50,$50,$70,$30,$30,$30,$30; 9179
        .byte   $30,$10,$10,$10,$10,$10,$08,$08; 9181
        .byte   $08,$08,$08,$0C,$0C,$0C,$0C,$0C; 9189
        .byte   $0E,$0A,$0A,$08,$08,$08,$08,$10; 9191
        .byte   $10,$08,$0C,$08,$08,$10,$10,$30; 9199
        .byte   $10,$08,$0A,$0C,$0C,$08,$08,$10; 91A1
        .byte   $10,$30,$30,$50,$10,$08,$08,$0A; 91A9
        .byte   $0E,$0C,$0C,$08,$08,$10,$10,$30; 91B1
        .byte   $30,$70,$50,$10,$10,$08,$08,$0B; 91B9
        .byte   $0E,$0E,$0E,$0C,$0C,$08,$08,$10; 91C1
        .byte   $10,$30,$30,$70,$70,$70,$D0,$10; 91C9
        .byte   $10,$08,$08,$0A,$0A,$0E,$0C,$0C; 91D1
        .byte   $0C,$08,$08,$08,$00,$08,$08,$08; 91D9
        .byte   $08,$18,$18,$18,$38,$28,$28,$08; 91E1
        .byte   $08,$08,$08,$0A,$0A,$0E,$0C,$0C; 91E9
        .byte   $0C,$0C,$0C,$08,$08,$08,$08,$00; 91F1
        .byte   $08,$08,$08,$18,$18,$18,$18,$18; 91F9
        .byte   $38,$28,$28,$08,$08,$08,$08,$0A; 9201
        .byte   $0A,$0E,$0C,$0C,$0C,$0C,$0C,$08; 9209
        .byte   $08,$08,$08,$08,$10,$10,$10,$10; 9211
        .byte   $10,$30,$30,$30,$30,$30,$70,$50; 9219
        .byte   $50,$10,$10,$10,$10,$10,$10,$08; 9221
        .byte   $14,$14,$08,$08,$14,$32,$26,$14; 9229
        .byte   $08,$08,$1C,$36,$61,$43,$36,$1C; 9231
        .byte   $08,$18,$3C,$66,$C7,$81,$E3,$66; 9239
        .byte   $3C,$18,$08,$1C,$14,$26,$22,$32; 9241
        .byte   $14,$1C,$08,$18,$18,$2C,$24,$46; 9249
        .byte   $42,$62,$24,$34,$18,$18,$10,$54; 9251
        .byte   $28,$44,$28,$54,$10,$10,$10,$92; 9259
        .byte   $44,$28,$C6,$28,$44,$92,$10,$10; 9261
        .byte   $10,$10,$00,$54,$28,$00,$6C,$00; 9269
        .byte   $28,$54,$00,$10,$10,$10,$10,$44; 9271
        .byte   $28,$82,$54,$28,$00,$C6,$00,$28; 9279
        .byte   $54,$82,$28,$44,$10,$10,$08,$04; 9281
        .byte   $08,$04,$00,$0C,$02,$08,$18,$0C; 9289
        .byte   $14,$02,$04,$1E,$04,$08,$24,$14; 9291
        .byte   $0A,$1C,$28,$28,$08,$12,$14,$14; 9299
        .byte   $08,$3E,$28,$04,$40,$42,$24,$18; 92A1
        .byte   $1C,$2A,$49,$10,$10,$20,$26,$18; 92A9
        .byte   $3C,$4A,$12,$08,$08,$04,$64,$18; 92B1
        .byte   $1E,$29,$44,$44,$08,$02,$42,$24; 92B9
        .byte   $1B,$1C,$28,$24,$12,$02,$40,$42; 92C1
        .byte   $24,$18,$1D,$6A,$88,$08,$04,$01; 92C9
        .byte   $12,$24,$24,$18,$5C,$AA,$13,$10; 92D1
        .byte   $08,$22,$22,$24,$14,$18,$1E,$29; 92D9
        .byte   $48,$48,$08,$04,$40,$41,$33,$14; 92E1
        .byte   $18,$7D,$4A,$50,$10,$14,$08,$40; 92E9
        .byte   $41,$21,$11,$16,$18,$1C,$2A,$4A; 92F1
        .byte   $11,$11,$08,$08,$04,$22,$42,$62; 92F9
        .byte   $14,$18,$3E,$4A,$89,$12,$20,$20; 9301
        .byte   $10,$DB,$53,$DB,$8B,$DB,$9B,$DB; 9309
        .byte   $5B,$DB,$53,$5B,$4B,$5B ; 9311
L9317:  .byte   $82,$E1,$66,$A2,$E7,$C4,$00,$C1; 9317
        .byte   $01,$92,$A5,$63,$86,$80,$E0,$47; 931F
        .byte   $A3,$64,$04,$26,$83,$40,$61,$C5; 9327
        .byte   $64,$67,$E2,$07,$01,$43,$A6,$46; 932F
        .byte   $E6,$46,$63,$84,$A0,$43,$C5,$24; 9337
        .byte   $04,$82,$E3,$41,$61,$65,$43,$E7; 933F
        .byte   $43,$81,$A4,$40,$62,$61,$02,$E0; 9347
        .byte   $02,$E1,$A5,$60,$66,$41,$C4,$47; 934F
; ============================================================================
; Free ROM space $9357-$9FE6 (blank in the prototype)
; ============================================================================
        .if FIXES
TANKLVL = 2                     ; $34 is the 0-based level: tankers from level 3
FUSELVL = 10                    ; fuseballs from level 11
PULSLVL = 16                    ; pulsars from level 17
SPIKLVL = 3                     ; spikers from level 4
SPK     = $1C80                 ; spike tip depth per lane, 0 = none (16 bytes,
                                ; cleared by the level init at $68CA)
ZAPUSED = $1CFC                 ; RAM: Superzapper used this level
SPKLANE = $1CFD                 ; RAM: temp
SPKTIP  = $1CFE                 ; RAM: temp
SPKCOL  = $AA                   ; spike colour (playfield colour 2)
P2SCORE = $0291                 ; RAM: waiting player's score (3 bytes BCD)
P2LEVEL = $0294                 ; RAM: waiting player's level
LIVES   = $0283                 ; $0283 = player 1, $0284 = player 2

; ---------------------------------------------------------------------------
; SPAWN - enemy type selection for an empty slot (X = slot,
; $1CCA,x = (lane+1)*16). The prototype jumped straight to the pulsar
; spawn; the flipper, tanker and fuseball spawn code was still present.
; Slots 0-4 have a player/missile object; slots 5-6 can only hold pulsars,
; which are drawn into the playfield.
; ---------------------------------------------------------------------------
SPAWN:  cpx     #$05
        bcs     @pmless
        lda     $1CE7                   ; tanker waiting for its partner slot?
        bpl     @tank
        .ifdef  DBGTYPE
        .if DBGTYPE=1
        jmp     @flip
        .elseif DBGTYPE=2
        jmp     @tank
        .elseif DBGTYPE=3
        jmp     @fuse
        .elseif DBGTYPE=5
        jmp     @spik
        .else
        jmp     @puls
        .endif
        .endif
        lda     SKRES_RANDOM
        and     #$07
        sta     $F4
        ldy     $34
        cpy     #PULSLVL
        bcc     @nop
        lda     $F4
        beq     @puls
@nop:   cpy     #FUSELVL
        bcc     @nof
        lda     $F4
        cmp     #$01
        beq     @fuse
@nof:   cpy     #SPIKLVL
        bcc     @nos
        lda     $F4
        cmp     #$04
        beq     @spik
@nos:   cpy     #TANKLVL
        bcc     @flip
        lda     $F4
        cmp     #$02
        beq     @tank
        cmp     #$03
        beq     @tank
@flip:  lda     #$01                    ; flipper (state 1)
        sta     $1CBC,x
        sta     $1CE2,x
        sta     $1CF3
        inc     $1CE9
        dec     $1CCA,x
        jmp     $7587
@tank:  dec     $1CCA,x                 ; tanker (state 4 + partner slot)
        lda     $1CCA,x
        jmp     $7525
@spik:  jmp     SPKNEW
@fuse:  jmp     $7510                   ; fuseball (state 6)
@pmless:
        ldy     $34
        cpy     #PULSLVL
        bcs     @puls
        rts
@puls:  lda     #$07                    ; pulsar (state 7). Same as the
        sta     $1CBC,x                 ; prototype's spawn at $756E minus its
        lda     #$00                    ; write to $1CE2,x, which is past the end
        sta     $1CF3                   ; of that 5-entry table for slots 5-6
        sta     $1CC3,x                 ; (it clobbered $1CE7/$1CE8)
        inc     $1CEC
        dec     $1CCA,x
        ldy     $1CCA,x
        jsr     L7BA9                   ; draw
        jmp     $7587

; ---------------------------------------------------------------------------
; PULSAR - state 7 handler (replaces the prototype's test routine, which
; just crept up the tube and could not be shot). Entry: X = slot,
; Y = $1CCA,x (lane*16+depth), $E1 = lane.
; ---------------------------------------------------------------------------
PULSAR: lda     $3F00,y                 ; shot in our cell?
        bmi     @n
        bne     PHJ
@n:     tya
        and     #$0F
        beq     PRIM                    ; depth 0 = on the rim
        clc
        lda     $1CD1,x
        adc     #$51
        sta     $1CD1,x
        bcc     @r
        jsr     L7BA9                   ; erase
        ldx     $E2
        dec     $1CCA,x
        ldy     $1CCA,x
        jsr     L7BA9                   ; redraw one step closer
        ldx     $E2
        ldy     $1CCA,x
        lda     $3F00,y
        bmi     @c
        bne     PHJ
@c:     tya
        and     #$0F
        bne     @r
        lda     #$18                    ; reached the rim
        sta     $1CC3,x                 ; pulse timer ($1CC3 has 7 entries)
@r:     rts
PHJ:    jmp     PHIT

PRIM:   iny                             ; a shot just below the rim kills it
        lda     $3F00,y
        bmi     @a
        bne     PHIT
@a:     dey
        dec     $1CC3,x                 ; pulse timer
        bpl     @r
        lda     #$18
        sta     $1CC3,x
        lda     $E1
        cmp     $37
        bne     @mv
        lda     #$02                    ; claw in our lane: electrocuted
        sta     $1CFA
@r:     rts
@mv:    jsr     L78B1                   ; 2 = towards higher lane, 3 = lower
        cmp     #$02
        bne     @dn
        lda     $E1
        cmp     #$0F
        bne     @up
        bit     $3C                     ; open tube: no wrap
        bpl     @r
@up:    tya
        clc
        adc     #$10
        jmp     @go
@dn:    lda     $E1                     ; open tubes use lanes 1-15 only
        cmp     #$01                    ; (lane 0 has no rim points)
        bne     @dn2
        bit     $3C
        bpl     @r
@dn2:   tya
        sec
        sbc     #$10
@go:    pha
        jsr     L7BA9                   ; erase
        ldx     $E2
        pla
        sta     $1CCA,x
        tay
        jmp     L7BA9                   ; draw in the new lane

PHIT:   sty     $F6
        ldx     $E2
        ldy     $1CCA,x
        jsr     L7BA9                   ; erase pulsar
        ldy     $F6
        ldx     $3F00,y
        jsr     L747A                   ; remove the shot
        ldy     #$05
        jsr     L8219                   ; explosion sound
        ldx     $E2
        lda     #$00
        sta     $1CBC,x                 ; slot free
        dec     $1CEC
        ldy     #$04
        jmp     L648E                   ; +200

; ---------------------------------------------------------------------------
; DEATH - the prototype only played a sound when the claw was caught.
; Now: sound + flash, lose a life, alternate players in 2-player games,
; restart the level or end the game.
; ---------------------------------------------------------------------------
DEATH:  jsr     L7359                   ; original: silence + death sound
        lda     #$50
        sta     $E8                     ; counted down by the VBI
@w:     lda     $E8
        and     #$04
        beq     @k
        lda     #$34
@k:     sta     COLOR4
        lda     $E8
        bne     @w
        ldx     #$00
        bit     $1CF5
        bpl     @p1
        inx
@p1:    dec     LIVES,x
        jsr     L6516                   ; redraw ships
        bit     $1CF4                   ; 2-player game?
        bvc     @one
        txa
        eor     #$01
        tay
        lda     LIVES,y
        bne     SWAPPL                  ; other player still in: switch
@one:   lda     LIVES,x
        bne     @again
        lda     #$80                    ; game over -> title screen
        sta     $1CF6
        jmp     L63C2
@again: clc                             ; put the live enemies back in the pool
        lda     $1CE8
        adc     $1CE9
        adc     $1CEA
        adc     $1CEB
        adc     $1CEC
        adc     $1CEE
        adc     $1CEF
        sta     $1CE8
RESTRT: jsr     L6414                   ; clear player/missile memory too
        lda     #$01
        sta     $1CFA
        jmp     L6368                   ; rebuild the level

SWAPPL: ldx     #$02                    ; exchange score and level
@s:     lda     $028B,x
        ldy     P2SCORE,x
        sta     P2SCORE,x
        tya
        sta     $028B,x
        dex
        bpl     @s
        lda     $0282
        ldy     P2LEVEL
        sta     P2LEVEL
        sty     $0282
        lda     $1CF5
        eor     #$80
        sta     $1CF5
        asl     a                       ; select this player's controller
        lda     #$02                    ; (keypad + lower button)
        rol     a
        sta     CONSOL
        lda     $0282                   ; fresh enemy pool for this level
        jsr     L6EAC
        tay
        lda     L8D1C,y
        sta     $1CE8
        jsr     L64AC                   ; show score
        jmp     RESTRT

; ---------------------------------------------------------------------------
; FUSEDEC - a fuseball on the rim is counted in $1CEF, elsewhere in $1CEE.
; The prototype always decremented $1CEE when one was shot, so the counter
; wrapped and the level could never end.
; ---------------------------------------------------------------------------
FUSEDEC:
        tya
        and     #$0F
        bne     @b
        dec     $1CEF
        rts
@b:     dec     $1CEE
        rts

; ---------------------------------------------------------------------------
NEWGAME:
        lda     #$00
        sta     ZAPUSED
        sta     P2SCORE
        sta     P2SCORE+1
        sta     P2SCORE+2
        lda     $0282
        sta     P2LEVEL
        jmp     L63FC

; ===========================================================================
; SPIKERS AND SPIKES
; A spiker climbs a lane to a random depth, leaving a spike behind it, then
; drops back down and leaves. Spikes are lines from the tip to the far end of
; the lane. Shots that reach a spike shorten it by one step. A spike in the
; claw's lane when the level ends kills the claw, as in the arcade game.
; Spikers are counted with the tankers ($1CEB) so the level-end test waits
; for them.
; ===========================================================================
SPKNEW: lda     #$0B                    ; state 11 = spiker climbing
        sta     $1CBC,x
        lda     #$00
        sta     $1CF3
        inc     $1CEB
        dec     $1CCA,x
        lda     SKRES_RANDOM
        and     #$07
        clc
        adc     #$03                    ; turn-back depth 3-10
        sta     $1CE2,x
        jmp     $7587

SPIKER: jsr     SPKHIT
        clc
        lda     $1CD1,x
        adc     $1CF0
        sta     $1CD1,x
        bcc     SPKDRW
        tya
        and     #$0F
        cmp     $1CE2,x
        beq     @turn
        bcc     @turn
        dey
        tya
        sta     $1CCA,x
        jsr     SPKSET                  ; lengthen the spike
        ldx     $E2
        ldy     $1CCA,x
        jsr     SPKHIT
        jmp     SPKDRW
@turn:  lda     #$0C
        sta     $1CBC,x
SPKDRW: lda     $3D00,y
        sta     $28
        lda     $3E00,y
        sta     $2A
        lda     #$50                    ; spiral-ish blob
        ldy     #$C6                    ; green
        jmp     L7BCC

SPIKR2: jsr     SPKHIT                  ; state 12 = spiker retreating
        clc
        lda     $1CD1,x
        adc     $1CF0
        sta     $1CD1,x
        bcc     SPKDRW
        tya
        and     #$0F
        cmp     #$0F
        beq     @gone
        iny
        tya
        sta     $1CCA,x
        jmp     SPKDRW
@gone:  dec     $1CEB
        lda     $3D00,y
        sta     $28
        lda     $3E00,y
        sta     $2A
        jmp     $78F1                   ; blank sprite, slot free

SPKHIT: lda     $3F00,y                 ; shot in the spiker's cell?
        bmi     @r
        bne     @hit
@r:     rts
@hit:   pla                             ; leave the state handler
        pla
        sty     $F6
        dec     $1CEB
        ldx     $3F00,y
        jsr     L747A                   ; remove the shot
        ldx     $E2
        ldy     $F6
        jsr     L781F                   ; explosion
        ldy     #$05
        jsr     L8219
        ldy     #$01
        jmp     L648E                   ; +50

; SPKSET: Y = cell; make the spike in that lane reach at least this depth
SPKSET: tya
        and     #$0F
        sta     SPKTIP
        tya
        lsr     a
        lsr     a
        lsr     a
        lsr     a
        sta     SPKLANE
        tax
        lda     SPK,x
        beq     @new
        cmp     SPKTIP
        bcc     @r
        beq     @r
@new:   jsr     SPKLINE                 ; erase old
        ldx     SPKLANE
        lda     SPKTIP
        sta     SPK,x
        jmp     SPKLINE                 ; draw new
@r:     rts

; SPKLINE: XOR the spike of lane SPKLANE (nothing if none)
SPKLINE:
        ldx     SPKLANE
        lda     SPK,x
        beq     @r
        txa
        asl     a
        asl     a
        asl     a
        asl     a
        sta     $F4
        ora     SPK,x
        tay
        lda     $3D00,y
        sta     $28
        lda     $3E00,y
        sta     $2A
        lda     $F4
        ora     #$0F
        tay
        lda     $3D00,y
        sta     $29
        lda     $3E00,y
        sta     $2B
        lda     #SPKCOL
        sta     $1E
        jmp     L7F18
@r:     rts

; SHOTSPK: shot loop hook. Y = the shot's new cell. If it reaches a spike,
; shorten the spike and retire the shot the way the shot loop does at the
; far end of the tube.
SHOTSPK:
        tya
        and     #$0F
        sta     SPKTIP
        tya
        lsr     a
        lsr     a
        lsr     a
        lsr     a
        tax
        lda     SPK,x
        beq     @miss
        cmp     SPKTIP
        beq     @hit
        bcc     @hit
@miss:  jmp     L7423                   ; original: draw the shot
@hit:   stx     SPKLANE
        pla                             ; back out of the shot loop step
        pla
        jsr     SPKLINE                 ; erase spike
        ldx     SPKLANE
        inc     SPK,x
        lda     SPK,x
        cmp     #$10
        bcc     @keep
        lda     #$00
        sta     SPK,x
@keep:  jsr     SPKLINE                 ; redraw shorter
        ldx     $E2
        ldy     $1C8F,x                 ; old cell, still drawn
        lda     #$00
        sta     $1C8F,x
        stx     $F5
        dec     $1C98
        jmp     L73D4                   ; erase the shot and carry on

; WARP: before going to the next level, a spike in the claw's lane is fatal
WARP:   lda     #$00
        sta     ZAPUSED                 ; new Superzapper for the next level
        ldx     $37
        lda     SPK,x
        beq     @ok
        pla
        pla
        ldy     #$02
        jmp     DEATH
@ok:    jmp     L6E0F

; ===========================================================================
; SUPERZAPPER - lower fire button, once per level: destroys every enemy in
; the tube.
; ===========================================================================
ZAPCHK: lda     ZAPUSED
        bne     @r
        bit     $1CF7                   ; not in demo mode
        bmi     @r
        lda     SKCTL_SKSTAT
        and     #$08                    ; 0 = lower button held
        beq     @zap
@r:     rts
@zap:   inc     ZAPUSED
        ldy     #$08
        jsr     L8219                   ; zap sound
        ldx     #$06
@lp:    stx     $E2
        ldy     $1CCA,x
        lda     $1CBC,x
        cmp     #$01
        beq     @flip
        cmp     #$02
        beq     @flip
        cmp     #$03
        beq     @flip
        cmp     #$04
        beq     @tank
        cmp     #$06
        beq     @fuse
        cmp     #$07
        beq     @puls
        cmp     #$0B
        beq     @spk
        cmp     #$0C
        beq     @spk
@nx:    ldx     $E2
        dex
        bpl     @lp
        lda     #$0F                    ; brief white flash
        sta     COLOR4
        lda     #$08
        sta     $E8
@w:     lda     $E8
        bne     @w
        lda     #$00
        sta     COLOR4
        rts
@flip:  tya
        and     #$0F
        bne     @f1
        dec     $1CEA                   ; was on the rim
        jmp     @boom
@f1:    dec     $1CE9
        jmp     @boom
@tank:  dec     $1CEB
        lda     $1CE2,x                 ; free the partner slot
        tax
        lda     $1CBC,x
        cmp     #$09
        bne     @t1
        lda     #$00
        sta     $1CBC,x
@t1:    ldx     $E2
        jmp     @boom
@fuse:  jsr     FUSEDEC
        jmp     @boom
@spk:   dec     $1CEB
@boom:  jsr     L781F                   ; explosion
        jmp     @nx
@puls:  jsr     L7BA9                   ; erase the line
        ldx     $E2
        lda     #$00
        sta     $1CBC,x
        dec     $1CEC
        jmp     @nx
        .endif

        .res    $9FE7-*,$FF
        .byte   $FF,$40,$40,$40,$40,$40,$40,$74; 9FE7
        .byte   $65,$6D,$70,$65,$73,$74,$40,$40; 9FEF
        .byte   $40,$40,$40,$40,$40,$58,$53,$6A; 9FF7
        .byte   $61                     ; 9FFF

