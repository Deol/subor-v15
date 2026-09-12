$C000: FF          .byte $FF
$C001: FE E3 F6     INC $F6E3,X
$C004: E2          .byte $E2
$C005: F4          .byte $F4
$C006: D1 E4        CMP ($E4),Y
$C008: 30 D1        BMI $BFDB
$C00A: DF          .byte $DF
$C00B: 20 D2 DD     JSR $DDD2      ; -> $DDD2
$C00E: 03          .byte $03
$C00F: 21 D1        AND ($D1,X)
$C011: BF          .byte $BF
$C012: E2          .byte $E2
$C013: DF          .byte $DF
$C014: D3          .byte $D3
$C015: DE DC D8     DEC $D8DC,X
$C018: 30 D3        BMI $BFED
$C01A: 80          .byte $80
$C01B: 40           RTI
$C01C: 80          .byte $80
$C01D: 20 21 D4     JSR $D421      ; -> $D421
$C020: CF          .byte $CF
$C021: AF          .byte $AF
$C022: 2F          .byte $2F
$C023: 6F          .byte $6F
$C024: 2E D5 C0     ROL $C0D5      ; -> $C0D5
$C027: DF          .byte $DF
$C028: 9F          .byte $9F
$C029: 9E          .byte $9E
$C02A: 9C          .byte $9C
$C02B: E3          .byte $E3
$C02C: 9E          .byte $9E
$C02D: 30 D2        BMI $C001
$C02F: 01 03        ORA ($03,X)
$C031: 32          .byte $32
$C032: D1 02        CMP ($02),Y
$C034: 28           PLP
$C035: D3          .byte $D3
$C036: 7C          .byte $7C
$C037: 7B          .byte $7B
$C038: 78           SEI
$C039: E2          .byte $E2
$C03A: 7C          .byte $7C
$C03B: D1 00        CMP ($00),Y
$C03D: 2C D3 84     BIT $84D3      ; -> $84D3
$C040: 81 80        STA ($80,X)
$C042: E2          .byte $E2
$C043: 84 D1        STY $D1
$C045: 00           BRK
$C046: 21 D3        AND ($D3,X)
$C048: F9 71 79     SBC $7971,Y
$C04B: E2          .byte $E2
$C04C: F9 30 D2     SBC $D230,Y
$C04F: 06 0E        ASL $0E
$C051: E3          .byte $E3
$C052: 06 D2        ASL $D2
$C054: 0F          .byte $0F
$C055: E7          .byte $E7
$C056: 67          .byte $67
$C057: 20 64 D2     JSR $D264      ; -> $D264
$C05A: 00           BRK
$C05B: 3F          .byte $3F
$C05C: 20 D1 21     JSR $21D1
$C05F: 30 DD        BMI $C03E
$C061: E7          .byte $E7
$C062: FF          .byte $FF
$C063: FD F9 E1     SBC $E1F9,X
$C066: E4 ED        CPX $ED
$C068: E9 06        SBC #06
$C06A: 8C 15 2F     STY $2F15
$C06D: 56 30        LSR $30,X
$C06F: D0 91        BNE $C002
$C071: 83          .byte $83
$C072: 8A           TXA
$C073: 90 28        BCC $C09D
$C075: 01 F6        ORA ($F6,X)
$C077: F7          .byte $F7
$C078: 00           BRK
$C079: 20 00 20     JSR $2000      ; -> PPU_CTRL
$C07C: D0 B8        BNE $C036
$C07E: 04          .byte $04
$C07F: 00           BRK
$C080: D8           CLD
$C081: EF          .byte $EF
$C082: C0 F7        CPY #F7
$C084: 5B          .byte $5B
$C085: 2D 46 1B     AND $1B46
$C088: A3          .byte $A3
$C089: 40           RTI
$C08A: DC 30 68     CPY $6830,X
$C08D: 40           RTI
$C08E: 00           BRK
$C08F: FF          .byte $FF
$C090: 7F          .byte $7F
$C091: 9F          .byte $9F
$C092: AF          .byte $AF
$C093: 47          .byte $47
$C094: 83          .byte $83
$C095: 1D B9 E2     ORA $E2B9,X
$C098: 9E          .byte $9E
$C099: D1 9C        CMP ($9C),Y
$C09B: E2          .byte $E2
$C09C: 9F          .byte $9F
$C09D: D3          .byte $D3
$C09E: 98           TYA
$C09F: 9F          .byte $9F
$C0A0: 98           TYA
$C0A1: 22          .byte $22
$C0A2: D1 03        CMP ($03),Y
$C0A4: 50 E2        BVC $C088
$C0A6: 7C          .byte $7C
$C0A7: D6 3B        DEC $3B,X
$C0A9: F8           SED
$C0AA: FC          .byte $FC
$C0AB: 0C          .byte $0C
$C0AC: FC          .byte $FC
$C0AD: 0C          .byte $0C
$C0AE: E2          .byte $E2
$C0AF: 84 D2        STY $D2
$C0B1: C1 00        CMP ($00,X)
$C0B3: 4C E2 F9     JMP $F9E2      ; -> $F9E2
$C0B6: D6 70        DEC $70,X
$C0B8: 7F          .byte $7F
$C0B9: FF          .byte $FF
$C0BA: C0 FF        CPY #FF
$C0BC: C0 E2        CPY #E2
$C0BE: 06 D1        ASL $D1
$C0C0: 0F          .byte $0F
$C0C1: 50 57        BVC $C11A
$C0C3: D3          .byte $D3
$C0C4: 69 E9        ADC #E9
$C0C6: 69 84        ADC #84
$C0C8: 80          .byte $80
$C0C9: D1 CF        CMP ($CF),Y
$C0CB: 41 D8        EOR ($D8,X)
$C0CD: F0 EF        BEQ $C0BE
$C0CF: E8           INX
$C0D0: 0C          .byte $0C
$C0D1: 05 0A        ORA $0A
$C0D3: 00           BRK
$C0D4: 19 30 3E     ORA $3E30,Y
$C0D7: D5 E0        CMP $E0,X
$C0D9: C0 00        CPY #00
$C0DB: FF          .byte $FF
$C0DC: 00           BRK
$C0DD: E2          .byte $E2
$C0DE: 10 D3        BPL $C0B3
$C0E0: C0 00        CPY #00
$C0E2: CE 30 E2     DEC $E230      ; -> $E230
$C0E5: DC D1 EB     CPY $EBD1,X
$C0E8: 30 D7        BMI $C0C1
$C0EA: FF          .byte $FF
$C0EB: 00           BRK
$C0EC: C6 6E        DEC $6E
$C0EE: 60           RTS
$C0EF: E0 C0        CPX #C0
$C0F1: 30 D2        BMI $C0C5
$C0F3: 10 80        BPL $C075
$C0F5: E2          .byte $E2
$C0F6: 0E D6 1E     ASL $1ED6
$C0F9: 01 FE        ORA ($FE,X)
$C0FB: 02          .byte $02
$C0FC: 9F          .byte $9F
$C0FD: 98           TYA
$C0FE: E2          .byte $E2
$C0FF: 9F          .byte $9F
$C100: D4          .byte $D4
$C101: 80          .byte $80
$C102: 8F          .byte $8F
$C103: 80          .byte $80
$C104: C0 50        CPY #50
$C106: D1 0F        CMP ($0F),Y
$C108: 20 D2 FC     JSR $FCD2      ; -> $FCD2
$C10B: 0C          .byte $0C
$C10C: 28           PLP
$C10D: D2          .byte $D2
$C10E: 00           BRK
$C10F: FE 20 4C     INC $4C20,X
$C112: D2          .byte $D2
$C113: 00           BRK
$C114: FE 20 D2     INC $D220,X
$C117: FF          .byte $FF
$C118: C0 21        CPY #21
$C11A: D2          .byte $D2
$C11B: 00           BRK
$C11C: FF          .byte $FF
$C11D: 70 D1        BVS $C0F0
$C11F: FF          .byte $FF
$C120: 20 D2 E9     JSR $E9D2      ; -> $E9D2
$C123: 69 27        ADC #27
$C125: D2          .byte $D2
$C126: 09 F9        ORA #F9
$C128: 22          .byte $22
$C129: 54          .byte $54
$C12A: D1 F8        CMP ($F8),Y
$C12C: 40           RTI
$C12D: D3          .byte $D3
$C12E: 07          .byte $07
$C12F: 00           BRK
$C130: 02          .byte $02
$C131: 30 DE        BMI $C111
$C133: EA           NOP
$C134: E8           INX
$C135: EF          .byte $EF
$C136: E8           INX
$C137: EB          .byte $EB
$C138: E8           INX
$C139: EF          .byte $EF
$C13A: E0 AA        CPX #AA
$C13C: 00           BRK
$C13D: FF          .byte $FF
$C13E: 42          .byte $42
$C13F: 52          .byte $52
$C140: 42          .byte $42
$C141: 20 DE BF     JSR $BFDE      ; -> $BFDE
$C144: 00           BRK
$C145: FF          .byte $FF
$C146: 42          .byte $42
$C147: 5A          .byte $5A
$C148: 42          .byte $42
$C149: FF          .byte $FF
$C14A: 00           BRK
$C14B: AA           TAX
$C14C: 00           BRK
$C14D: FF          .byte $FF
$C14E: 10 94        BPL $C0E4
$C150: 10 20        BPL $C172
$C152: DA          .byte $DA
$C153: FF          .byte $FF
$C154: 00           BRK
$C155: FF          .byte $FF
$C156: 10 D6        BPL $C12E
$C158: 10 FF        BPL $C159
$C15A: 00           BRK
$C15B: A0 00        LDY #00
$C15D: 48           PHA
$C15E: 20 D2 EA     JSR $EAD2      ; -> $EAD2
$C161: 02          .byte $02
$C162: 59 10 00     EOR $0010,Y
$C165: AA           TAX
$C166: 44          .byte $44
$C167: 55 88        EOR $88,X
$C169: 22          .byte $22
$C16A: AA           TAX
$C16B: 22          .byte $22
$C16C: A0 00        LDY #00
$C16E: 00           BRK
$C16F: 00           BRK
$C170: 00           BRK
$C171: 00           BRK
$C172: 00           BRK
$C173: 0A           ASL
$C174: 00           BRK
$C175: 00           BRK
$C176: 00           BRK
$C177: 00           BRK
$C178: 00           BRK
$C179: 00           BRK
$C17A: 04          .byte $04
$C17B: 03          .byte $03
$C17C: 00           BRK
$C17D: 01 02        ORA ($02,X)
$C17F: 05 06        ORA $06
$C181: 07          .byte $07
$C182: 08           PHP
$C183: 09 0A        ORA #0A
$C185: 0B          .byte $0B
$C186: 0C          .byte $0C
$C187: 0D 0E 0F     ORA $0F0E
$C18A: F5 00        SBC $00,X
$C18C: D2          .byte $D2
$C18D: 04          .byte $04
$C18E: 03          .byte $03
$C18F: F4          .byte $F4
$C190: 05 D1        ORA $D1
$C192: 03          .byte $03
$C193: 20 F3 09     JSR $09F3
$C196: D1 03        CMP ($03),Y
$C198: 20 31 D3     JSR $D331      ; -> $D331
$C19B: 0C          .byte $0C
$C19C: 0D 03 20     ORA $2003      ; -> OAM_ADDR
$C19F: F4          .byte $F4
$C1A0: 0E 20 D1     ASL $D120      ; -> $D120
$C1A3: 03          .byte $03
$C1A4: F4          .byte $F4
$C1A5: 12          .byte $12
$C1A6: D1 03        CMP ($03),Y
$C1A8: 20 F4 16     JSR $16F4
$C1AB: 20 D1 03     JSR $03D1
$C1AE: F4          .byte $F4
$C1AF: 1A          .byte $1A
$C1B0: D1 03        CMP ($03),Y
$C1B2: 20 F4 1E     JSR $1EF4
$C1B5: 20 D1 03     JSR $03D1
$C1B8: F4          .byte $F4
$C1B9: 22          .byte $22
$C1BA: D1 03        CMP ($03),Y
$C1BC: 20 F4 26     JSR $26F4
$C1BF: 20 D1 03     JSR $03D1
$C1C2: F4          .byte $F4
$C1C3: 2A           ROL
$C1C4: D1 03        CMP ($03),Y
$C1C6: 20 F4 2E     JSR $2EF4
$C1C9: 20 D1 03     JSR $03D1
$C1CC: F4          .byte $F4
$C1CD: 32          .byte $32
$C1CE: D1 03        CMP ($03),Y
$C1D0: 20 F4 36     JSR $36F4
$C1D3: 20 D1 03     JSR $03D1
$C1D6: F4          .byte $F4
$C1D7: 3A          .byte $3A
$C1D8: D1 03        CMP ($03),Y
$C1DA: C0 C0        CPY #C0
$C1DC: C0 C0        CPY #C0
$C1DE: A0 41        LDY #41
$C1E0: 30 F3        BMI $C1D5
$C1E2: 3E C0 60     ROL $60C0,X
$C1E5: F4          .byte $F4
$C1E6: 41 30        EOR ($30,X)
$C1E8: F4          .byte $F4
$C1E9: 45 C0        EOR $C0
$C1EB: 50 F4        BVC $C1E1
$C1ED: 49 30        EOR #30
$C1EF: F4          .byte $F4
$C1F0: 4D C0 50     EOR $50C0
$C1F3: F4          .byte $F4
$C1F4: 51 30        EOR ($30),Y
$C1F6: F4          .byte $F4
$C1F7: 55 C0        EOR $C0,X
$C1F9: 50 00        BVC $C1FB
$C1FB: 0F          .byte $0F
$C1FC: 3C          .byte $3C
$C1FD: 30 27        BMI $C226
$C1FF: 0F          .byte $0F
$C200: 30 10        BMI $C212
$C202: 01 0F        ORA ($0F,X)
$C204: 30 16        BMI $C21C
$C206: 29 A9        AND #A9
$C208: D0 8D        BNE $C197
$C20A: 00           BRK
$C20B: 01 A9        ORA ($A9,X)
$C20D: 00           BRK
$C20E: 8D 01 01     STA $0101
$C211: A9 21        LDA #21
$C213: 85 C2        STA $C2
$C215: A9 C2        LDA #C2
$C217: 85 C3        STA $C3
$C219: A5 C0        LDA $C0
$C21B: 85 C1        STA $C1
$C21D: 20 21 06     JSR $0621
$C220: 60           RTS
$C221: 20 1E 1C     JSR $1C1E
$C224: 04          .byte $04
$C225: E7          .byte $E7
$C226: 00           BRK
$C227: 27          .byte $27
$C228: 01 E8        ORA ($E8,X)
$C22A: 01 00        ORA ($00,X)
$C22C: FF          .byte $FF
$C22D: FE 7F 07     INC $077F,X
$C230: 10 80        BPL $C1B2
$C232: FD F7 06     SBC $06F7,X
$C235: 60           RTS
$C236: CB          .byte $CB
$C237: CE FC 0F     DEC $0FFC
$C23A: 5F          .byte $5F
$C23B: C1 71        CMP ($71,X)
$C23D: 40           RTI
$C23E: D1 0F        CMP ($0F),Y
$C240: 31 D1        AND ($D1),Y
$C242: 00           BRK
$C243: 23          .byte $23
$C244: 2A           ROL
$C245: 31 40        AND ($40),Y
$C247: D1 F0        CMP ($F0),Y
$C249: 31 D1        AND ($D1),Y
$C24B: 00           BRK
$C24C: 22          .byte $22
$C24D: 29 31        AND #31
$C24F: 52          .byte $52
$C250: 21 D1        AND ($D1,X)
$C252: FC          .byte $FC
$C253: 57          .byte $57
$C254: 31 50        AND ($50),Y
$C256: 21 D1        AND ($D1,X)
$C258: 00           BRK
$C259: 71 D1        ADC ($D1),Y
$C25B: DF          .byte $DF
$C25C: 55 21        EOR $21,X
$C25E: D2          .byte $D2
$C25F: 00           BRK
$C260: CF          .byte $CF
$C261: 3C          .byte $3C
$C262: D1 C8        CMP ($C8),Y
$C264: 21 D1        AND ($D1,X)
$C266: FE 50 21     INC $2150,X
$C269: D3          .byte $D3
$C26A: 00           BRK
$C26B: FE 02 E2     INC $E202,X
$C26E: FA          .byte $FA
$C26F: D1 0A        CMP ($0A),Y
$C271: 31 56        AND ($56),Y
$C273: 21 D6        AND ($D6,X)
$C275: 00           BRK
$C276: 7F          .byte $7F
$C277: 5F          .byte $5F
$C278: 6F          .byte $6F
$C279: 76 79        ROR $79,X
$C27B: 21 D1        AND ($D1,X)
$C27D: F7          .byte $F7
$C27E: 54          .byte $54
$C27F: 21 D4        AND ($D4,X)
$C281: 07          .byte $07
$C282: F7          .byte $F7
$C283: B7          .byte $B7
$C284: 77          .byte $77
$C285: 28           PLP
$C286: D2          .byte $D2
$C287: 08           PHP
$C288: 0F          .byte $0F
$C289: 40           RTI
$C28A: 21 D1        AND ($D1,X)
$C28C: 67          .byte $67
$C28D: 2A           ROL
$C28E: 23          .byte $23
$C28F: D1 00        CMP ($00),Y
$C291: 21 D2        AND ($D2,X)
$C293: 10 F0        BPL $C285
$C295: 40           RTI
$C296: 21 D1        AND ($D1,X)
$C298: E6 29        INC $29
$C29A: 22          .byte $22
$C29B: D1 00        CMP ($00),Y
$C29D: 21 62        AND ($62,X)
$C29F: D2          .byte $D2
$C2A0: FC          .byte $FC
$C2A1: FF          .byte $FF
$C2A2: 67          .byte $67
$C2A3: D2          .byte $D2
$C2A4: FC          .byte $FC
$C2A5: FF          .byte $FF
$C2A6: 70 41        BVS $C2E9
$C2A8: D1 80        CMP ($80),Y
$C2AA: 21 D2        AND ($D2,X)
$C2AC: 00           BRK
$C2AD: FF          .byte $FF
$C2AE: 65 D2        ADC $D2
$C2B0: 00           BRK
$C2B1: FF          .byte $FF
$C2B2: 4B          .byte $4B
$C2B3: D4          .byte $D4
$C2B4: C8           INY
$C2B5: CF          .byte $CF
$C2B6: 00           BRK
$C2B7: FF          .byte $FF
$C2B8: 70 D3        BVS $C28D
$C2BA: FF          .byte $FF
$C2BB: EA           NOP
$C2BC: E2          .byte $E2
$C2BD: E2          .byte $E2
$C2BE: EE D4 0E     INC $0ED4
$C2C1: FE 00 FF     INC $FF00,X
$C2C4: 66 D6        ROR $D6
$C2C6: 00           BRK
$C2C7: FF          .byte $FF
$C2C8: 79 76 6F     ADC $6F76,Y
$C2CB: 5F          .byte $5F
$C2CC: 23          .byte $23
$C2CD: D2          .byte $D2
$C2CE: 00           BRK
$C2CF: FF          .byte $FF
$C2D0: 74          .byte $74
$C2D1: D1 FF        CMP ($FF),Y
$C2D3: 28           PLP
$C2D4: D2          .byte $D2
$C2D5: 77          .byte $77
$C2D6: B7          .byte $B7
$C2D7: 28           PLP
$C2D8: D2          .byte $D2
$C2D9: 07          .byte $07
$C2DA: FF          .byte $FF
$C2DB: 80          .byte $80
$C2DC: 83          .byte $83
$C2DD: 80          .byte $80
$C2DE: 81 80        STA ($80,X)
$C2E0: 82          .byte $82
$C2E1: 83          .byte $83
$C2E2: 80          .byte $80
$C2E3: 81 80        STA ($80,X)
$C2E5: 82          .byte $82
$C2E6: 80          .byte $80
$C2E7: 43          .byte $43
$C2E8: D1 00        CMP ($00),Y
$C2EA: 33          .byte $33
$C2EB: 80          .byte $80
$C2EC: 41 D1        EOR ($D1,X)
$C2EE: 00           BRK
$C2EF: 31 80        AND ($80),Y
$C2F1: 42          .byte $42
$C2F2: D1 00        CMP ($00),Y
$C2F4: 32          .byte $32
$C2F5: 80          .byte $80
$C2F6: 33          .byte $33
$C2F7: D1 00        CMP ($00),Y
$C2F9: 41 40        EOR ($40,X)
$C2FB: 71 D1        ADC ($D1),Y
$C2FD: 00           BRK
$C2FE: 41 40        EOR ($40,X)
$C300: 41 32        EOR ($32,X)
$C302: D1 00        CMP ($00),Y
$C304: 41 40        EOR ($40,X)
$C306: 41 00        EOR ($00,X)
$C308: 55 55        EOR $55,X
$C30A: 55 55        EOR $55,X
$C30C: 55 55        EOR $55,X
$C30E: 55 55        EOR $55,X
$C310: 55 55        EOR $55,X
$C312: 55 55        EOR $55,X
$C314: 55 55        EOR $55,X
$C316: 55 55        EOR $55,X
$C318: 55 55        EOR $55,X
$C31A: 55 55        EOR $55,X
$C31C: 55 55        EOR $55,X
$C31E: 55 55        EOR $55,X
$C320: 55 55        EOR $55,X
$C322: 55 55        EOR $55,X
$C324: 55 55        EOR $55,X
$C326: 55 55        EOR $55,X
$C328: 55 55        EOR $55,X
$C32A: 55 55        EOR $55,X
$C32C: 55 55        EOR $55,X
$C32E: 55 55        EOR $55,X
$C330: 55 55        EOR $55,X
$C332: 55 55        EOR $55,X
$C334: 55 55        EOR $55,X
$C336: 55 55        EOR $55,X
$C338: 55 55        EOR $55,X
$C33A: 55 55        EOR $55,X
$C33C: 55 55        EOR $55,X
$C33E: 55 55        EOR $55,X
$C340: 85 E5        STA $E5
$C342: 15 05        ORA $05,X
$C344: F5 C5        SBC $C5,X
$C346: 65 45        ADC $45
$C348: 15 00        ORA $00,X
$C34A: 12          .byte $12
$C34B: 18           CLC
$C34C: 1B          .byte $1B
$C34D: 14          .byte $14
$C34E: 16 11        ASL $11,X
$C350: 13          .byte $13
$C351: 01 02        ORA ($02,X)
$C353: 03          .byte $03
$C354: 04          .byte $04
$C355: 05 06        ORA $06
$C357: 07          .byte $07
$C358: F3          .byte $F3
$C359: 00           BRK
$C35A: C1 B1        CMP ($B1,X)
$C35C: F6 03        INC $03,X
$C35E: D3          .byte $D3
$C35F: 00           BRK
$C360: 09 0A        ORA #0A
$C362: C1 B1        CMP ($B1,X)
$C364: F8           SED
$C365: 0B          .byte $0B
$C366: C2          .byte $C2
$C367: C2          .byte $C2
$C368: 52          .byte $52
$C369: D2          .byte $D2
$C36A: 13          .byte $13
$C36B: 11 C2        ORA ($C2),Y
$C36D: C2          .byte $C2
$C36E: 62          .byte $62
$C36F: F3          .byte $F3
$C370: 13          .byte $13
$C371: C0 C0        CPY #C0
$C373: 50 D2        BVC $C347
$C375: 16 14        ASL $14,X
$C377: C0 C0        CPY #C0
$C379: 60           RTS
$C37A: D2          .byte $D2
$C37B: 16 14        ASL $14,X
$C37D: C0 C0        CPY #C0
$C37F: 60           RTS
$C380: D2          .byte $D2
$C381: 16 14        ASL $14,X
$C383: C0 C0        CPY #C0
$C385: 60           RTS
$C386: D2          .byte $D2
$C387: 16 14        ASL $14,X
$C389: C0 C0        CPY #C0
$C38B: 60           RTS
$C38C: D2          .byte $D2
$C38D: 16 14        ASL $14,X
$C38F: C0 C0        CPY #C0
$C391: 60           RTS
$C392: D2          .byte $D2
$C393: 16 14        ASL $14,X
$C395: C0 C0        CPY #C0
$C397: 60           RTS
$C398: D2          .byte $D2
$C399: 16 14        ASL $14,X
$C39B: C0 C0        CPY #C0
$C39D: 60           RTS
$C39E: D2          .byte $D2
$C39F: 16 14        ASL $14,X
$C3A1: C0 C0        CPY #C0
$C3A3: 60           RTS
$C3A4: D2          .byte $D2
$C3A5: 16 14        ASL $14,X
$C3A7: C0 C0        CPY #C0
$C3A9: 60           RTS
$C3AA: D2          .byte $D2
$C3AB: 16 14        ASL $14,X
$C3AD: C0 C0        CPY #C0
$C3AF: 60           RTS
$C3B0: D2          .byte $D2
$C3B1: 16 14        ASL $14,X
$C3B3: C0 C0        CPY #C0
$C3B5: 60           RTS
$C3B6: D2          .byte $D2
$C3B7: 16 14        ASL $14,X
$C3B9: C0 C0        CPY #C0
$C3BB: 60           RTS
$C3BC: D2          .byte $D2
$C3BD: 16 14        ASL $14,X
$C3BF: C0 C0        CPY #C0
$C3C1: 60           RTS
$C3C2: D2          .byte $D2
$C3C3: 16 14        ASL $14,X
$C3C5: C0 C0        CPY #C0
$C3C7: 60           RTS
$C3C8: D2          .byte $D2
$C3C9: 16 14        ASL $14,X
$C3CB: C0 C0        CPY #C0
$C3CD: 60           RTS
$C3CE: D2          .byte $D2
$C3CF: 16 14        ASL $14,X
$C3D1: C0 C0        CPY #C0
$C3D3: 60           RTS
$C3D4: D2          .byte $D2
$C3D5: 16 14        ASL $14,X
$C3D7: C0 C0        CPY #C0
$C3D9: 60           RTS
$C3DA: D2          .byte $D2
$C3DB: 16 14        ASL $14,X
$C3DD: C0 C0        CPY #C0
$C3DF: 60           RTS
$C3E0: D2          .byte $D2
$C3E1: 16 14        ASL $14,X
$C3E3: C0 C0        CPY #C0
$C3E5: 60           RTS
$C3E6: D2          .byte $D2
$C3E7: 16 14        ASL $14,X
$C3E9: C0 C0        CPY #C0
$C3EB: 60           RTS
$C3EC: F3          .byte $F3
$C3ED: 16 C3        ASL $C3,X
$C3EF: C3          .byte $C3
$C3F0: 53          .byte $53
$C3F1: D2          .byte $D2
$C3F2: 19 14 C0     ORA $C014,Y
$C3F5: C0 60        CPY #60
$C3F7: D2          .byte $D2
$C3F8: 16 14        ASL $14,X
$C3FA: C0 C0        CPY #C0
$C3FC: 60           RTS
$C3FD: D2          .byte $D2
$C3FE: 16 1A        ASL $1A,X
$C400: C4 C4        CPY $C4
$C402: 64          .byte $64
$C403: D1 1C        CMP ($1C),Y
$C405: C1 C1        CMP ($C1,X)
$C407: 81 00        STA ($00,X)
$C409: 0D 29 30     ORA $3029
$C40C: 38           SEC
$C40D: 0D 30 10     ORA $1030
$C410: 01 0D        ORA ($0D,X)
$C412: 30 16        BMI $C42A
$C414: 1C          .byte $1C
$C415: 0D 07 0F     ORA $0F07
$C418: 0C          .byte $0C
$C419: A5 1F        LDA $1F
$C41B: 0A           ASL
$C41C: AA           TAX
$C41D: BD 6E C4     LDA $C46E,X
$C420: 85 C2        STA $C2
$C422: BD 6F C4     LDA $C46F,X
$C425: 85 C3        STA $C3
$C427: A9 28        LDA #28
$C429: 8D 00 01     STA $0100
$C42C: A9 00        LDA #00
$C42E: 8D 01 01     STA $0101
$C431: A9 31        LDA #31
$C433: 8D 0D 01     STA $010D
$C436: A9 A6        LDA #A6
$C438: 8D 0C 01     STA $010C
$C43B: A5 C0        LDA $C0
$C43D: 85 C1        STA $C1
$C43F: A9 0C        LDA #0C
$C441: 8D 09 03     STA $0309
$C444: 20 21 06     JSR $0621
$C447: A9 3B        LDA #3B
$C449: 8D 00 01     STA $0100
$C44C: A9 00        LDA #00
$C44E: 8D 01 01     STA $0101
$C451: A9 05        LDA #05
$C453: 8D 08 01     STA $0108
$C456: A9 00        LDA #00
$C458: 8D 09 01     STA $0109
$C45B: A9 5A        LDA #5A
$C45D: 8D 10 01     STA $0110
$C460: A9 A6        LDA #A6
$C462: 8D 0C 01     STA $010C
$C465: A9 0C        LDA #0C
$C467: 8D 0E 01     STA $010E
$C46A: 20 21 06     JSR $0621
$C46D: 60           RTS
$C46E: 7A          .byte $7A
$C46F: C4 86        CPY $86
$C471: C4 92        CPY $92
$C473: C4 9E        CPY $9E
$C475: C4 AA        CPY $AA
$C477: C4 B6        CPY $B6
$C479: C4 D1        CPY $D1
$C47B: A7          .byte $A7
$C47C: 20 CF B0     JSR $B0CF      ; -> $B0CF
$C47F: 20 20 20     JSR $2020
$C482: 20 20 20     JSR $2020
$C485: 20 D3 CE     JSR $CED3      ; -> $CED3
$C488: 20 CF B7     JSR $B7CF      ; -> $B7CF
$C48B: 20 20 20     JSR $2020
$C48E: 20 20 20     JSR $2020
$C491: 20 B8 BD     JSR $BDB8      ; -> $BDB8
$C494: 20 BC FE     JSR $FEBC      ; -> $FEBC
$C497: 20 20 20     JSR $2020
$C49A: 20 20 20     JSR $2020
$C49D: 20 53 55     JSR $5553
$C4A0: 42          .byte $42
$C4A1: 4F          .byte $4F
$C4A2: 52          .byte $52
$C4A3: 5F          .byte $5F
$C4A4: 43          .byte $43
$C4A5: 20 28 43     JSR $4328
$C4A8: 3A          .byte $3A
$C4A9: 29 53        AND #53
$C4AB: 55 42        EOR $42,X
$C4AD: 4F          .byte $4F
$C4AE: 52          .byte $52
$C4AF: 5F          .byte $5F
$C4B0: 44          .byte $44
$C4B1: 20 28 44     JSR $4428
$C4B4: 3A          .byte $3A
$C4B5: 29 53        AND #53
$C4B7: 55 42        EOR $42,X
$C4B9: 4F          .byte $4F
$C4BA: 52          .byte $52
$C4BB: 5F          .byte $5F
$C4BC: 45 20        EOR $20
$C4BE: 28           PLP
$C4BF: 45 3A        EOR $3A
$C4C1: 29 A9        AND #A9
$C4C3: CA           DEX
$C4C4: 8D 00 01     STA $0100
$C4C7: A9 01        LDA #01
$C4C9: 8D 01 01     STA $0101
$C4CC: A5 C0        LDA $C0
$C4CE: 85 C1        STA $C1
$C4D0: A9 09        LDA #09
$C4D2: 85 C2        STA $C2
$C4D4: A9 C5        LDA #C5
$C4D6: 85 C3        STA $C3
$C4D8: A9 00        LDA #00
$C4DA: 8D 0C 01     STA $010C
$C4DD: 20 21 06     JSR $0621
$C4E0: A9 40        LDA #40
$C4E2: 8D 00 01     STA $0100
$C4E5: A5 C0        LDA $C0
$C4E7: 85 C1        STA $C1
$C4E9: A9 89        LDA #89
$C4EB: 85 C2        STA $C2
$C4ED: A9 C5        LDA #C5
$C4EF: 85 C3        STA $C3
$C4F1: A9 03        LDA #03
$C4F3: 8D 0E 01     STA $010E
$C4F6: A9 3F        LDA #3F
$C4F8: 8D 06 01     STA $0106
$C4FB: A9 11        LDA #11
$C4FD: 8D 07 01     STA $0107
$C500: A9 00        LDA #00
$C502: 8D 0F 01     STA $010F
$C505: 20 21 06     JSR $0621
$C508: 60           RTS
$C509: 00           BRK
$C50A: 04          .byte $04
$C50B: 20 1F 7E     JSR $7E1F
$C50E: 3F          .byte $3F
$C50F: 8F          .byte $8F
$C510: FC          .byte $FC
$C511: 03          .byte $03
$C512: 07          .byte $07
$C513: 80          .byte $80
$C514: C0 C7        CPY #C7
$C516: E0 E3        CPX #E3
$C518: F1 50        SBC ($50),Y
$C51A: D3          .byte $D3
$C51B: 07          .byte $07
$C51C: 00           BRK
$C51D: 04          .byte $04
$C51E: 60           RTS
$C51F: D1 04        CMP ($04),Y
$C521: 60           RTS
$C522: D1 1F        CMP ($1F),Y
$C524: 70 D1        BVS $C4F7
$C526: FC          .byte $FC
$C527: 70 D1        BVS $C4FA
$C529: 8F          .byte $8F
$C52A: 70 D1        BVS $C4FD
$C52C: 7E 70 D1     ROR $D170,X
$C52F: C7          .byte $C7
$C530: 70 D1        BVS $C503
$C532: 3F          .byte $3F
$C533: 70 D1        BVS $C506
$C535: E3          .byte $E3
$C536: 70 D1        BVS $C509
$C538: 1F          .byte $1F
$C539: 70 D2        BVS $C50D
$C53B: E0 20        CPX #20
$C53D: 60           RTS
$C53E: D3          .byte $D3
$C53F: 80          .byte $80
$C540: 00           BRK
$C541: 20 51 50     JSR $5051
$C544: 61 20        ADC ($20,X)
$C546: B2          .byte $B2
$C547: 30 61        BMI $C5AA
$C549: 50 51        BVC $C59C
$C54B: 30 B2        BMI $C4FF
$C54D: 30 61        BMI $C5B0
$C54F: D2          .byte $D2
$C550: 00           BRK
$C551: 04          .byte $04
$C552: 30 41        BMI $C595
$C554: D1 20        CMP ($20),Y
$C556: 30 42        BMI $C59A
$C558: D1 00        CMP ($00),Y
$C55A: 62          .byte $62
$C55B: 30 81        BMI $C4DE
$C55D: 30 31        BMI $C590
$C55F: 22          .byte $22
$C560: 30 32        BMI $C594
$C562: 20 62 20     JSR $2062
$C565: D1 03        CMP ($03),Y
$C567: 50 31        BVC $C59A
$C569: 70 D1        BVS $C53C
$C56B: F1 70        SBC ($70),Y
$C56D: D1 7E        CMP ($7E),Y
$C56F: 70 D1        BVS $C542
$C571: F8           SED
$C572: 70 D1        BVS $C545
$C574: 3F          .byte $3F
$C575: 70 D1        BVS $C548
$C577: FC          .byte $FC
$C578: 70 D1        BVS $C54B
$C57A: 1F          .byte $1F
$C57B: 70 D1        BVS $C54E
$C57D: 7E 70 D1     ROR $D170,X
$C580: 8F          .byte $8F
$C581: 50 32        BVC $C5B5
$C583: 70 D1        BVS $C556
$C585: C0 C0        CPY #C0
$C587: 90 00        BCC $C589
$C589: 02          .byte $02
$C58A: 12          .byte $12
$C58B: 22          .byte $22
$C58C: 20 54 80     JSR $8054      ; -> $8054
$C58F: A2 00        LDX #00
$C591: A5 04        LDA $04
$C593: C9 04        CMP #04
$C595: 90 05        BCC $C59C
$C597: E8           INX
$C598: E9 04        SBC #04
$C59A: B0 F7        BCS $C593
$C59C: 48           PHA
$C59D: BD 4C C6     LDA $C64C,X
$C5A0: 8D 09 01     STA $0109
$C5A3: 68           PLA
$C5A4: AA           TAX
$C5A5: BD 4F C6     LDA $C64F,X
$C5A8: 8D 08 01     STA $0108
$C5AB: A2 00        LDX #00
$C5AD: A0 00        LDY #00
$C5AF: A9 00        LDA #00
$C5B1: 8D 12 01     STA $0112
$C5B4: BD 67 C6     LDA $C667,X
$C5B7: 18           CLC
$C5B8: 6D 09 01     ADC $0109
$C5BB: 99 08 02     STA $0208,Y
$C5BE: BD 53 C6     LDA $C653,X
$C5C1: 18           CLC
$C5C2: 6D 08 01     ADC $0108
$C5C5: 99 0B 02     STA $020B,Y
$C5C8: A9 00        LDA #00
$C5CA: 99 0A 02     STA $020A,Y
$C5CD: AD 12 01     LDA $0112
$C5D0: 99 09 02     STA $0209,Y
$C5D3: EE 12 01     INC $0112
$C5D6: C8           INY
$C5D7: C8           INY
$C5D8: C8           INY
$C5D9: C8           INY
$C5DA: E8           INX
$C5DB: E0 14        CPX #14
$C5DD: 90 D5        BCC $C5B4
$C5DF: A5 1F        LDA $1F
$C5E1: 0A           ASL
$C5E2: AA           TAX
$C5E3: BD 7B C6     LDA $C67B,X
$C5E6: 85 C5        STA $C5
$C5E8: BD 7C C6     LDA $C67C,X
$C5EB: 85 C6        STA $C6
$C5ED: A5 04        LDA $04
$C5EF: 0A           ASL
$C5F0: A8           TAY
$C5F1: B1 C5        LDA ($C5),Y
$C5F3: 85 C2        STA $C2
$C5F5: C8           INY
$C5F6: B1 C5        LDA ($C5),Y
$C5F8: 85 C3        STA $C3
$C5FA: A9 28        LDA #28
$C5FC: 8D 00 01     STA $0100
$C5FF: A9 00        LDA #00
$C601: 8D 01 01     STA $0101
$C604: A9 10        LDA #10
$C606: 8D 0D 01     STA $010D
$C609: A9 BE        LDA #BE
$C60B: 8D 0C 01     STA $010C
$C60E: A5 C0        LDA $C0
$C610: 85 C1        STA $C1
$C612: A9 08        LDA #08
$C614: 8D 09 03     STA $0309
$C617: 20 21 06     JSR $0621
$C61A: A9 3B        LDA #3B
$C61C: 8D 00 01     STA $0100
$C61F: A9 00        LDA #00
$C621: 8D 01 01     STA $0101
$C624: A9 03        LDA #03
$C626: 8D 08 01     STA $0108
$C629: A9 1A        LDA #1A
$C62B: 8D 09 01     STA $0109
$C62E: A9 5A        LDA #5A
$C630: 8D 10 01     STA $0110
$C633: A9 BE        LDA #BE
$C635: 8D 0C 01     STA $010C
$C638: A9 08        LDA #08
$C63A: 8D 0E 01     STA $010E
$C63D: 20 21 06     JSR $0621
$C640: A9 18        LDA #18
$C642: 8D 00 01     STA $0100
$C645: 20 21 06     JSR $0621
$C648: 20 62 80     JSR $8062      ; -> $8062
$C64B: 60           RTS
$C64C: 28           PLP
$C64D: 58           CLI
$C64E: 88           DEY
$C64F: 18           CLC
$C650: 50 88        BVC $C5DA
$C652: C0 00        CPY #00
$C654: 08           PHP
$C655: 10 18        BPL $C66F
$C657: 20 28 00     JSR $0028
$C65A: 28           PLP
$C65B: 00           BRK
$C65C: 28           PLP
$C65D: 00           BRK
$C65E: 28           PLP
$C65F: 00           BRK
$C660: 28           PLP
$C661: 00           BRK
$C662: 08           PHP
$C663: 10 18        BPL $C67D
$C665: 20 28 00     JSR $0028
$C668: 00           BRK
$C669: 00           BRK
$C66A: 00           BRK
$C66B: 00           BRK
$C66C: 00           BRK
$C66D: 08           PHP
$C66E: 08           PHP
$C66F: 10 10        BPL $C681
$C671: 18           CLC
$C672: 18           CLC
$C673: 20 20 28     JSR $2820
$C676: 28           PLP
$C677: 28           PLP
$C678: 28           PLP
$C679: 28           PLP
$C67A: 28           PLP
$C67B: 81 C6        STA ($C6,X)
$C67D: C7          .byte $C7
$C67E: C6 0D        DEC $0D
$C680: C7          .byte $C7
$C681: 8F          .byte $8F
$C682: C6 97        DEC $97
$C684: C6 9F        DEC $9F
$C686: C6 A7        DEC $A7
$C688: C6 AF        DEC $AF
$C68A: C6 B7        DEC $B7
$C68C: C6 BF        DEC $BF
$C68E: C6 CE        DEC $CE
$C690: E5 B1        SBC $B1
$C692: CA           DEX
$C693: C1 B7        CMP ($B7,X)
$C695: CF          .byte $CF
$C696: B0 C8        BCS $C660
$C698: CF          .byte $CF
$C699: D6 AA        DEC $AA,X
$C69B: C2          .byte $C2
$C69C: EB          .byte $EB
$C69D: 20 20 BC     JSR $BC20      ; -> $BC20
$C6A0: FC          .byte $FC
$C6A1: C5 CC        CMP $CC
$C6A3: C1 B7        CMP ($B7,X)
$C6A5: CF          .byte $CF
$C6A6: B0 47        BCS $C6EF
$C6A8: 2D 42 41     AND $4142
$C6AB: 53          .byte $53
$C6AC: 49 43        EOR #43
$C6AE: 20 BC C6     JSR $C6BC      ; -> $C6BC
$C6B1: CB          .byte $CB
$C6B2: E3          .byte $E3
$C6B3: B0 E5        BCS $C69A
$C6B5: 20 20 D7     JSR $D720      ; -> $D720
$C6B8: D6 C4        DEC $C4,X
$C6BA: B8           CLV
$C6BB: 41 42        EOR ($42,X)
$C6BD: 43          .byte $43
$C6BE: 20 BB AD     JSR $ADBB      ; -> $ADBB
$C6C1: CD BC 20     CMP $20BC
$C6C4: 20 20 20     JSR $2020
$C6C7: D5 C6        CMP $C6,X
$C6C9: DD C6 E5     CMP $E5C6,X
$C6CC: C6 ED        DEC $ED
$C6CE: C6 F5        DEC $F5
$C6D0: C6 FD        DEC $FD
$C6D2: C6 05        DEC $05
$C6D4: C7          .byte $C7
$C6D5: D6 BD        DEC $BD,X
$C6D7: C5 C6        CMP $C6
$C6D9: 20 20 20     JSR $2020
$C6DC: 20 CC F4     JSR $F4CC      ; -> $F4CC
$C6DF: D5 BD        CMP $BD,X
$C6E1: BC C7 D2     LDY $D2C7,X
$C6E4: E4 D6        CPX $D6
$C6E6: C7          .byte $C7
$C6E7: C1 A6        CMP ($A6,X)
$C6E9: B0 E5        BCS $C6D0
$C6EB: BF          .byte $BF
$C6EC: E9 B4        SBC #B4
$C6EE: F3          .byte $F3
$C6EF: CF          .byte $CF
$C6F0: F3          .byte $F3
$C6F1: BD D3 B5     LDA $B5D3,X
$C6F4: B0 CD        BCS $C6C3
$C6F6: DA          .byte $DA
$C6F7: C0 D7        CPY #D7
$C6F9: 20 20 20     JSR $2020
$C6FC: 20 D0 A3     JSR $A3D0      ; -> $A3D0
$C6FF: D4          .byte $D4
$C700: B0 B8        BCS $C6BA
$C702: BB          .byte $BB
$C703: CE CC C6     DEC $C6CC      ; -> $C6CC
$C706: BB          .byte $BB
$C707: B9 FB C6     LDA $C6FB,Y
$C70A: E5 20        SBC $20
$C70C: 20 1D C7     JSR $C71D      ; -> $C71D
$C70F: 25 C7        AND $C7
$C711: 2D C7 35     AND $35C7
$C714: C7          .byte $C7
$C715: 3D C7 45     AND $45C7,X
$C718: C7          .byte $C7
$C719: 4D C7 55     EOR $55C7
$C71C: C7          .byte $C7
$C71D: CE C4 D7     DEC $D7C4      ; -> $D7C4
$C720: D6 B1        DEC $B1,X
$C722: E0 BC        CPX #BC
$C724: AD D6 B8     LDA $B8D6      ; -> $B8D6
$C727: B7          .byte $B7
$C728: A8           TAY
$C729: D1 B5        CMP ($B5),Y
$C72B: C1 B7        CMP ($B7,X)
$C72D: D2          .byte $D2
$C72E: F4          .byte $F4
$C72F: C0 D6        CPY #D6
$C731: B0 E5        BCS $C718
$C733: 20 20 C1     JSR $C120      ; -> $C120
$C736: F4          .byte $F4
$C737: D1 D4        CMP ($D4),Y
$C739: B0 E5        BCS $C720
$C73B: 20 20 C8     JSR $C820      ; -> $C820
$C73E: D5 C0        CMP $C0,X
$C740: FA          .byte $FA
$C741: 20 20 20     JSR $2020
$C744: 20 D2 F4     JSR $F4D2      ; -> $F4D2
$C747: C0 D6        CPY #D6
$C749: D0 C0        BNE $C70B
$C74B: C9 CD        CMP #CD
$C74D: BD DA BC     LDA $BCDA,X
$C750: D9 C8 D5     CMP $D5C8,Y
$C753: 20 20 B5     JSR $B520      ; -> $B520
$C756: E7          .byte $E7
$C757: BB          .byte $BB
$C758: B0 C7        BCS $C721
$C75A: F8           SED
$C75B: BA           TSX
$C75C: C5 AD        CMP $AD
$C75E: 39 05 8D     AND $8D05,Y
$C761: 03          .byte $03
$C762: 02          .byte $02
$C763: 8D 07 02     STA $0207
$C766: AD 3A 05     LDA $053A
$C769: 8D 00 02     STA $0200
$C76C: 18           CLC
$C76D: 69 08        ADC #08
$C76F: 8D 04 02     STA $0204
$C772: E6 0B        INC $0B
$C774: A5 0B        LDA $0B
$C776: C9 05        CMP #05
$C778: 90 42        BCC $C7BC
$C77A: A9 00        LDA #00
$C77C: 85 0B        STA $0B
$C77E: A5 07        LDA $07
$C780: 85 0A        STA $0A
$C782: A5 08        LDA $08
$C784: 85 07        STA $07
$C786: A5 09        LDA $09
$C788: 85 08        STA $08
$C78A: A5 0A        LDA $0A
$C78C: 85 09        STA $09
$C78E: AD 02 20     LDA $2002      ; -> PPU_STAT
$C791: A9 3F        LDA #3F
$C793: 8D 06 20     STA $2006      ; -> PPU_ADDR
$C796: A9 11        LDA #11
$C798: 8D 06 20     STA $2006      ; -> PPU_ADDR
$C79B: A5 07        LDA $07
$C79D: 8D 07 20     STA $2007      ; -> PPU_DATA
$C7A0: A5 08        LDA $08
$C7A2: 8D 07 20     STA $2007      ; -> PPU_DATA
$C7A5: A5 09        LDA $09
$C7A7: 8D 07 20     STA $2007      ; -> PPU_DATA
$C7AA: AD 04 01     LDA $0104
$C7AD: 8D 05 20     STA $2005      ; -> PPU_SCROLL
$C7B0: AD 05 01     LDA $0105
$C7B3: 8D 05 20     STA $2005      ; -> PPU_SCROLL
$C7B6: AD 02 01     LDA $0102
$C7B9: 8D 00 20     STA $2000      ; -> PPU_CTRL
$C7BC: 60           RTS
$C7BD: 20 79 B1     JSR $B179      ; -> $B179
$C7C0: 20 94 A4     JSR $A494      ; -> $A494
$C7C3: 20 09 CB     JSR $CB09      ; -> $CB09
$C7C6: A2 00        LDX #00
$C7C8: BD 3F C8     LDA $C83F,X
$C7CB: 8D 09 03     STA $0309
$C7CE: BD 42 C8     LDA $C842,X
$C7D1: 8D 0C 01     STA $010C
$C7D4: BD 45 C8     LDA $C845,X
$C7D7: 8D 0D 01     STA $010D
$C7DA: 8A           TXA
$C7DB: 0A           ASL
$C7DC: A8           TAY
$C7DD: B9 4E C8     LDA $C84E,Y
$C7E0: 85 C2        STA $C2
$C7E2: B9 4F C8     LDA $C84F,Y
$C7E5: 85 C3        STA $C3
$C7E7: A9 28        LDA #28
$C7E9: 8D 00 01     STA $0100
$C7EC: A9 00        LDA #00
$C7EE: 8D 01 01     STA $0101
$C7F1: A5 C0        LDA $C0
$C7F3: 85 C1        STA $C1
$C7F5: 8A           TXA
$C7F6: 48           PHA
$C7F7: 20 21 06     JSR $0621
$C7FA: 68           PLA
$C7FB: AA           TAX
$C7FC: E8           INX
$C7FD: E0 03        CPX #03
$C7FF: 90 C7        BCC $C7C8
$C801: A2 00        LDX #00
$C803: BD 48 C8     LDA $C848,X
$C806: 8D 08 01     STA $0108
$C809: BD 4B C8     LDA $C84B,X
$C80C: 8D 09 01     STA $0109
$C80F: BD 42 C8     LDA $C842,X
$C812: 8D 0C 01     STA $010C
$C815: BD 3F C8     LDA $C83F,X
$C818: 8D 0E 01     STA $010E
$C81B: A9 3B        LDA #3B
$C81D: 8D 00 01     STA $0100
$C820: A9 00        LDA #00
$C822: 8D 01 01     STA $0101
$C825: A9 5A        LDA #5A
$C827: 8D 10 01     STA $0110
$C82A: 8A           TXA
$C82B: 48           PHA
$C82C: 20 21 06     JSR $0621
$C82F: 68           PLA
$C830: AA           TAX
$C831: E8           INX
$C832: E0 03        CPX #03
$C834: 90 CD        BCC $C803
$C836: A2 01        LDX #01
$C838: 20 2C 80     JSR $802C      ; -> $802C
$C83B: 20 94 A4     JSR $A494      ; -> $A494
$C83E: 60           RTS
$C83F: 04          .byte $04
$C840: 0B          .byte $0B
$C841: 04          .byte $04
$C842: 8C 94 AA     STY $AA94      ; -> $AA94
$C845: 31 20        AND ($20),Y
$C847: 20 0A 0F     JSR $0F0A
$C84A: 12          .byte $12
$C84B: 0A           ASL
$C84C: 0E 11 54     ASL $5411
$C84F: C8           INY
$C850: 58           CLI
$C851: C8           INY
$C852: 63          .byte $63
$C853: C8           INY
$C854: B4 ED        LDY $ED,X
$C856: CE F3 B3     DEC $B3F3      ; -> $B3F3
$C859: CC D0 F2     CPY $F2D0      ; -> $F2D0
$C85C: C3          .byte $C3
$C85D: FB          .byte $FB
$C85E: B4 ED        LDY $ED,X
$C860: CE F3 2E     DEC $2EF3
$C863: C8           INY
$C864: B7          .byte $B7
$C865: B6 A8        LDX $A8,Y
$C867: 20 94 A4     JSR $A494      ; -> $A494
$C86A: 20 27 C9     JSR $C927      ; -> $C927
$C86D: A2 00        LDX #00
$C86F: BD E6 C8     LDA $C8E6,X
$C872: 8D 09 03     STA $0309
$C875: BD EB C8     LDA $C8EB,X
$C878: 8D 0C 01     STA $010C
$C87B: BD F0 C8     LDA $C8F0,X
$C87E: 8D 0D 01     STA $010D
$C881: 8A           TXA
$C882: 0A           ASL
$C883: A8           TAY
$C884: B9 FF C8     LDA $C8FF,Y
$C887: 85 C2        STA $C2
$C889: B9 00 C9     LDA $C900,Y
$C88C: 85 C3        STA $C3
$C88E: A9 28        LDA #28
$C890: 8D 00 01     STA $0100
$C893: A9 00        LDA #00
$C895: 8D 01 01     STA $0101
$C898: A5 C0        LDA $C0
$C89A: 85 C1        STA $C1
$C89C: 8A           TXA
$C89D: 48           PHA
$C89E: 20 21 06     JSR $0621
$C8A1: 68           PLA
$C8A2: AA           TAX
$C8A3: E8           INX
$C8A4: E0 05        CPX #05
$C8A6: 90 C7        BCC $C86F
$C8A8: A2 00        LDX #00
$C8AA: BD F5 C8     LDA $C8F5,X
$C8AD: 8D 08 01     STA $0108
$C8B0: BD FA C8     LDA $C8FA,X
$C8B3: 8D 09 01     STA $0109
$C8B6: BD EB C8     LDA $C8EB,X
$C8B9: 8D 0C 01     STA $010C
$C8BC: BD E6 C8     LDA $C8E6,X
$C8BF: 8D 0E 01     STA $010E
$C8C2: A9 3B        LDA #3B
$C8C4: 8D 00 01     STA $0100
$C8C7: A9 00        LDA #00
$C8C9: 8D 01 01     STA $0101
$C8CC: A9 5A        LDA #5A
$C8CE: 8D 10 01     STA $0110
$C8D1: 8A           TXA
$C8D2: 48           PHA
$C8D3: 20 21 06     JSR $0621
$C8D6: 68           PLA
$C8D7: AA           TAX
$C8D8: E8           INX
$C8D9: E0 05        CPX #05
$C8DB: 90 CD        BCC $C8AA
$C8DD: A2 01        LDX #01
$C8DF: 20 2C 80     JSR $802C      ; -> $802C
$C8E2: 20 94 A4     JSR $A494      ; -> $A494
$C8E5: 60           RTS
$C8E6: 04          .byte $04
$C8E7: 0D 05 04     ORA $0405
$C8EA: 04          .byte $04
$C8EB: 93          .byte $93
$C8EC: 9B          .byte $9B
$C8ED: B5 BF        LDA $BF,X
$C8EF: C7          .byte $C7
$C8F0: 31 20        AND ($20),Y
$C8F2: 20 20 20     JSR $2020
$C8F5: 0A           ASL
$C8F6: 0C          .byte $0C
$C8F7: 0C          .byte $0C
$C8F8: 0E 17 0A     ASL $0A17
$C8FB: 0D 10 14     ORA $1410
$C8FE: 14          .byte $14
$C8FF: 09 C9        ORA #C9
$C901: 0D C9 1A     ORA $1AC9
$C904: C9 1F        CMP #1F
$C906: C9 23        CMP #23
$C908: C9 D4        CMP #D4
$C90A: CB          .byte $CB
$C90B: D0 D0        BNE $C8DD
$C90D: C7          .byte $C7
$C90E: EB          .byte $EB
$C90F: CA           DEX
$C910: E4 C8        CPX $C8
$C912: EB          .byte $EB
$C913: B3          .byte $B3
$C914: CC D0 F2     CPY $F2D0      ; -> $F2D0
$C917: C3          .byte $C3
$C918: FB          .byte $FB
$C919: 2E B4 F2     ROL $F2B4      ; -> $F2B4
$C91C: BF          .byte $BF
$C91D: AA           TAX
$C91E: 3A          .byte $3A
$C91F: C8           INY
$C920: B7          .byte $B7
$C921: B6 A8        LDX $A8,Y
$C923: C8           INY
$C924: A1 CF        LDA ($CF,X)
$C926: FB          .byte $FB
$C927: A9 6B        LDA #6B
$C929: 85 C2        STA $C2
$C92B: A9 C9        LDA #C9
$C92D: 85 C3        STA $C3
$C92F: A9 70        LDA #70
$C931: 8D 0C 01     STA $010C
$C934: A9 08        LDA #08
$C936: 8D 08 01     STA $0108
$C939: A9 08        LDA #08
$C93B: 8D 09 01     STA $0109
$C93E: A9 D1        LDA #D1
$C940: 8D 00 01     STA $0100
$C943: A9 80        LDA #80
$C945: 8D 12 01     STA $0112
$C948: A9 00        LDA #00
$C94A: 8D 01 01     STA $0101
$C94D: 8D 11 01     STA $0111
$C950: 8D 10 01     STA $0110
$C953: A5 C0        LDA $C0
$C955: 85 C1        STA $C1
$C957: A9 C0        LDA #C0
$C959: 85 CF        STA $CF
$C95B: A9 07        LDA #07
$C95D: 85 D0        STA $D0
$C95F: 20 21 06     JSR $0621
$C962: A9 18        LDA #18
$C964: 8D 00 01     STA $0100
$C967: 20 21 06     JSR $0621
$C96A: 60           RTS
$C96B: 18           CLC
$C96C: 10 21        BPL $C98F
$C96E: 04          .byte $04
$C96F: C6 00        DEC $00
$C971: DE 00 8E     DEC $8E00,X
$C974: 01 FF        ORA ($FF,X)
$C976: 00           BRK
$C977: DF          .byte $DF
$C978: FB          .byte $FB
$C979: FC          .byte $FC
$C97A: 1F          .byte $1F
$C97B: F8           SED
$C97C: 80          .byte $80
$C97D: 03          .byte $03
$C97E: 04          .byte $04
$C97F: 5F          .byte $5F
$C980: FA          .byte $FA
$C981: 9F          .byte $9F
$C982: FE 7E 7F     INC $7F7E,X
$C985: C0 A0        CPY #A0
$C987: 24 50        BIT $50
$C989: D3          .byte $D3
$C98A: F8           SED
$C98B: FB          .byte $FB
$C98C: FA          .byte $FA
$C98D: 60           RTS
$C98E: 21 50        AND ($50,X)
$C990: D3          .byte $D3
$C991: 00           BRK
$C992: FF          .byte $FF
$C993: 00           BRK
$C994: 60           RTS
$C995: 25 50        AND $50
$C997: D3          .byte $D3
$C998: 1F          .byte $1F
$C999: DF          .byte $DF
$C99A: 5F          .byte $5F
$C99B: 84 8B        STY $8B
$C99D: D1 FF        CMP ($FF),Y
$C99F: 77          .byte $77
$C9A0: D1 00        CMP ($00),Y
$C9A2: 2F          .byte $2F
$C9A3: D6 6F        DEC $6F,X
$C9A5: 77          .byte $77
$C9A6: 7B          .byte $7B
$C9A7: 7D 7E FE     ADC $FE7E,X
$C9AA: 81 2D        STA ($2D,X)
$C9AC: D5 F6        CMP $F6,X
$C9AE: EE DE BE     INC $BEDE      ; -> $BEDE
$C9B1: 7E 8C 8A     ROR $8A8C,X
$C9B4: 77          .byte $77
$C9B5: D6 00        DEC $00,X
$C9B7: 7E 7D 7B     ROR $7B7D,X
$C9BA: 77          .byte $77
$C9BB: 6F          .byte $6F
$C9BC: 2F          .byte $2F
$C9BD: 91 D5        STA ($D5),Y
$C9BF: 7E BE DE     ROR $DEBE,X
$C9C2: EE F6 2D     INC $2DF6
$C9C5: D1 00        CMP ($00),Y
$C9C7: 84 D1        STY $D1
$C9C9: FA          .byte $FA
$C9CA: 73          .byte $73
$C9CB: D1 FF        CMP ($FF),Y
$C9CD: 81 70        STA ($70,X)
$C9CF: D1 9F        CMP ($9F),Y
$C9D1: 75 D1        ADC $D1,X
$C9D3: 5F          .byte $5F
$C9D4: 72          .byte $72
$C9D5: 84 83        STY $83
$C9D7: 81 80        STA ($80,X)
$C9D9: 85 82        STA $82
$C9DB: 81 70        STA ($70,X)
$C9DD: D1 F8        CMP ($F8),Y
$C9DF: 81 70        STA ($70,X)
$C9E1: 81 D1        STA ($D1,X)
$C9E3: 01 70        ORA ($70,X)
$C9E5: D1 00        CMP ($00),Y
$C9E7: 88           DEY
$C9E8: 86 80        STX $80
$C9EA: 81 48        STA ($48,X)
$C9EC: 41 46        EOR ($46,X)
$C9EE: 80          .byte $80
$C9EF: 81 40        STA ($40,X)
$C9F1: 51 D1        EOR ($D1),Y
$C9F3: 07          .byte $07
$C9F4: 29 50        AND #50
$C9F6: D1 F8        CMP ($F8),Y
$C9F8: 23          .byte $23
$C9F9: 51 D1        EOR ($D1),Y
$C9FB: FF          .byte $FF
$C9FC: 21 50        AND ($50,X)
$C9FE: D1 00        CMP ($00),Y
$CA00: 20 51 D1     JSR $D151      ; -> $D151
$CA03: C0 21        CPY #21
$CA05: 50 D1        BVC $C9D8
$CA07: 1F          .byte $1F
$CA08: 22          .byte $22
$CA09: 89          .byte $89
$CA0A: 83          .byte $83
$CA0B: 81 82        STA ($82,X)
$CA0D: 29 61        AND #61
$CA0F: 23          .byte $23
$CA10: D1 F8        CMP ($F8),Y
$CA12: 50 81        BVC $C995
$CA14: 20 D1 00     JSR $00D1
$CA17: 50 81        BVC $C99A
$CA19: 22          .byte $22
$CA1A: D1 1F        CMP ($1F),Y
$CA1C: 50 24        BVC $CA42
$CA1E: D1 F8        CMP ($F8),Y
$CA20: 50 23        BVC $CA45
$CA22: D1 F8        CMP ($F8),Y
$CA24: 50 31        BVC $CA57
$CA26: 70 D1        BVS $C9F9
$CA28: 00           BRK
$CA29: 50 35        BVC $CA60
$CA2B: 50 22        BVC $CA4F
$CA2D: D1 1F        CMP ($1F),Y
$CA2F: 50 00        BVC $CA31
$CA31: C0 F0        CPY #F0
$CA33: F0 F0        BEQ $CA25
$CA35: F0 00        BEQ $CA37
$CA37: 00           BRK
$CA38: 00           BRK
$CA39: 00           BRK
$CA3A: 00           BRK
$CA3B: 00           BRK
$CA3C: 00           BRK
$CA3D: 00           BRK
$CA3E: 00           BRK
$CA3F: 00           BRK
$CA40: 00           BRK
$CA41: 00           BRK
$CA42: 00           BRK
$CA43: 00           BRK
$CA44: 00           BRK
$CA45: 00           BRK
$CA46: 00           BRK
$CA47: 00           BRK
$CA48: 00           BRK
$CA49: 0E 00 02     ASL $0200
$CA4C: 0B          .byte $0B
$CA4D: 14          .byte $14
$CA4E: 20 18 1D     JSR $1D18
$CA51: 0D 0F 16     ORA $160F
$CA54: 11 1A        ORA ($1A),Y
$CA56: 1B          .byte $1B
$CA57: 04          .byte $04
$CA58: 07          .byte $07
$CA59: C1 C1        CMP ($C1,X)
$CA5B: F3          .byte $F3
$CA5C: 00           BRK
$CA5D: C2          .byte $C2
$CA5E: 72          .byte $72
$CA5F: D1 03        CMP ($03),Y
$CA61: 21 D1        AND ($D1,X)
$CA63: 04          .byte $04
$CA64: C1 61        CMP ($61,X)
$CA66: F3          .byte $F3
$CA67: 05 21        ORA $21
$CA69: D1 04        CMP ($04),Y
$CA6B: C1 61        CMP ($61,X)
$CA6D: D3          .byte $D3
$CA6E: 08           PHP
$CA6F: 09 07        ORA #07
$CA71: 21 D1        AND ($D1,X)
$CA73: 0A           ASL
$CA74: C3          .byte $C3
$CA75: 83          .byte $83
$CA76: D1 0C        CMP ($0C),Y
$CA78: 21 D1        AND ($D1,X)
$CA7A: 0D C0 80     ORA $80C0      ; -> $80C0
$CA7D: D1 0F        CMP ($0F),Y
$CA7F: 21 D1        AND ($D1,X)
$CA81: 0D C0 80     ORA $80C0      ; -> $80C0
$CA84: D1 0F        CMP ($0F),Y
$CA86: 21 D1        AND ($D1,X)
$CA88: 0D 70 D1     ORA $D170      ; -> $D170
$CA8B: 10 9B        BPL $CA28
$CA8D: D1 12        CMP ($12),Y
$CA8F: 20 D1 0F     JSR $0FD1
$CA92: 21 D1        AND ($D1,X)
$CA94: 0D 70 D1     ORA $D170      ; -> $D170
$CA97: 13          .byte $13
$CA98: A4 20        LDY $20
$CA9A: D1 0F        CMP ($0F),Y
$CA9C: 21 D1        AND ($D1,X)
$CA9E: 0D 70 D1     ORA $D170      ; -> $D170
$CAA1: 13          .byte $13
$CAA2: A4 20        LDY $20
$CAA4: D1 0F        CMP ($0F),Y
$CAA6: 21 D1        AND ($D1,X)
$CAA8: 0D 70 D1     ORA $D170      ; -> $D170
$CAAB: 15 AA        ORA $AA,X
$CAAD: 20 D1 0F     JSR $0FD1
$CAB0: 21 D1        AND ($D1,X)
$CAB2: 0D 20 D1     ORA $D120      ; -> $D120
$CAB5: 17          .byte $17
$CAB6: 66 D3        ROR $D3
$CAB8: 19 0E 17     ORA $170E,Y
$CABB: 66 D3        ROR $D3
$CABD: 19 0E 0F     ORA $0F0E,Y
$CAC0: 21 D1        AND ($D1,X)
$CAC2: 0D 20 D1     ORA $D120      ; -> $D120
$CAC5: 1A          .byte $1A
$CAC6: 60           RTS
$CAC7: D3          .byte $D3
$CAC8: 1B          .byte $1B
$CAC9: 0E 1A 60     ASL $601A
$CACC: D3          .byte $D3
$CACD: 1B          .byte $1B
$CACE: 0E 0F 21     ASL $210F
$CAD1: D1 0D        CMP ($0D),Y
$CAD3: 20 D1 1A     JSR $1AD1
$CAD6: 60           RTS
$CAD7: D3          .byte $D3
$CAD8: 1B          .byte $1B
$CAD9: 0E 1A 60     ASL $601A
$CADC: D3          .byte $D3
$CADD: 1B          .byte $1B
$CADE: 0E 0F 21     ASL $210F
$CAE1: D1 0D        CMP ($0D),Y
$CAE3: 20 D1 1C     JSR $1CD1
$CAE6: 67          .byte $67
$CAE7: D3          .byte $D3
$CAE8: 1E 0E 1C     ASL $1C0E,X
$CAEB: 67          .byte $67
$CAEC: D3          .byte $D3
$CAED: 1E 0E 0F     ASL $0F0E,X
$CAF0: 21 D1        AND ($D1,X)
$CAF2: 1F          .byte $1F
$CAF3: C5 85        CMP $85
$CAF5: D2          .byte $D2
$CAF6: 21 00        AND ($00,X)
$CAF8: 00           BRK
$CAF9: 0D 30 10     ORA $1030
$CAFC: 0C          .byte $0C
$CAFD: 0D 0C 38     ORA $380C
$CB00: 16 0D        ASL $0D,X
$CB02: 30 38        BMI $CB3C
$CB04: 0C          .byte $0C
$CB05: 0D 30 11     ORA $1130
$CB08: 02          .byte $02
$CB09: A9 4D        LDA #4D
$CB0B: 85 C2        STA $C2
$CB0D: A9 CB        LDA #CB
$CB0F: 85 C3        STA $C3
$CB11: A9 70        LDA #70
$CB13: 8D 0C 01     STA $010C
$CB16: A9 08        LDA #08
$CB18: 8D 08 01     STA $0108
$CB1B: A9 08        LDA #08
$CB1D: 8D 09 01     STA $0109
$CB20: A9 D1        LDA #D1
$CB22: 8D 00 01     STA $0100
$CB25: A9 80        LDA #80
$CB27: 8D 12 01     STA $0112
$CB2A: A9 00        LDA #00
$CB2C: 8D 01 01     STA $0101
$CB2F: 8D 11 01     STA $0111
$CB32: 8D 10 01     STA $0110
$CB35: A5 C0        LDA $C0
$CB37: 85 C1        STA $C1
$CB39: A9 C0        LDA #C0
$CB3B: 85 CF        STA $CF
$CB3D: A9 07        LDA #07
$CB3F: 85 D0        STA $D0
$CB41: 20 21 06     JSR $0621
$CB44: A9 18        LDA #18
$CB46: 8D 00 01     STA $0100
$CB49: 20 21 06     JSR $0621
$CB4C: 60           RTS
$CB4D: 18           CLC
$CB4E: 0C          .byte $0C
$CB4F: 1A          .byte $1A
$CB50: 04          .byte $04
$CB51: AA           TAX
$CB52: 00           BRK
$CB53: BC 00 38     LDY $3800,X
$CB56: 01 FF        ORA ($FF,X)
$CB58: 00           BRK
$CB59: FC          .byte $FC
$CB5A: 1F          .byte $1F
$CB5B: DF          .byte $DF
$CB5C: FB          .byte $FB
$CB5D: FE 7F 5F     INC $5F7F,X
$CB60: 9F          .byte $9F
$CB61: FA          .byte $FA
$CB62: 01 F8        ORA ($F8,X)
$CB64: 0F          .byte $0F
$CB65: 3F          .byte $3F
$CB66: E0 C0        CPX #C0
$CB68: A0 22        LDY #22
$CB6A: 50 D3        BVC $CB3F
$CB6C: F8           SED
$CB6D: FB          .byte $FB
$CB6E: FA          .byte $FA
$CB6F: 60           RTS
$CB70: 21 50        AND ($50,X)
$CB72: D3          .byte $D3
$CB73: 00           BRK
$CB74: FF          .byte $FF
$CB75: 00           BRK
$CB76: 50 D3        BVC $CB4B
$CB78: DF          .byte $DF
$CB79: 1F          .byte $1F
$CB7A: 9F          .byte $9F
$CB7B: 50 D3        BVC $CB50
$CB7D: 1F          .byte $1F
$CB7E: DF          .byte $DF
$CB7F: 5F          .byte $5F
$CB80: 82          .byte $82
$CB81: 8A           TXA
$CB82: 89          .byte $89
$CB83: 88           DEY
$CB84: 32          .byte $32
$CB85: D1 FD        CMP ($FD),Y
$CB87: 42          .byte $42
$CB88: 4A           LSR
$CB89: 45 31        EOR $31
$CB8B: D1 FF        CMP ($FF),Y
$CB8D: 81 40        STA ($40,X)
$CB8F: 49 43        EOR #43
$CB91: 48           PHA
$CB92: 44          .byte $44
$CB93: 82          .byte $82
$CB94: 85 81        STA $81
$CB96: 80          .byte $80
$CB97: 83          .byte $83
$CB98: 84 DA        STY $DA
$CB9A: 0F          .byte $0F
$CB9B: 3F          .byte $3F
$CB9C: 7F          .byte $7F
$CB9D: 67          .byte $67
$CB9E: E3          .byte $E3
$CB9F: F1 F8        SBC ($F8),Y
$CBA1: FC          .byte $FC
$CBA2: 0F          .byte $0F
$CBA3: 3F          .byte $3F
$CBA4: 27          .byte $27
$CBA5: 40           RTI
$CBA6: DA          .byte $DA
$CBA7: E0 F8        CPX #F8
$CBA9: FC          .byte $FC
$CBAA: CC 8E 1E     CPY $1E8E
$CBAD: 3E 7E E0     ROL $E07E,X
$CBB0: F8           SED
$CBB1: 22          .byte $22
$CBB2: 46 D8        LSR $D8
$CBB4: FC          .byte $FC
$CBB5: F8           SED
$CBB6: F1 E3        SBC ($E3),Y
$CBB8: 67          .byte $67
$CBB9: 7F          .byte $7F
$CBBA: 3F          .byte $3F
$CBBB: 0F          .byte $0F
$CBBC: 40           RTI
$CBBD: 27          .byte $27
$CBBE: DA          .byte $DA
$CBBF: 3F          .byte $3F
$CBC0: 0F          .byte $0F
$CBC1: 7E 3E 1E     ROR $1E3E,X
$CBC4: 8E CC FC     STX $FCCC      ; -> $FCCC
$CBC7: F8           SED
$CBC8: E0 46        CPX #46
$CBCA: 22          .byte $22
$CBCB: D2          .byte $D2
$CBCC: F8           SED
$CBCD: E0 71        CPX #71
$CBCF: D1 01        CMP ($01),Y
$CBD1: 70 D1        BVS $CBA4
$CBD3: FE 71 80     INC $8071,X
$CBD6: 91 70        STA ($70),Y
$CBD8: D1 7F        CMP ($7F),Y
$CBDA: 8B          .byte $8B
$CBDB: 86 81        STX $81
$CBDD: 87          .byte $87
$CBDE: 82          .byte $82
$CBDF: 75 D1        ADC $D1,X
$CBE1: F8           SED
$CBE2: 81 70        STA ($70,X)
$CBE4: D2          .byte $D2
$CBE5: 00           BRK
$CBE6: 01 71        ORA ($71,X)
$CBE8: D1 FE        CMP ($FE),Y
$CBEA: 60           RTS
$CBEB: A1 60        LDA ($60,X)
$CBED: 91 D1        STA ($D1),Y
$CBEF: 7F          .byte $7F
$CBF0: 60           RTS
$CBF1: D1 00        CMP ($00),Y
$CBF3: 83          .byte $83
$CBF4: 74          .byte $74
$CBF5: 13          .byte $13
$CBF6: 00           BRK
$CBF7: C0 F0        CPY #F0
$CBF9: F0 F0        BEQ $CBEB
$CBFB: F0 30        BEQ $CC2D
$CBFD: 00           BRK
$CBFE: 10 00        BPL $CC00
$CC00: 00           BRK
$CC01: 00           BRK
$CC02: 00           BRK
$CC03: 00           BRK
$CC04: 00           BRK
$CC05: 00           BRK
$CC06: 00           BRK
$CC07: 00           BRK
$CC08: 00           BRK
$CC09: 0A           ASL
$CC0A: 00           BRK
$CC0B: 02          .byte $02
$CC0C: 07          .byte $07
$CC0D: 16 09        ASL $09,X
$CC0F: 0B          .byte $0B
$CC10: 11 18        ORA ($18),Y
$CC12: 04          .byte $04
$CC13: 05 13        ORA $13
$CC15: 14          .byte $14
$CC16: 01 03        ORA ($03,X)
$CC18: 06 C1        ASL $C1
$CC1A: C1 F3        CMP ($F3,X)
$CC1C: 00           BRK
$CC1D: C2          .byte $C2
$CC1E: 72          .byte $72
$CC1F: D1 03        CMP ($03),Y
$CC21: 21 D1        AND ($D1,X)
$CC23: 04          .byte $04
$CC24: C1 81        CMP ($81,X)
$CC26: D1 05        CMP ($05),Y
$CC28: 21 D1        AND ($D1,X)
$CC2A: 04          .byte $04
$CC2B: C1 81        CMP ($81,X)
$CC2D: D1 05        CMP ($05),Y
$CC2F: 21 D1        AND ($D1,X)
$CC31: 06 C3        ASL $C3
$CC33: 83          .byte $83
$CC34: D1 08        CMP ($08),Y
$CC36: 21 D1        AND ($D1,X)
$CC38: 09 C0        ORA #C0
$CC3A: 80          .byte $80
$CC3B: D1 0B        CMP ($0B),Y
$CC3D: 21 D1        AND ($D1,X)
$CC3F: 09 20        ORA #20
$CC41: D2          .byte $D2
$CC42: 0C          .byte $0C
$CC43: 0D C0 40     ORA $40C0
$CC46: D1 0B        CMP ($0B),Y
$CC48: 21 D1        AND ($D1,X)
$CC4A: 09 20        ORA #20
$CC4C: D2          .byte $D2
$CC4D: 0E 0F C0     ASL $C00F      ; -> $C00F
$CC50: 40           RTI
$CC51: D1 0B        CMP ($0B),Y
$CC53: 21 D1        AND ($D1,X)
$CC55: 09 60        ORA #60
$CC57: D1 10        CMP ($10),Y
$CC59: 67          .byte $67
$CC5A: D1 12        CMP ($12),Y
$CC5C: 60           RTS
$CC5D: D1 0B        CMP ($0B),Y
$CC5F: 21 D1        AND ($D1,X)
$CC61: 09 60        ORA #60
$CC63: D1 13        CMP ($13),Y
$CC65: 60           RTS
$CC66: D1 14        CMP ($14),Y
$CC68: 60           RTS
$CC69: D1 0B        CMP ($0B),Y
$CC6B: 21 D1        AND ($D1,X)
$CC6D: 09 60        ORA #60
$CC6F: D1 13        CMP ($13),Y
$CC71: 60           RTS
$CC72: D1 14        CMP ($14),Y
$CC74: 60           RTS
$CC75: D1 0B        CMP ($0B),Y
$CC77: 21 D1        AND ($D1,X)
$CC79: 15 64        ORA $64,X
$CC7B: D1 17        CMP ($17),Y
$CC7D: 68           PLA
$CC7E: D1 19        CMP ($19),Y
$CC80: 64          .byte $64
$CC81: D2          .byte $D2
$CC82: 1A          .byte $1A
$CC83: 00           BRK
$CC84: 00           BRK
$CC85: 0D 30 10     ORA $1030
$CC88: 0C          .byte $0C
$CC89: 0D 0C 38     ORA $380C
$CC8C: 16 0D        ASL $0D,X
$CC8E: 30 38        BMI $CCC8
$CC90: 0C          .byte $0C
$CC91: 0D 30 11     ORA $1130
$CC94: 02          .byte $02
$CC95: 85 01        STA $01
$CC97: A9 01        LDA #01
$CC99: 85 C2        STA $C2
$CC9B: A9 00        LDA #00
$CC9D: 85 C3        STA $C3
$CC9F: A5 12        LDA $12
$CCA1: 0A           ASL
$CCA2: 18           CLC
$CCA3: 69 CF        ADC #CF
$CCA5: 8D 0C 01     STA $010C
$CCA8: 48           PHA
$CCA9: A9 28        LDA #28
$CCAB: 8D 00 01     STA $0100
$CCAE: A9 00        LDA #00
$CCB0: 8D 01 01     STA $0101
$CCB3: A9 10        LDA #10
$CCB5: 8D 0D 01     STA $010D
$CCB8: A9 01        LDA #01
$CCBA: 8D 09 03     STA $0309
$CCBD: 20 21 06     JSR $0621
$CCC0: A5 12        LDA $12
$CCC2: 18           CLC
$CCC3: 69 12        ADC #12
$CCC5: 8D 08 01     STA $0108
$CCC8: A9 10        LDA #10
$CCCA: 8D 09 01     STA $0109
$CCCD: A9 3B        LDA #3B
$CCCF: 8D 00 01     STA $0100
$CCD2: A9 00        LDA #00
$CCD4: 8D 01 01     STA $0101
$CCD7: A9 5A        LDA #5A
$CCD9: 8D 10 01     STA $0110
$CCDC: 68           PLA
$CCDD: 8D 0C 01     STA $010C
$CCE0: A9 01        LDA #01
$CCE2: 8D 0E 01     STA $010E
$CCE5: 20 21 06     JSR $0621
$CCE8: 60           RTS
$CCE9: A9 CA        LDA #CA
$CCEB: 8D 00 01     STA $0100
$CCEE: A9 01        LDA #01
$CCF0: 8D 01 01     STA $0101
$CCF3: A5 C0        LDA $C0
$CCF5: 85 C1        STA $C1
$CCF7: A9 2D        LDA #2D
$CCF9: 85 C2        STA $C2
$CCFB: A9 CD        LDA #CD
$CCFD: 85 C3        STA $C3
$CCFF: A9 70        LDA #70
$CD01: 8D 0C 01     STA $010C
$CD04: 20 21 06     JSR $0621
$CD07: A9 80        LDA #80
$CD09: 8D 08 02     STA $0208
$CD0C: 18           CLC
$CD0D: 69 08        ADC #08
$CD0F: 8D 0C 02     STA $020C
$CD12: A9 70        LDA #70
$CD14: 8D 09 02     STA $0209
$CD17: A9 71        LDA #71
$CD19: 8D 0D 02     STA $020D
$CD1C: A9 03        LDA #03
$CD1E: 8D 0A 02     STA $020A
$CD21: 8D 0E 02     STA $020E
$CD24: A9 90        LDA #90
$CD26: 8D 0B 02     STA $020B
$CD29: 8D 0F 02     STA $020F
$CD2C: 60           RTS
$CD2D: 00           BRK
$CD2E: 08           PHP
$CD2F: 3E 00 00     ROL $0000,X
$CD32: 00           BRK
$CD33: 00           BRK
$CD34: 00           BRK
$CD35: 00           BRK
$CD36: 00           BRK
$CD37: 00           BRK
$CD38: 00           BRK
$CD39: 00           BRK
$CD3A: 00           BRK
$CD3B: 00           BRK
$CD3C: 00           BRK
$CD3D: A0 D1        LDY #D1
$CD3F: 3E 51 80     ROL $8051,X
$CD42: 71 D1        ADC ($D1),Y
$CD44: 3E C0 40     ROL $40C0,X
$CD47: 00           BRK
$CD48: A6 12        LDX $12
$CD4A: A9 00        LDA #00
$CD4C: 18           CLC
$CD4D: E0 00        CPX #00
$CD4F: F0 06        BEQ $CD57
$CD51: CA           DEX
$CD52: 18           CLC
$CD53: 69 08        ADC #08
$CD55: 90 F6        BCC $CD4D
$CD57: 18           CLC
$CD58: 69 90        ADC #90
$CD5A: 8D 0B 02     STA $020B
$CD5D: 8D 0F 02     STA $020F
$CD60: 60           RTS
$CD61: AD 39 05     LDA $0539
$CD64: 8D 03 02     STA $0203
$CD67: 8D 07 02     STA $0207
$CD6A: AD 3A 05     LDA $053A
$CD6D: 8D 00 02     STA $0200
$CD70: 18           CLC
$CD71: 69 08        ADC #08
$CD73: 8D 04 02     STA $0204
$CD76: E6 0B        INC $0B
$CD78: A5 0B        LDA $0B
$CD7A: C9 0D        CMP #0D
$CD7C: F0 05        BEQ $CD83
$CD7E: C9 14        CMP #14
$CD80: F0 0A        BEQ $CD8C
$CD82: 60           RTS
$CD83: A9 72        LDA #72
$CD85: 8D 09 02     STA $0209
$CD88: 8D 0D 02     STA $020D
$CD8B: 60           RTS
$CD8C: A9 00        LDA #00
$CD8E: 85 0B        STA $0B
$CD90: A9 70        LDA #70
$CD92: 8D 09 02     STA $0209
$CD95: A9 71        LDA #71
$CD97: 8D 0D 02     STA $020D
$CD9A: 60           RTS
$CD9B: A9 70        LDA #70
$CD9D: 8D 0C 01     STA $010C
$CDA0: A9 08        LDA #08
$CDA2: 8D 08 01     STA $0108
$CDA5: A9 08        LDA #08
$CDA7: 8D 09 01     STA $0109
$CDAA: A9 D1        LDA #D1
$CDAC: 8D 00 01     STA $0100
$CDAF: A9 80        LDA #80
$CDB1: 8D 12 01     STA $0112
$CDB4: A9 00        LDA #00
$CDB6: 8D 01 01     STA $0101
$CDB9: 8D 11 01     STA $0111
$CDBC: 8D 10 01     STA $0110
$CDBF: A5 C0        LDA $C0
$CDC1: 85 C1        STA $C1
$CDC3: A9 DF        LDA #DF
$CDC5: 85 C2        STA $C2
$CDC7: A9 CD        LDA #CD
$CDC9: 85 C3        STA $C3
$CDCB: A9 C0        LDA #C0
$CDCD: 85 CF        STA $CF
$CDCF: A9 07        LDA #07
$CDD1: 85 D0        STA $D0
$CDD3: 20 21 06     JSR $0621
$CDD6: A9 18        LDA #18
$CDD8: 8D 00 01     STA $0100
$CDDB: 20 21 06     JSR $0621
$CDDE: 60           RTS
$CDDF: 16 12        ASL $12,X
$CDE1: 1F          .byte $1F
$CDE2: 04          .byte $04
$CDE3: D0 00        BNE $CDE5
$CDE5: EE 00 A1     INC $A100      ; -> $A100
$CDE8: 01 00        ORA ($00,X)
$CDEA: FF          .byte $FF
$CDEB: BF          .byte $BF
$CDEC: FD FE 3F     SBC $3FFE,X
$CDEF: 80          .byte $80
$CDF0: 02          .byte $02
$CDF1: 7F          .byte $7F
$CDF2: 1F          .byte $1F
$CDF3: F8           SED
$CDF4: FC          .byte $FC
$CDF5: 7E 01 6F     ROR $6F01,X
$CDF8: 77          .byte $77
$CDF9: C1 A1        CMP ($A1,X)
$CDFB: 24 51        BIT $51
$CDFD: D1 FC        CMP ($FC),Y
$CDFF: 23          .byte $23
$CE00: 61 20        ADC ($20,X)
$CE02: 51 D1        EOR ($D1),Y
$CE04: 00           BRK
$CE05: 81 25        STA ($25,X)
$CE07: 51 D1        EOR ($D1),Y
$CE09: 3F          .byte $3F
$CE0A: 22          .byte $22
$CE0B: 84 83        STY $83
$CE0D: 80          .byte $80
$CE0E: 91 76        STA ($76),Y
$CE10: D1 00        CMP ($00),Y
$CE12: 28           PLP
$CE13: D6 6F        DEC $6F,X
$CE15: 77          .byte $77
$CE16: 7B          .byte $7B
$CE17: 7D 7E FF     ADC $FF7E,X
$CE1A: 80          .byte $80
$CE1B: 24 D5        BIT $D5
$CE1D: F6 EE        INC $EE,X
$CE1F: DE BE 7E     DEC $7EBE,X
$CE22: 85 82        STA $82
$CE24: 76 D6        ROR $D6,X
$CE26: 00           BRK
$CE27: 7E 7D 7B     ROR $7B7D,X
$CE2A: 77          .byte $77
$CE2B: 6F          .byte $6F
$CE2C: 28           PLP
$CE2D: 90 D5        BCC $CE04
$CE2F: 7E BE DE     ROR $DEBE,X
$CE32: EE F6 24     INC $24F6
$CE35: 40           RTI
$CE36: 59 D2 FF     EOR $FFD2,Y
$CE39: 80          .byte $80
$CE3A: 62          .byte $62
$CE3B: 30 5A        BMI $CE97
$CE3D: D2          .byte $D2
$CE3E: FF          .byte $FF
$CE3F: 01 63        ORA ($63,X)
$CE41: 80          .byte $80
$CE42: 61 24        ADC ($24,X)
$CE44: 29 60        AND #60
$CE46: 42          .byte $42
$CE47: D4          .byte $D4
$CE48: 80          .byte $80
$CE49: FF          .byte $FF
$CE4A: 00           BRK
$CE4B: FF          .byte $FF
$CE4C: 2A           ROL
$CE4D: 60           RTS
$CE4E: 23          .byte $23
$CE4F: D6 AD        DEC $AD,X
$CE51: FD 01 FF     SBC $FF01,X
$CE54: 00           BRK
$CE55: FF          .byte $FF
$CE56: 80          .byte $80
$CE57: 61 28        ADC ($28,X)
$CE59: 80          .byte $80
$CE5A: 34          .byte $34
$CE5B: D2          .byte $D2
$CE5C: FC          .byte $FC
$CE5D: F8           SED
$CE5E: 31 80        AND ($80),Y
$CE60: E2          .byte $E2
$CE61: 8F          .byte $8F
$CE62: D3          .byte $D3
$CE63: FF          .byte $FF
$CE64: AA           TAX
$CE65: 00           BRK
$CE66: 31 D1        AND ($D1),Y
$CE68: 0A           ASL
$CE69: 70 E2        BVS $CE4D
$CE6B: F5 D3        SBC $D3,X
$CE6D: FF          .byte $FF
$CE6E: AA           TAX
$CE6F: 00           BRK
$CE70: 31 80        AND ($80),Y
$CE72: 38           SEC
$CE73: D2          .byte $D2
$CE74: 3F          .byte $3F
$CE75: 1F          .byte $1F
$CE76: 31 60        AND ($60),Y
$CE78: D2          .byte $D2
$CE79: 03          .byte $03
$CE7A: 02          .byte $02
$CE7B: 61 D2        ADC ($D2,X)
$CE7D: FC          .byte $FC
$CE7E: FD 60 D2     SBC $D260,X
$CE81: FF          .byte $FF
$CE82: 00           BRK
$CE83: 61 D2        ADC ($D2,X)
$CE85: 00           BRK
$CE86: FF          .byte $FF
$CE87: 60           RTS
$CE88: D2          .byte $D2
$CE89: C0 00        CPY #00
$CE8B: 61 D2        ADC ($D2,X)
$CE8D: 3F          .byte $3F
$CE8E: BF          .byte $BF
$CE8F: 87          .byte $87
$CE90: 83          .byte $83
$CE91: 80          .byte $80
$CE92: 82          .byte $82
$CE93: 27          .byte $27
$CE94: 60           RTS
$CE95: D2          .byte $D2
$CE96: FD FC 61     SBC $61FC,X
$CE99: 80          .byte $80
$CE9A: D2          .byte $D2
$CE9B: FF          .byte $FF
$CE9C: 00           BRK
$CE9D: 61 80        ADC ($80,X)
$CE9F: D2          .byte $D2
$CEA0: BF          .byte $BF
$CEA1: 3F          .byte $3F
$CEA2: 61 84        ADC ($84,X)
$CEA4: 73          .byte $73
$CEA5: D1 FC        CMP ($FC),Y
$CEA7: 80          .byte $80
$CEA8: 71 D1        ADC ($D1),Y
$CEAA: 00           BRK
$CEAB: 85 72        STA $72
$CEAD: 15 00        ORA $00,X
$CEAF: C0 F0        CPY #F0
$CEB1: F0 F0        BEQ $CEA3
$CEB3: 30 00        BMI $CEB5
$CEB5: 00           BRK
$CEB6: 00           BRK
$CEB7: 00           BRK
$CEB8: 00           BRK
$CEB9: 00           BRK
$CEBA: 00           BRK
$CEBB: 00           BRK
$CEBC: 00           BRK
$CEBD: 00           BRK
$CEBE: 00           BRK
$CEBF: 00           BRK
$CEC0: 00           BRK
$CEC1: 00           BRK
$CEC2: 00           BRK
$CEC3: 00           BRK
$CEC4: 00           BRK
$CEC5: 00           BRK
$CEC6: 00           BRK
$CEC7: 00           BRK
$CEC8: 00           BRK
$CEC9: 00           BRK
$CECA: 00           BRK
$CECB: 00           BRK
$CECC: 00           BRK
$CECD: 05 00        ORA $00
$CECF: 16 1B        ASL $1B,X
$CED1: 02          .byte $02
$CED2: 1E 04 08     ASL $0804,X
$CED5: 18           CLC
$CED6: 19 15 17     ORA $1715,Y
$CED9: 1A          .byte $1A
$CEDA: 1C          .byte $1C
$CEDB: 01 03        ORA ($03,X)
$CEDD: C1 B1        CMP ($B1,X)
$CEDF: D1 01        CMP ($01),Y
$CEE1: C4 64        CPY $64
$CEE3: D1 03        CMP ($03),Y
$CEE5: 21 D1        AND ($D1,X)
$CEE7: 04          .byte $04
$CEE8: C0 40        CPY #40
$CEEA: F3          .byte $F3
$CEEB: 06 21        ASL $21
$CEED: D1 04        CMP ($04),Y
$CEEF: C0 40        CPY #40
$CEF1: D3          .byte $D3
$CEF2: 09 0A        ORA #0A
$CEF4: 08           PHP
$CEF5: 21 D1        AND ($D1,X)
$CEF7: 04          .byte $04
$CEF8: C0 60        CPY #60
$CEFA: D1 08        CMP ($08),Y
$CEFC: 21 D4        AND ($D4,X)
$CEFE: 04          .byte $04
$CEFF: 05 0B        ORA $0B
$CF01: 0C          .byte $0C
$CF02: C0 30        CPY #30
$CF04: D1 08        CMP ($08),Y
$CF06: 21 D1        AND ($D1,X)
$CF08: 04          .byte $04
$CF09: F4          .byte $F4
$CF0A: 0D C0 20     ORA $20C0
$CF0D: D1 08        CMP ($08),Y
$CF0F: 21 D1        AND ($D1,X)
$CF11: 04          .byte $04
$CF12: F4          .byte $F4
$CF13: 11 C0        ORA ($C0),Y
$CF15: 20 D1 08     JSR $08D1
$CF18: 21 D3        AND ($D3,X)
$CF1A: 04          .byte $04
$CF1B: 05 15        ORA $15
$CF1D: C2          .byte $C2
$CF1E: 22          .byte $22
$CF1F: D3          .byte $D3
$CF20: 17          .byte $17
$CF21: 05 08        ORA $08
$CF23: 21 D3        AND ($D3,X)
$CF25: 04          .byte $04
$CF26: 05 18        ORA $18
$CF28: C0 20        CPY #20
$CF2A: D3          .byte $D3
$CF2B: 19 05 08     ORA $0805,Y
$CF2E: 21 D3        AND ($D3,X)
$CF30: 04          .byte $04
$CF31: 05 18        ORA $18
$CF33: C0 20        CPY #20
$CF35: D3          .byte $D3
$CF36: 19 05 08     ORA $0805,Y
$CF39: 21 D3        AND ($D3,X)
$CF3B: 04          .byte $04
$CF3C: 05 1A        ORA $1A
$CF3E: C3          .byte $C3
$CF3F: 23          .byte $23
$CF40: D3          .byte $D3
$CF41: 1C          .byte $1C
$CF42: 05 08        ORA $08
$CF44: 21 D3        AND ($D3,X)
$CF46: 04          .byte $04
$CF47: 05 15        ORA $15
$CF49: C2          .byte $C2
$CF4A: 22          .byte $22
$CF4B: D3          .byte $D3
$CF4C: 17          .byte $17
$CF4D: 05 08        ORA $08
$CF4F: 21 D3        AND ($D3,X)
$CF51: 04          .byte $04
$CF52: 05 18        ORA $18
$CF54: C0 20        CPY #20
$CF56: D3          .byte $D3
$CF57: 19 05 08     ORA $0805,Y
$CF5A: 21 D3        AND ($D3,X)
$CF5C: 04          .byte $04
$CF5D: 05 18        ORA $18
$CF5F: C0 20        CPY #20
$CF61: D3          .byte $D3
$CF62: 19 05 08     ORA $0805,Y
$CF65: 21 D3        AND ($D3,X)
$CF67: 04          .byte $04
$CF68: 05 1A        ORA $1A
$CF6A: C3          .byte $C3
$CF6B: 23          .byte $23
$CF6C: D3          .byte $D3
$CF6D: 1C          .byte $1C
$CF6E: 05 08        ORA $08
$CF70: 21 D1        AND ($D1,X)
$CF72: 04          .byte $04
$CF73: C0 60        CPY #60
$CF75: D1 08        CMP ($08),Y
$CF77: 21 D1        AND ($D1,X)
$CF79: 1D C5 65     ORA $65C5,X
$CF7C: D2          .byte $D2
$CF7D: 1F          .byte $1F
$CF7E: 00           BRK
$CF7F: 00           BRK
$CF80: 0F          .byte $0F
$CF81: 30 10        BMI $CF93
$CF83: 0C          .byte $0C
$CF84: 0F          .byte $0F
$CF85: 0C          .byte $0C
$CF86: 38           SEC
$CF87: 16 0F        ASL $0F,X
$CF89: 30 38        BMI $CFC3
$CF8B: 0C          .byte $0C
$CF8C: 0F          .byte $0F
$CF8D: 30 11        BMI $CFA0
$CF8F: 02          .byte $02
$CF90: A2 00        LDX #00
$CF92: BD 06 D0     LDA $D006,X
$CF95: 8D 09 03     STA $0309
$CF98: BD 0A D0     LDA $D00A,X
$CF9B: 8D 0C 01     STA $010C
$CF9E: BD 0E D0     LDA $D00E,X
$CFA1: 8D 0D 01     STA $010D
$CFA4: 8A           TXA
$CFA5: 0A           ASL
$CFA6: A8           TAY
$CFA7: B9 1A D0     LDA $D01A,Y
$CFAA: 85 C2        STA $C2
$CFAC: B9 1B D0     LDA $D01B,Y
$CFAF: 85 C3        STA $C3
$CFB1: A9 28        LDA #28
$CFB3: 8D 00 01     STA $0100
$CFB6: A9 00        LDA #00
$CFB8: 8D 01 01     STA $0101
$CFBB: A5 C0        LDA $C0
$CFBD: 85 C1        STA $C1
$CFBF: 8A           TXA
$CFC0: 48           PHA
$CFC1: 20 21 06     JSR $0621
$CFC4: 68           PLA
$CFC5: AA           TAX
$CFC6: E8           INX
$CFC7: E0 04        CPX #04
$CFC9: 90 C7        BCC $CF92
$CFCB: A2 00        LDX #00
$CFCD: BD 12 D0     LDA $D012,X
$CFD0: 8D 08 01     STA $0108
$CFD3: BD 16 D0     LDA $D016,X
$CFD6: 8D 09 01     STA $0109
$CFD9: BD 0A D0     LDA $D00A,X
$CFDC: 8D 0C 01     STA $010C
$CFDF: BD 06 D0     LDA $D006,X
$CFE2: 8D 0E 01     STA $010E
$CFE5: A9 3B        LDA #3B
$CFE7: 8D 00 01     STA $0100
$CFEA: A9 00        LDA #00
$CFEC: 8D 01 01     STA $0101
$CFEF: A9 5A        LDA #5A
$CFF1: 8D 10 01     STA $0110
$CFF4: 8A           TXA
$CFF5: 48           PHA
$CFF6: 20 21 06     JSR $0621
$CFF9: 68           PLA
$CFFA: AA           TAX
$CFFB: E8           INX
$CFFC: E0 04        CPX #04
$CFFE: 90 CD        BCC $CFCD
$D000: A2 01        LDX #01
$D002: 20 2C 80     JSR $802C      ; -> $802C
$D005: 60           RTS
$D006: 0B          .byte $0B
$D007: 07          .byte $07
$D008: 0D 0B 93     ORA $930B      ; -> $930B
$D00B: A9 B7        LDA #B7
$D00D: D1 21        CMP ($21),Y
$D00F: 20 20 20     JSR $2020
$D012: 0A           ASL
$D013: 0E 0D 0D     ASL $0D0D
$D016: 0A           ASL
$D017: 0D 11 15     ORA $1511
$D01A: 22          .byte $22
$D01B: D0 2D        BNE $D04A
$D01D: D0 34        BNE $D053
$D01F: D0 41        BNE $D062
$D021: D0 B9        BNE $CFDC
$D023: D8           CLD
$D024: B1 D5        LDA ($D5),Y
$D026: CF          .byte $CF
$D027: B5 CD        LDA $CD,X
$D029: B3          .byte $B3
$D02A: 20 20 20     JSR $2020
$D02D: C8           INY
$D02E: B7          .byte $B7
$D02F: CA           DEX
$D030: B5 D2        LDA $D2,X
$D032: AA           TAX
$D033: 3A          .byte $3A
$D034: B9 D8 B1     LDA $B1D8,Y
$D037: D5 BC        CMP $BC,X
$D039: C6 CB        DEC $CB
$D03B: E3          .byte $E3
$D03C: BB          .byte $BB
$D03D: FA          .byte $FA
$D03E: 28           PLP
$D03F: 53          .byte $53
$D040: 29 D6        AND #D6
$D042: D8           CLD
$D043: D0 C2        BNE $D007
$D045: C6 F4        DEC $F4
$D047: B6 AF        LDX $AF,Y
$D049: 28           PLP
$D04A: 52          .byte $52
$D04B: 29 A9        AND #A9
$D04D: 32          .byte $32
$D04E: 8D 00 01     STA $0100
$D051: A9 3F        LDA #3F
$D053: 8D 06 01     STA $0106
$D056: A9 00        LDA #00
$D058: 8D 07 01     STA $0107
$D05B: 8D 0F 01     STA $010F
$D05E: A9 0F        LDA #0F
$D060: 8D 0C 01     STA $010C
$D063: A9 20        LDA #20
$D065: 8D 0E 01     STA $010E
$D068: 20 21 06     JSR $0621
$D06B: A9 32        LDA #32
$D06D: 8D 00 01     STA $0100
$D070: A9 00        LDA #00
$D072: 8D 06 01     STA $0106
$D075: 8D 07 01     STA $0107
$D078: 8D 0F 01     STA $010F
$D07B: 8D 0C 01     STA $010C
$D07E: A9 10        LDA #10
$D080: 8D 0E 01     STA $010E
$D083: 20 21 06     JSR $0621
$D086: A9 D2        LDA #D2
$D088: 8D 00 01     STA $0100
$D08B: A9 00        LDA #00
$D08D: 8D 01 01     STA $0101
$D090: 8D 0C 01     STA $010C
$D093: 8D 08 01     STA $0108
$D096: 8D 09 01     STA $0109
$D099: 8D 10 01     STA $0110
$D09C: 8D 11 01     STA $0111
$D09F: A9 20        LDA #20
$D0A1: 8D 0B 01     STA $010B
$D0A4: A9 1E        LDA #1E
$D0A6: 8D 0A 01     STA $010A
$D0A9: 20 21 06     JSR $0621
$D0AC: A9 32        LDA #32
$D0AE: 8D 00 01     STA $0100
$D0B1: A9 23        LDA #23
$D0B3: 8D 06 01     STA $0106
$D0B6: A9 C0        LDA #C0
$D0B8: 8D 07 01     STA $0107
$D0BB: A9 00        LDA #00
$D0BD: 8D 0F 01     STA $010F
$D0C0: 8D 0C 01     STA $010C
$D0C3: A9 40        LDA #40
$D0C5: 8D 0E 01     STA $010E
$D0C8: 20 21 06     JSR $0621
$D0CB: A9 32        LDA #32
$D0CD: 8D 00 01     STA $0100
$D0D0: A9 3F        LDA #3F
$D0D2: 8D 06 01     STA $0106
$D0D5: A9 01        LDA #01
$D0D7: 8D 07 01     STA $0107
$D0DA: A9 00        LDA #00
$D0DC: 8D 0F 01     STA $010F
$D0DF: A9 28        LDA #28
$D0E1: 8D 0C 01     STA $010C
$D0E4: A9 01        LDA #01
$D0E6: 8D 0E 01     STA $010E
$D0E9: 20 21 06     JSR $0621
$D0EC: A9 28        LDA #28
$D0EE: 8D 00 01     STA $0100
$D0F1: A9 00        LDA #00
$D0F3: 8D 01 01     STA $0101
$D0F6: A9 01        LDA #01
$D0F8: 8D 0D 01     STA $010D
$D0FB: A9 10        LDA #10
$D0FD: 8D 0C 01     STA $010C
$D100: A5 C0        LDA $C0
$D102: 85 C1        STA $C1
$D104: A9 3B        LDA #3B
$D106: 85 C2        STA $C2
$D108: A9 D1        LDA #D1
$D10A: 85 C3        STA $C3
$D10C: A9 1A        LDA #1A
$D10E: 8D 09 03     STA $0309
$D111: 20 21 06     JSR $0621
$D114: A9 3B        LDA #3B
$D116: 8D 00 01     STA $0100
$D119: A9 00        LDA #00
$D11B: 8D 01 01     STA $0101
$D11E: A9 0E        LDA #0E
$D120: 8D 09 01     STA $0109
$D123: A9 03        LDA #03
$D125: 8D 08 01     STA $0108
$D128: A9 5A        LDA #5A
$D12A: 8D 10 01     STA $0110
$D12D: A9 10        LDA #10
$D12F: 8D 0C 01     STA $010C
$D132: A9 1A        LDA #1A
$D134: 8D 0E 01     STA $010E
$D137: 20 21 06     JSR $0621
$D13A: 60           RTS
$D13B: CF          .byte $CF
$D13C: D6 D4        DEC $D4,X
$D13E: DA          .byte $DA
$D13F: BF          .byte $BF
$D140: C9 D2        CMP #D2
$D142: D4          .byte $D4
$D143: B0 B2        BCS $D0F7
$D145: C8           INY
$D146: AB          .byte $AB
$D147: B5 D8        LDA $D8,X
$D149: B9 D8 B1     LDA $B1D8,Y
$D14C: D5 BC        CMP $BC,X
$D14E: C6 CB        DEC $CB
$D150: E3          .byte $E3
$D151: BB          .byte $BB
$D152: FA          .byte $FA
$D153: C1 CB        CMP ($CB,X)
$D155: 20 0F 80     JSR $800F      ; -> $800F
$D158: 20 92 80     JSR $8092      ; -> $8092
$D15B: 20 38 80     JSR $8038      ; -> $8038
$D15E: 20 21 80     JSR $8021      ; -> $8021
$D161: 20 BE D6     JSR $D6BE      ; -> $D6BE
$D164: 20 15 D7     JSR $D715      ; -> $D715
$D167: 20 34 D7     JSR $D734      ; -> $D734
$D16A: 20 82 DB     JSR $DB82      ; -> $DB82
$D16D: 20 18 80     JSR $8018      ; -> $8018
$D170: 20 B1 80     JSR $80B1      ; -> $80B1
$D173: A9 00        LDA #00
$D175: 85 10        STA $10
$D177: 85 11        STA $11
$D179: A9 01        LDA #01
$D17B: 8D 08 01     STA $0108
$D17E: A9 00        LDA #00
$D180: 8D 09 01     STA $0109
$D183: 85 12        STA $12
$D185: 85 13        STA $13
$D187: 85 15        STA $15
$D189: 20 AF DD     JSR $DDAF      ; -> $DDAF
$D18C: 20 00 DD     JSR $DD00      ; -> $DD00
$D18F: A9 00        LDA #00
$D191: 85 12        STA $12
$D193: 20 D6 DD     JSR $DDD6      ; -> $DDD6
$D196: A9 51        LDA #51
$D198: 8D 00 01     STA $0100
$D19B: A9 04        LDA #04
$D19D: 8D 01 01     STA $0101
$D1A0: 20 21 06     JSR $0621
$D1A3: A5 E1        LDA $E1
$D1A5: C9 0D        CMP #0D
$D1A7: D0 12        BNE $D1BB
$D1A9: A9 01        LDA #01
$D1AB: 8D 08 01     STA $0108
$D1AE: EE 09 01     INC $0109
$D1B1: EE 09 01     INC $0109
$D1B4: A5 12        LDA $12
$D1B6: F0 D7        BEQ $D18F
$D1B8: 4C FC D1     JMP $D1FC      ; -> $D1FC
$D1BB: C9 08        CMP #08
$D1BD: D0 16        BNE $D1D5
$D1BF: A5 12        LDA $12
$D1C1: F0 D3        BEQ $D196
$D1C3: C6 12        DEC $12
$D1C5: A5 12        LDA $12
$D1C7: 18           CLC
$D1C8: 69 05        ADC #05
$D1CA: 8D 08 01     STA $0108
$D1CD: A9 20        LDA #20
$D1CF: 20 8A DC     JSR $DC8A      ; -> $DC8A
$D1D2: 4C 96 D1     JMP $D196      ; -> $D196
$D1D5: C9 20        CMP #20
$D1D7: 90 BD        BCC $D196
$D1D9: C9 7F        CMP #7F
$D1DB: B0 B9        BCS $D196
$D1DD: 85 20        STA $20
$D1DF: A5 12        LDA $12
$D1E1: C9 17        CMP #17
$D1E3: B0 B1        BCS $D196
$D1E5: A5 12        LDA $12
$D1E7: 18           CLC
$D1E8: 69 05        ADC #05
$D1EA: 8D 08 01     STA $0108
$D1ED: A4 12        LDY $12
$D1EF: A5 20        LDA $20
$D1F1: 99 40 00     STA $0040,Y
$D1F4: 20 8A DC     JSR $DC8A      ; -> $DC8A
$D1F7: E6 12        INC $12
$D1F9: 4C 96 D1     JMP $D196      ; -> $D196
$D1FC: 20 8A E4     JSR $E48A      ; -> $E48A
$D1FF: A5 20        LDA $20
$D201: F0 8C        BEQ $D18F
$D203: C9 FF        CMP #FF
$D205: D0 06        BNE $D20D
$D207: 20 23 DE     JSR $DE23      ; -> $DE23
$D20A: 4C 8F D1     JMP $D18F      ; -> $D18F
$D20D: A9 00        LDA #00
$D20F: 85 14        STA $14
$D211: 20 D3 E4     JSR $E4D3      ; -> $E4D3
$D214: F0 08        BEQ $D21E
$D216: 20 1A E5     JSR $E51A      ; -> $E51A
$D219: F0 03        BEQ $D21E
$D21B: 4C 07 D2     JMP $D207      ; -> $D207
$D21E: A5 14        LDA $14
$D220: 0A           ASL
$D221: AA           TAX
$D222: BD 2F D2     LDA $D22F,X
$D225: 85 C8        STA $C8
$D227: BD 30 D2     LDA $D230,X
$D22A: 85 C9        STA $C9
$D22C: 6C C8 00     JMP $00C8
$D22F: 91 D2        STA ($D2),Y
$D231: 97          .byte $97
$D232: D2          .byte $D2
$D233: CA           DEX
$D234: D2          .byte $D2
$D235: D0 D2        BNE $D209
$D237: D7          .byte $D7
$D238: D2          .byte $D2
$D239: DE D2 E5     DEC $E5D2,X
$D23C: D2          .byte $D2
$D23D: E8           INX
$D23E: D2          .byte $D2
$D23F: E8           INX
$D240: D2          .byte $D2
$D241: EB          .byte $EB
$D242: D2          .byte $D2
$D243: EB          .byte $EB
$D244: D2          .byte $D2
$D245: F4          .byte $F4
$D246: D2          .byte $D2
$D247: F4          .byte $F4
$D248: D2          .byte $D2
$D249: 06 D3        ASL $D3
$D24B: 06 D3        ASL $D3
$D24D: 14          .byte $14
$D24E: D3          .byte $D3
$D24F: 14          .byte $14
$D250: D3          .byte $D3
$D251: 75 D3        ADC $D3,X
$D253: 75 D3        ADC $D3,X
$D255: 7B          .byte $7B
$D256: D3          .byte $D3
$D257: 7B          .byte $7B
$D258: D3          .byte $D3
$D259: 00           BRK
$D25A: D6 00        DEC $00,X
$D25C: D6 13        DEC $13,X
$D25E: D6 13        DEC $13,X
$D260: D6 26        DEC $26,X
$D262: D6 26        DEC $26,X
$D264: D6 81        DEC $81,X
$D266: D3          .byte $D3
$D267: 81 D3        STA ($D3,X)
$D269: 39 D6 39     AND $39D6,Y
$D26C: D6 4C        DEC $4C,X
$D26E: D6 4C        DEC $4C,X
$D270: D6 8A        DEC $8A,X
$D272: D3          .byte $D3
$D273: 8A           TXA
$D274: D3          .byte $D3
$D275: 5F          .byte $5F
$D276: D6 5F        DEC $5F,X
$D278: D6 94        DEC $94,X
$D27A: E6 94        INC $94
$D27C: E6 27        INC $27
$D27E: D3          .byte $D3
$D27F: 27          .byte $27
$D280: D3          .byte $D3
$D281: 93          .byte $93
$D282: D3          .byte $D3
$D283: 93          .byte $93
$D284: D3          .byte $D3
$D285: 62          .byte $62
$D286: D3          .byte $D3
$D287: 62          .byte $62
$D288: D3          .byte $D3
$D289: 3A          .byte $3A
$D28A: D3          .byte $D3
$D28B: 3A          .byte $3A
$D28C: D3          .byte $D3
$D28D: 9C          .byte $9C
$D28E: D3          .byte $D3
$D28F: 9C          .byte $9C
$D290: D3          .byte $D3
$D291: 20 EB DD     JSR $DDEB      ; -> $DDEB
$D294: 4C 8F D1     JMP $D18F      ; -> $D18F
$D297: A9 00        LDA #00
$D299: 8D 00 20     STA $2000      ; -> PPU_CTRL
$D29C: 8D 01 20     STA $2001      ; -> PPU_MASK
$D29F: 20 BE D6     JSR $D6BE      ; -> $D6BE
$D2A2: 20 15 D7     JSR $D715      ; -> $D715
$D2A5: 20 21 80     JSR $8021      ; -> $8021
$D2A8: AD 02 01     LDA $0102
$D2AB: 8D 00 20     STA $2000      ; -> PPU_CTRL
$D2AE: AD 03 01     LDA $0103
$D2B1: 8D 01 20     STA $2001      ; -> PPU_MASK
$D2B4: A9 00        LDA #00
$D2B6: 8D 04 01     STA $0104
$D2B9: 8D 05 20     STA $2005      ; -> PPU_SCROLL
$D2BC: 8D 05 01     STA $0105
$D2BF: 8D 05 20     STA $2005      ; -> PPU_SCROLL
$D2C2: 8D 09 01     STA $0109
$D2C5: 85 11        STA $11
$D2C7: 4C 8F D1     JMP $D18F      ; -> $D18F
$D2CA: 20 AF DD     JSR $DDAF      ; -> $DDAF
$D2CD: 4C 8F D1     JMP $D18F      ; -> $D18F
$D2D0: A9 00        LDA #00
$D2D2: 85 15        STA $15
$D2D4: 4C 8F D1     JMP $D18F      ; -> $D18F
$D2D7: A9 01        LDA #01
$D2D9: 85 15        STA $15
$D2DB: 4C 8F D1     JMP $D18F      ; -> $D18F
$D2DE: A9 02        LDA #02
$D2E0: 85 15        STA $15
$D2E2: 4C 8F D1     JMP $D18F      ; -> $D18F
$D2E5: 4C 45 82     JMP $8245      ; -> $8245
$D2E8: 4C 8F D1     JMP $D18F      ; -> $D18F
$D2EB: 20 6F 81     JSR $816F      ; -> $816F
$D2EE: A9 00        LDA #00
$D2F0: 85 00        STA $00
$D2F2: F0 07        BEQ $D2FB
$D2F4: 20 6F 81     JSR $816F      ; -> $816F
$D2F7: A9 01        LDA #01
$D2F9: 85 00        STA $00
$D2FB: 20 98 D6     JSR $D698      ; -> $D698
$D2FE: 20 84 D6     JSR $D684      ; -> $D684
$D301: A9 03        LDA #03
$D303: 4C 00 06     JMP $0600
$D306: 20 6F 81     JSR $816F      ; -> $816F
$D309: 20 98 D6     JSR $D698      ; -> $D698
$D30C: 20 84 D6     JSR $D684      ; -> $D684
$D30F: A9 02        LDA #02
$D311: 4C 00 06     JMP $0600
$D314: 20 6F 81     JSR $816F      ; -> $816F
$D317: 20 AA D6     JSR $D6AA      ; -> $D6AA
$D31A: A9 A7        LDA #A7
$D31C: 85 C8        STA $C8
$D31E: A9 B3        LDA #B3
$D320: 85 C9        STA $C9
$D322: A9 01        LDA #01
$D324: 4C 00 06     JMP $0600
$D327: 20 6F 81     JSR $816F      ; -> $816F
$D32A: 20 AA D6     JSR $D6AA      ; -> $D6AA
$D32D: A9 03        LDA #03
$D32F: 85 C8        STA $C8
$D331: A9 80        LDA #80
$D333: 85 C9        STA $C9
$D335: A9 0E        LDA #0E
$D337: 4C 00 06     JMP $0600
$D33A: 20 0F 80     JSR $800F      ; -> $800F
$D33D: A9 00        LDA #00
$D33F: 8D 04 01     STA $0104
$D342: 8D 05 01     STA $0105
$D345: 8D 05 20     STA $2005      ; -> PPU_SCROLL
$D348: 8D 05 20     STA $2005      ; -> PPU_SCROLL
$D34B: 20 92 80     JSR $8092      ; -> $8092
$D34E: A9 1F        LDA #1F
$D350: 8D 00 01     STA $0100
$D353: A9 0F        LDA #0F
$D355: 85 C1        STA $C1
$D357: A9 00        LDA #00
$D359: 85 C2        STA $C2
$D35B: A9 80        LDA #80
$D35D: 85 C3        STA $C3
$D35F: 20 21 06     JSR $0621
$D362: 20 6F 81     JSR $816F      ; -> $816F
$D365: 20 AA D6     JSR $D6AA      ; -> $D6AA
$D368: A9 85        LDA #85
$D36A: 85 C8        STA $C8
$D36C: A9 C4        LDA #C4
$D36E: 85 C9        STA $C9
$D370: A9 00        LDA #00
$D372: 4C 00 06     JMP $0600
$D375: A9 49        LDA #49
$D377: 48           PHA
$D378: 4C 70 D5     JMP $D570      ; -> $D570
$D37B: A9 45        LDA #45
$D37D: 48           PHA
$D37E: 4C 70 D5     JMP $D570      ; -> $D570
$D381: 20 0F 80     JSR $800F      ; -> $800F
$D384: A9 46        LDA #46
$D386: 48           PHA
$D387: 4C 70 D5     JMP $D570      ; -> $D570
$D38A: 20 0F 80     JSR $800F      ; -> $800F
$D38D: A9 47        LDA #47
$D38F: 48           PHA
$D390: 4C 70 D5     JMP $D570      ; -> $D570
$D393: 20 0F 80     JSR $800F      ; -> $800F
$D396: A9 48        LDA #48
$D398: 48           PHA
$D399: 4C 70 D5     JMP $D570      ; -> $D570
$D39C: 20 0F 80     JSR $800F      ; -> $800F
$D39F: A2 00        LDX #00
$D3A1: BD D6 D5     LDA $D5D6,X
$D3A4: 9D 00 02     STA $0200,X
$D3A7: E8           INX
$D3A8: E0 50        CPX #50
$D3AA: 90 F5        BCC $D3A1
$D3AC: 20 00 02     JSR $0200
$D3AF: 20 92 80     JSR $8092      ; -> $8092
$D3B2: A9 32        LDA #32
$D3B4: 8D 00 01     STA $0100
$D3B7: A9 3F        LDA #3F
$D3B9: 8D 06 01     STA $0106
$D3BC: A9 00        LDA #00
$D3BE: 8D 07 01     STA $0107
$D3C1: A9 0F        LDA #0F
$D3C3: 8D 0C 01     STA $010C
$D3C6: A9 00        LDA #00
$D3C8: 8D 0F 01     STA $010F
$D3CB: A9 20        LDA #20
$D3CD: 8D 0E 01     STA $010E
$D3D0: 20 21 06     JSR $0621
$D3D3: 20 18 80     JSR $8018      ; -> $8018
$D3D6: A9 CA        LDA #CA
$D3D8: 8D 00 01     STA $0100
$D3DB: A9 01        LDA #01
$D3DD: 8D 01 01     STA $0101
$D3E0: A5 C0        LDA $C0
$D3E2: 85 C1        STA $C1
$D3E4: A9 27        LDA #27
$D3E6: 85 C2        STA $C2
$D3E8: A9 D4        LDA #D4
$D3EA: 85 C3        STA $C3
$D3EC: A9 B0        LDA #B0
$D3EE: 8D 0C 01     STA $010C
$D3F1: 20 21 06     JSR $0621
$D3F4: A9 18        LDA #18
$D3F6: 8D 00 01     STA $0100
$D3F9: 20 21 06     JSR $0621
$D3FC: A9 1B        LDA #1B
$D3FE: 8D 00 01     STA $0100
$D401: 20 21 06     JSR $0621
$D404: 20 0F 80     JSR $800F      ; -> $800F
$D407: 20 6F 81     JSR $816F      ; -> $816F
$D40A: 20 8D D5     JSR $D58D      ; -> $D58D
$D40D: 20 AA D6     JSR $D6AA      ; -> $D6AA
$D410: A9 00        LDA #00
$D412: 85 C8        STA $C8
$D414: A9 C4        LDA #C4
$D416: 85 C9        STA $C9
$D418: A9 41        LDA #41
$D41A: 8D FE 07     STA $07FE
$D41D: A9 00        LDA #00
$D41F: 8D FC 07     STA $07FC
$D422: A9 0A        LDA #0A
$D424: 4C 00 06     JMP $0600
$D427: 00           BRK
$D428: 30 60        BMI $D48A
$D42A: 18           CLC
$D42B: FE 19 1B     INC $1B19,X
$D42E: DB          .byte $DB
$D42F: 33          .byte $33
$D430: 0C          .byte $0C
$D431: C0 FC        CPY #FC
$D433: FF          .byte $FF
$D434: 78           SEI
$D435: 86 06        STX $06
$D437: 45 D4        EOR $D4
$D439: FF          .byte $FF
$D43A: 19 1E 1D     ORA $1D1E,Y
$D43D: 80          .byte $80
$D43E: D3          .byte $D3
$D43F: 80          .byte $80
$D440: BC E0 2E     LDY $2EE0,X
$D443: D3          .byte $D3
$D444: FE 00 FE     INC $FE00,X
$D447: 80          .byte $80
$D448: D2          .byte $D2
$D449: 39 F9 45     AND $45F9,Y
$D44C: D2          .byte $D2
$D44D: 79 30 80     ADC $8030,Y
$D450: 2E D1 FE     ROL $FED1      ; -> $FED1
$D453: 3E D1 FE     ROL $FED1,X
$D456: 90 D1        BCC $D429
$D458: 30 23        BMI $D47D
$D45A: D5 00        CMP $00,X
$D45C: CF          .byte $CF
$D45D: 6C 78 18     JMP $1878
$D460: 80          .byte $80
$D461: 42          .byte $42
$D462: D1 FE        CMP ($FE),Y
$D464: 32          .byte $32
$D465: 80          .byte $80
$D466: D8           CLD
$D467: 1F          .byte $1F
$D468: 30 F0        BMI $D45A
$D46A: 30 31        BMI $D49D
$D46C: 33          .byte $33
$D46D: 37          .byte $37
$D46E: 30 80        BMI $D3F0
$D470: D2          .byte $D2
$D471: FF          .byte $FF
$D472: 60           RTS
$D473: 2A           ROL
$D474: D4          .byte $D4
$D475: 8C 06 FE     STY $FE06      ; -> $FE06
$D478: 06 80        ASL $80
$D47A: D4          .byte $D4
$D47B: 30 18        BMI $D495
$D47D: 1C          .byte $1C
$D47E: 18           CLC
$D47F: 20 D2 7C     JSR $7CD2
$D482: 0C          .byte $0C
$D483: 80          .byte $80
$D484: D1 C3        CMP ($C3),Y
$D486: 77          .byte $77
$D487: 80          .byte $80
$D488: 49 E2        EOR #E2
$D48A: 0F          .byte $0F
$D48B: D2          .byte $D2
$D48C: 0D 03 80     ORA $8003      ; -> $8003
$D48F: 57          .byte $57
$D490: E2          .byte $E2
$D491: 9B          .byte $9B
$D492: D1 03        CMP ($03),Y
$D494: 90 D7        BCC $D46D
$D496: 30 3B        BMI $D4D3
$D498: 30 6C        BMI $D506
$D49A: FD 18 30     SBC $3018,X
$D49D: 80          .byte $80
$D49E: 22          .byte $22
$D49F: D1 FE        CMP ($FE),Y
$D4A1: 22          .byte $22
$D4A2: D1 F8        CMP ($F8),Y
$D4A4: E2          .byte $E2
$D4A5: D8           CLD
$D4A6: 80          .byte $80
$D4A7: D2          .byte $D2
$D4A8: 61 FC        ADC ($FC,X)
$D4AA: 20 D2 1D     JSR $1DD2
$D4AD: F3          .byte $F3
$D4AE: A0 D8        LDY #D8
$D4B0: FF          .byte $FF
$D4B1: 18           CLC
$D4B2: D8           CLD
$D4B3: DE 9B 1B     DEC $1B9B,X
$D4B6: 78           SEI
$D4B7: 30 90        BMI $D449
$D4B9: D7          .byte $D7
$D4BA: 67          .byte $67
$D4BB: 38           SEC
$D4BC: 33          .byte $33
$D4BD: 00           BRK
$D4BE: 07          .byte $07
$D4BF: F8           SED
$D4C0: 1B          .byte $1B
$D4C1: 80          .byte $80
$D4C2: D8           CLD
$D4C3: 60           RTS
$D4C4: FE 60 FC     INC $FC60,X
$D4C7: 60           RTS
$D4C8: FF          .byte $FF
$D4C9: 00           BRK
$D4CA: FC          .byte $FC
$D4CB: 80          .byte $80
$D4CC: 46 E2        LSR $E2
$D4CE: 1F          .byte $1F
$D4CF: D2          .byte $D2
$D4D0: 1B          .byte $1B
$D4D1: 03          .byte $03
$D4D2: 80          .byte $80
$D4D3: D4          .byte $D4
$D4D4: 0C          .byte $0C
$D4D5: FC          .byte $FC
$D4D6: 0C          .byte $0C
$D4D7: FC          .byte $FC
$D4D8: 29 D2        AND #D2
$D4DA: 3C          .byte $3C
$D4DB: 18           CLC
$D4DC: 90 D1        BCC $D4AF
$D4DE: 33          .byte $33
$D4DF: 26 D4        ROL $D4
$D4E1: 06 00        ASL $00
$D4E3: FF          .byte $FF
$D4E4: 19 80 32     ORA $3280,Y
$D4E7: D1 FC        CMP ($FC),Y
$D4E9: 22          .byte $22
$D4EA: D2          .byte $D2
$D4EB: FE B0 80     INC $80B0,X
$D4EE: D1 19        CMP ($19),Y
$D4F0: 26 D4        ROL $D4
$D4F2: 1E 18 3C     ASL $3C18,X
$D4F5: 67          .byte $67
$D4F6: 90 D1        BCC $D4C9
$D4F8: B0 E2        BCS $D4DC
$D4FA: 36 D1        ROL $D1,X
$D4FC: 1E 20 D1     ASL $D120,X
$D4FF: FF          .byte $FF
$D500: 90 D4        BCC $D4D6
$D502: 18           CLC
$D503: 19 18 7F     ORA $7F18,Y
$D506: 23          .byte $23
$D507: D2          .byte $D2
$D508: 1F          .byte $1F
$D509: 1C          .byte $1C
$D50A: 90 D7        BCC $D4E3
$D50C: FE CC 78     INC $78CC,X
$D50F: 30 78        BMI $D589
$D511: FE 33 80     INC $8033,X
$D514: D4          .byte $D4
$D515: 39 78 18     AND $1878,Y
$D518: 1B          .byte $1B
$D519: 23          .byte $23
$D51A: D2          .byte $D2
$D51B: 78           SEI
$D51C: 30 80        BMI $D49E
$D51E: D1 FE        CMP ($FE),Y
$D520: 21 D1        AND ($D1,X)
$D522: FF          .byte $FF
$D523: 41 90        EOR ($90,X)
$D525: D7          .byte $D7
$D526: 60           RTS
$D527: 3F          .byte $3F
$D528: 30 00        BMI $D52A
$D52A: 07          .byte $07
$D52B: F6 36        INC $36,X
$D52D: 80          .byte $80
$D52E: 2A           ROL
$D52F: D1 FE        CMP ($FE),Y
$D531: 2A           ROL
$D532: D1 FC        CMP ($FC),Y
$D534: E2          .byte $E2
$D535: CC 80 D7     CPY $D780      ; -> $D780
$D538: 37          .byte $37
$D539: 31 33        AND ($33),Y
$D53B: 3E 30 78     ROL $7830,X
$D53E: CF          .byte $CF
$D53F: 90 D4        BCC $D515
$D541: FC          .byte $FC
$D542: F0 DC        BEQ $D520
$D544: CC 2A D1     CPY $D12A      ; -> $D12A
$D547: FF          .byte $FF
$D548: 90 D3        BCC $D51D
$D54A: 01 00        ORA ($00,X)
$D54C: 3F          .byte $3F
$D54D: 28           PLP
$D54E: D1 3F        CMP ($3F),Y
$D550: 28           PLP
$D551: 80          .byte $80
$D552: D3          .byte $D3
$D553: 80          .byte $80
$D554: C0 FF        CPY #FF
$D556: 21 D3        AND ($D3,X)
$D558: FE 30 F0     INC $F030,X
$D55B: 80          .byte $80
$D55C: D8           CLD
$D55D: 30 37        BMI $D596
$D55F: 33          .byte $33
$D560: 31 30        AND ($30),Y
$D562: 61 67        ADC ($67,X)
$D564: DC 90 D7     CPY $D790,X
$D567: FC          .byte $FC
$D568: 18           CLC
$D569: B0 E0        BCS $D54B
$D56B: B8           CLV
$D56C: 0F          .byte $0F
$D56D: 06 80        ASL $80
$D56F: 00           BRK
$D570: 20 6F 81     JSR $816F      ; -> $816F
$D573: 20 C5 D5     JSR $D5C5      ; -> $D5C5
$D576: 20 8D D5     JSR $D58D      ; -> $D58D
$D579: 20 AA D6     JSR $D6AA      ; -> $D6AA
$D57C: A9 00        LDA #00
$D57E: 85 C8        STA $C8
$D580: A9 C4        LDA #C4
$D582: 85 C9        STA $C9
$D584: 68           PLA
$D585: 8D FE 07     STA $07FE
$D588: A9 0A        LDA #0A
$D58A: 4C 00 06     JMP $0600
$D58D: A9 3F        LDA #3F
$D58F: 8D 06 20     STA $2006      ; -> PPU_ADDR
$D592: A9 00        LDA #00
$D594: 8D 06 20     STA $2006      ; -> PPU_ADDR
$D597: A2 00        LDX #00
$D599: BD A5 D5     LDA $D5A5,X
$D59C: 8D 07 20     STA $2007      ; -> PPU_DATA
$D59F: E8           INX
$D5A0: E0 20        CPX #20
$D5A2: 90 F5        BCC $D599
$D5A4: 60           RTS
$D5A5: 0F          .byte $0F
$D5A6: 02          .byte $02
$D5A7: 02          .byte $02
$D5A8: 30 0F        BMI $D5B9
$D5AA: 30 30        BMI $D5DC
$D5AC: 30 0F        BMI $D5BD
$D5AE: 30 30        BMI $D5E0
$D5B0: 30 0F        BMI $D5C1
$D5B2: 30 30        BMI $D5E4
$D5B4: 30 02        BMI $D5B8
$D5B6: 36 26        ROL $26,X
$D5B8: 16 0F        ASL $0F,X
$D5BA: 3A          .byte $3A
$D5BB: 20 1A 0F     JSR $0F1A
$D5BE: 32          .byte $32
$D5BF: 22          .byte $22
$D5C0: 12          .byte $12
$D5C1: 0F          .byte $0F
$D5C2: 35 20        AND $20,X
$D5C4: 15 A2        ORA $A2,X
$D5C6: 00           BRK
$D5C7: BD D6 D5     LDA $D5D6,X
$D5CA: 9D 00 06     STA $0600,X
$D5CD: E8           INX
$D5CE: E0 50        CPX #50
$D5D0: 90 F5        BCC $D5C7
$D5D2: 20 00 06     JSR $0600
$D5D5: 60           RTS
$D5D6: A9 00        LDA #00
$D5D8: 8D 06 20     STA $2006      ; -> PPU_ADDR
$D5DB: 8D 06 20     STA $2006      ; -> PPU_ADDR
$D5DE: 8D 00 80     STA $8000      ; -> $8000
$D5E1: A9 16        LDA #16
$D5E3: 85 C2        STA $C2
$D5E5: A9 C5        LDA #C5
$D5E7: 85 C3        STA $C3
$D5E9: A2 20        LDX #20
$D5EB: A0 00        LDY #00
$D5ED: B1 C2        LDA ($C2),Y
$D5EF: 8D 07 20     STA $2007      ; -> PPU_DATA
$D5F2: C8           INY
$D5F3: D0 F8        BNE $D5ED
$D5F5: E6 C3        INC $C3
$D5F7: CA           DEX
$D5F8: D0 F3        BNE $D5ED
$D5FA: A9 0D        LDA #0D
$D5FC: 8D 00 80     STA $8000      ; -> $8000
$D5FF: 60           RTS
$D600: 20 6F 81     JSR $816F      ; -> $816F
$D603: 20 AA D6     JSR $D6AA      ; -> $D6AA
$D606: A9 00        LDA #00
$D608: 85 C8        STA $C8
$D60A: A9 80        LDA #80
$D60C: 85 C9        STA $C9
$D60E: A9 0B        LDA #0B
$D610: 4C 00 06     JMP $0600
$D613: 20 6F 81     JSR $816F      ; -> $816F
$D616: 20 AA D6     JSR $D6AA      ; -> $D6AA
$D619: A9 00        LDA #00
$D61B: 85 C8        STA $C8
$D61D: A9 A5        LDA #A5
$D61F: 85 C9        STA $C9
$D621: A9 0B        LDA #0B
$D623: 4C 00 06     JMP $0600
$D626: 20 6F 81     JSR $816F      ; -> $816F
$D629: 20 AA D6     JSR $D6AA      ; -> $D6AA
$D62C: A9 73        LDA #73
$D62E: 85 C8        STA $C8
$D630: A9 CE        LDA #CE
$D632: 85 C9        STA $C9
$D634: A9 01        LDA #01
$D636: 4C 00 06     JMP $0600
$D639: 20 6F 81     JSR $816F      ; -> $816F
$D63C: 20 AA D6     JSR $D6AA      ; -> $D6AA
$D63F: A9 00        LDA #00
$D641: 85 C8        STA $C8
$D643: A9 A0        LDA #A0
$D645: 85 C9        STA $C9
$D647: A9 09        LDA #09
$D649: 4C 00 06     JMP $0600
$D64C: 20 6F 81     JSR $816F      ; -> $816F
$D64F: 20 AA D6     JSR $D6AA      ; -> $D6AA
$D652: A9 00        LDA #00
$D654: 85 C8        STA $C8
$D656: A9 80        LDA #80
$D658: 85 C9        STA $C9
$D65A: A9 09        LDA #09
$D65C: 4C 00 06     JMP $0600
$D65F: 20 06 80     JSR $8006      ; -> $8006
$D662: 20 21 80     JSR $8021      ; -> $8021
$D665: 20 21 80     JSR $8021      ; -> $8021
$D668: A9 00        LDA #00
$D66A: 8D 17 40     STA $4017      ; -> PAD2
$D66D: 8D 16 40     STA $4016      ; -> PAD1
$D670: A9 FF        LDA #FF
$D672: 85 A8        STA $A8
$D674: 20 AA D6     JSR $D6AA      ; -> $D6AA
$D677: A9 70        LDA #70
$D679: 85 C8        STA $C8
$D67B: A9 E7        LDA #E7
$D67D: 85 C9        STA $C9
$D67F: A9 01        LDA #01
$D681: 4C 00 06     JMP $0600
$D684: A2 00        LDX #00
$D686: BD 92 D6     LDA $D692,X
$D689: 9D 00 06     STA $0600,X
$D68C: E8           INX
$D68D: E0 FF        CPX #FF
$D68F: 90 F5        BCC $D686
$D691: 60           RTS
$D692: 8D 00 80     STA $8000      ; -> $8000
$D695: 6C FE FF     JMP $FFFE      ; -> $FFFE
$D698: A2 00        LDX #00
$D69A: BD A6 D6     LDA $D6A6,X
$D69D: 9D 70 01     STA $0170,X
$D6A0: E8           INX
$D6A1: E0 20        CPX #20
$D6A3: 90 F5        BCC $D69A
$D6A5: 60           RTS
$D6A6: 8D 00 80     STA $8000      ; -> $8000
$D6A9: 60           RTS
$D6AA: A2 00        LDX #00
$D6AC: BD B8 D6     LDA $D6B8,X
$D6AF: 9D 00 06     STA $0600,X
$D6B2: E8           INX
$D6B3: E0 20        CPX #20
$D6B5: 90 F5        BCC $D6AC
$D6B7: 60           RTS
$D6B8: 8D 00 80     STA $8000      ; -> $8000
$D6BB: 6C C8 00     JMP $00C8
$D6BE: A9 00        LDA #00
$D6C0: 8D 06 20     STA $2006      ; -> PPU_ADDR
$D6C3: 8D 06 20     STA $2006      ; -> PPU_ADDR
$D6C6: A2 00        LDX #00
$D6C8: 8D 07 20     STA $2007      ; -> PPU_DATA
$D6CB: E8           INX
$D6CC: E0 10        CPX #10
$D6CE: 90 F8        BCC $D6C8
$D6D0: A9 10        LDA #10
$D6D2: 8D 06 20     STA $2006      ; -> PPU_ADDR
$D6D5: A9 00        LDA #00
$D6D7: 8D 06 20     STA $2006      ; -> PPU_ADDR
$D6DA: A2 00        LDX #00
$D6DC: 8D 07 20     STA $2007      ; -> PPU_DATA
$D6DF: E8           INX
$D6E0: E0 10        CPX #10
$D6E2: 90 F8        BCC $D6DC
$D6E4: A9 20        LDA #20
$D6E6: 8D 06 20     STA $2006      ; -> PPU_ADDR
$D6E9: A9 00        LDA #00
$D6EB: 8D 06 20     STA $2006      ; -> PPU_ADDR
$D6EE: 8D 07 20     STA $2007      ; -> PPU_DATA
$D6F1: A2 FF        LDX #FF
$D6F3: A0 04        LDY #04
$D6F5: 8D 07 20     STA $2007      ; -> PPU_DATA
$D6F8: CA           DEX
$D6F9: D0 FA        BNE $D6F5
$D6FB: 88           DEY
$D6FC: D0 F7        BNE $D6F5
$D6FE: A9 3F        LDA #3F
$D700: 8D 06 20     STA $2006      ; -> PPU_ADDR
$D703: A9 00        LDA #00
$D705: 8D 06 20     STA $2006      ; -> PPU_ADDR
$D708: A2 00        LDX #00
$D70A: A9 0D        LDA #0D
$D70C: 8D 07 20     STA $2007      ; -> PPU_DATA
$D70F: E8           INX
$D710: E0 10        CPX #10
$D712: 90 F8        BCC $D70C
$D714: 60           RTS
$D715: A9 3F        LDA #3F
$D717: 8D 06 20     STA $2006      ; -> PPU_ADDR
$D71A: A9 01        LDA #01
$D71C: 8D 06 20     STA $2006      ; -> PPU_ADDR
$D71F: A9 30        LDA #30
$D721: 8D 07 20     STA $2007      ; -> PPU_DATA
$D724: A9 3F        LDA #3F
$D726: 8D 06 20     STA $2006      ; -> PPU_ADDR
$D729: A9 11        LDA #11
$D72B: 8D 06 20     STA $2006      ; -> PPU_ADDR
$D72E: A9 30        LDA #30
$D730: 8D 07 20     STA $2007      ; -> PPU_DATA
$D733: 60           RTS
$D734: A9 00        LDA #00
$D736: 8D 01 01     STA $0101
$D739: A9 CA        LDA #CA
$D73B: 8D 00 01     STA $0100
$D73E: A9 01        LDA #01
$D740: 8D 0C 01     STA $010C
$D743: A5 C0        LDA $C0
$D745: 85 C1        STA $C1
$D747: A9 53        LDA #53
$D749: 85 C2        STA $C2
$D74B: A9 D7        LDA #D7
$D74D: 85 C3        STA $C3
$D74F: 20 21 06     JSR $0621
$D752: 60           RTS
$D753: 00           BRK
$D754: C6 18        DEC $18
$D756: 66 30        ROR $30
$D758: 0C          .byte $0C
$D759: 60           RTS
$D75A: 7C          .byte $7C
$D75B: CC 06 6C     CPY $6C06
$D75E: FE 38 3C     INC $3C38,X
$D761: C0 36        CPY #36
$D763: 30 52        BMI $D7B7
$D765: 80          .byte $80
$D766: 22          .byte $22
$D767: 20 22 B0     JSR $B022      ; -> $B022
$D76A: D2          .byte $D2
$D76B: 12          .byte $12
$D76C: 24 2F        BIT $2F
$D76E: C0 C0        CPY #C0
$D770: 20 D1 01     JSR $01D1
$D773: 30 3F        BMI $D7B4
$D775: D2          .byte $D2
$D776: 7F          .byte $7F
$D777: 36 80        ROL $80,X
$D779: 2F          .byte $2F
$D77A: D1 7F        CMP ($7F),Y
$D77C: 3F          .byte $3F
$D77D: 90 D1        BCC $D750
$D77F: 80          .byte $80
$D780: 20 D2 18     JSR $18D2
$D783: 3E E2 5B     ROL $5BE2,X
$D786: D2          .byte $D2
$D787: 38           SEC
$D788: 18           CLC
$D789: 80          .byte $80
$D78A: D3          .byte $D3
$D78B: 1C          .byte $1C
$D78C: 1A          .byte $1A
$D78D: 1B          .byte $1B
$D78E: E2          .byte $E2
$D78F: 5B          .byte $5B
$D790: D2          .byte $D2
$D791: 3E 18 C0     ROL $C018,X
$D794: D2          .byte $D2
$D795: 03          .byte $03
$D796: 63          .byte $63
$D797: 23          .byte $23
$D798: D1 0C        CMP ($0C),Y
$D79A: 80          .byte $80
$D79B: 25 E2        AND $E2
$D79D: 1B          .byte $1B
$D79E: D2          .byte $D2
$D79F: 33          .byte $33
$D7A0: 30 C0        BMI $D762
$D7A2: D2          .byte $D2
$D7A3: 00           BRK
$D7A4: 1C          .byte $1C
$D7A5: 3F          .byte $3F
$D7A6: D1 1C        CMP ($1C),Y
$D7A8: 80          .byte $80
$D7A9: D6 3B        DEC $3B,X
$D7AB: 7E 64 66     ROR $6664,X
$D7AE: 67          .byte $67
$D7AF: 3B          .byte $3B
$D7B0: C0 D1        CPY #D1
$D7B2: 00           BRK
$D7B3: 25 D2        AND $D2
$D7B5: 04          .byte $04
$D7B6: 08           PHP
$D7B7: C0 C0        CPY #C0
$D7B9: D1 40        CMP ($40),Y
$D7BB: 20 D1 0C     JSR $0CD1
$D7BE: 22          .byte $22
$D7BF: 34          .byte $34
$D7C0: 80          .byte $80
$D7C1: 34          .byte $34
$D7C2: 22          .byte $22
$D7C3: D2          .byte $D2
$D7C4: 0C          .byte $0C
$D7C5: 06 B0        ASL $B0
$D7C7: D1 18        CMP ($18),Y
$D7C9: 25 39        AND $39
$D7CB: 80          .byte $80
$D7CC: 39 25 D2     AND $D225,Y
$D7CF: 18           CLC
$D7D0: 30 C0        BMI $D792
$D7D2: 22          .byte $22
$D7D3: D3          .byte $D3
$D7D4: 5A          .byte $5A
$D7D5: 7E 3C 80     ROR $803C,X
$D7D8: D5 18        CMP $18,X
$D7DA: 3C          .byte $3C
$D7DB: 7E 5A 18     ROR $185A,X
$D7DE: C0 20        CPY #20
$D7E0: 42          .byte $42
$D7E1: D1 FF        CMP ($FF),Y
$D7E3: 80          .byte $80
$D7E4: D1 FF        CMP ($FF),Y
$D7E6: 42          .byte $42
$D7E7: C0 70        CPY #70
$D7E9: D1 40        CMP ($40),Y
$D7EB: 70 22        BVS $D80F
$D7ED: D2          .byte $D2
$D7EE: 08           PHP
$D7EF: 10 C0        BPL $D7B1
$D7F1: 90 D1        BCC $D7C4
$D7F3: 40           RTI
$D7F4: 60           RTS
$D7F5: D1 7F        CMP ($7F),Y
$D7F7: C0 B0        CPY #B0
$D7F9: D1 20        CMP ($20),Y
$D7FB: 90 D1        BCC $D7CE
$D7FD: 0C          .byte $0C
$D7FE: E2          .byte $E2
$D7FF: 1E D1 0C     ASL $0CD1,X
$D802: C0 D1        CPY #D1
$D804: 00           BRK
$D805: E2          .byte $E2
$D806: 03          .byte $03
$D807: 29 D1        AND #D1
$D809: 0C          .byte $0C
$D80A: 80          .byte $80
$D80B: D1 0C        CMP ($0C),Y
$D80D: 22          .byte $22
$D80E: 24 26        BIT $26
$D810: C0 D2        CPY #D2
$D812: 7C          .byte $7C
$D813: EE 31 80     INC $8031      ; -> $8031
$D816: 41 D2        EOR ($D2,X)
$D818: EE 7C C0     INC $C07C      ; -> $C07C
$D81B: D4          .byte $D4
$D81C: 00           BRK
$D81D: 18           CLC
$D81E: 38           SEC
$D81F: 78           SEI
$D820: 22          .byte $22
$D821: 80          .byte $80
$D822: 62          .byte $62
$D823: C0 D2        CPY #D2
$D825: 00           BRK
$D826: 7C          .byte $7C
$D827: 21 D2        AND ($D2,X)
$D829: 06 0C        ASL $0C
$D82B: 80          .byte $80
$D82C: D3          .byte $D3
$D82D: 18           CLC
$D82E: 30 60        BMI $D890
$D830: 2E D1 FE     ROL $FED1      ; -> $FED1
$D833: C0 D2        CPY #D2
$D835: 00           BRK
$D836: 7C          .byte $7C
$D837: 21 29        AND ($29,X)
$D839: 80          .byte $80
$D83A: D1 3C        CMP ($3C),Y
$D83C: 29 21        AND #21
$D83E: D1 7C        CMP ($7C),Y
$D840: C0 D2        CPY #D2
$D842: 00           BRK
$D843: 1C          .byte $1C
$D844: 2D 2A 80     AND $802A      ; -> $802A
$D847: 38           SEC
$D848: D1 FE        CMP ($FE),Y
$D84A: 25 C0        AND $C0
$D84C: D2          .byte $D2
$D84D: 00           BRK
$D84E: FE 3E D1     INC $D13E,X
$D851: FC          .byte $FC
$D852: 80          .byte $80
$D853: 39 21 D1     AND $D121,Y
$D856: 7C          .byte $7C
$D857: C0 D2        CPY #D2
$D859: 00           BRK
$D85A: 7C          .byte $7C
$D85B: 21 D2        AND ($D2,X)
$D85D: C0 FC        CPY #FC
$D85F: 80          .byte $80
$D860: 41 D2        EOR ($D2,X)
$D862: CE 7C C0     DEC $C07C      ; -> $C07C
$D865: D3          .byte $D3
$D866: 00           BRK
$D867: FE 06 25     INC $2506,X
$D86A: D1 18        CMP ($18),Y
$D86C: 80          .byte $80
$D86D: 22          .byte $22
$D86E: 44          .byte $44
$D86F: C0 D2        CPY #D2
$D871: 00           BRK
$D872: 7C          .byte $7C
$D873: 31 D1        AND ($D1),Y
$D875: 7C          .byte $7C
$D876: 80          .byte $80
$D877: 51 D1        EOR ($D1),Y
$D879: 7C          .byte $7C
$D87A: C0 D2        CPY #D2
$D87C: 00           BRK
$D87D: 7C          .byte $7C
$D87E: 31 D1        AND ($D1),Y
$D880: 7E 80 29     ROR $2980,X
$D883: 31 D1        AND ($D1),Y
$D885: 7C          .byte $7C
$D886: C0 30        CPY #30
$D888: 24 B0        BIT $B0
$D88A: 24 C0        BIT $C0
$D88C: 50 22        BVC $D8B0
$D88E: B0 22        BCS $D8B2
$D890: D2          .byte $D2
$D891: 08           PHP
$D892: 10 C0        BPL $D854
$D894: D6 00        DEC $00,X
$D896: 0C          .byte $0C
$D897: 18           CLC
$D898: 30 60        BMI $D8FA
$D89A: C0 80        CPY #80
$D89C: D5 C0        CMP $C0,X
$D89E: 60           RTS
$D89F: 30 18        BMI $D8B9
$D8A1: 0C          .byte $0C
$D8A2: C0 40        CPY #40
$D8A4: D1 FC        CMP ($FC),Y
$D8A6: C0 D1        CPY #D1
$D8A8: FC          .byte $FC
$D8A9: C0 40        CPY #40
$D8AB: D5 C0        CMP $C0,X
$D8AD: 60           RTS
$D8AE: 30 18        BMI $D8C8
$D8B0: 0C          .byte $0C
$D8B1: 80          .byte $80
$D8B2: D5 0C        CMP $0C,X
$D8B4: 18           CLC
$D8B5: 30 60        BMI $D917
$D8B7: C0 C0        CPY #C0
$D8B9: 20 D1 78     JSR $78D1
$D8BC: 28           PLP
$D8BD: D2          .byte $D2
$D8BE: 0C          .byte $0C
$D8BF: 18           CLC
$D8C0: 80          .byte $80
$D8C1: 24 D1        BIT $D1
$D8C3: 00           BRK
$D8C4: 24 C0        BIT $C0
$D8C6: 20 D3 38     JSR $38D3
$D8C9: 44          .byte $44
$D8CA: 9A           TXS
$D8CB: E2          .byte $E2
$D8CC: AA           TAX
$D8CD: 80          .byte $80
$D8CE: E2          .byte $E2
$D8CF: AA           TAX
$D8D0: D3          .byte $D3
$D8D1: 9E          .byte $9E
$D8D2: 44          .byte $44
$D8D3: 38           SEC
$D8D4: C0 20        CPY #20
$D8D6: D3          .byte $D3
$D8D7: 10 38        BPL $D911
$D8D9: 6C 21 80     JMP $8021      ; -> $8021
$D8DC: D1 FE        CMP ($FE),Y
$D8DE: 41 C0        EOR ($C0,X)
$D8E0: 20 D1 FC     JSR $FCD1      ; -> $FCD1
$D8E3: 33          .byte $33
$D8E4: D1 7C        CMP ($7C),Y
$D8E6: 80          .byte $80
$D8E7: 43          .byte $43
$D8E8: D1 FC        CMP ($FC),Y
$D8EA: C0 20        CPY #20
$D8EC: D3          .byte $D3
$D8ED: 3C          .byte $3C
$D8EE: 66 C6        ROR $C6
$D8F0: 2E 80 2E     ROL $2E80
$D8F3: D3          .byte $D3
$D8F4: C6 66        DEC $66
$D8F6: 3C          .byte $3C
$D8F7: C0 20        CPY #20
$D8F9: D2          .byte $D2
$D8FA: F8           SED
$D8FB: 6C 33 80     JMP $8033      ; -> $8033
$D8FE: 33          .byte $33
$D8FF: D2          .byte $D2
$D900: 6C F8 C0     JMP $C0F8      ; -> $C0F8
$D903: 20 D5 FE     JSR $FED5      ; -> $FED5
$D906: 66 62        ROR $62
$D908: 68           PLA
$D909: 78           SEI
$D90A: 80          .byte $80
$D90B: D5 68        CMP $68,X
$D90D: 60           RTS
$D90E: 62          .byte $62
$D90F: 66 FE        ROR $FE
$D911: C0 20        CPY #20
$D913: D5 FE        CMP $FE,X
$D915: 66 62        ROR $62
$D917: 60           RTS
$D918: 78           SEI
$D919: 80          .byte $80
$D91A: D1 68        CMP ($68),Y
$D91C: 36 D1        ROL $D1,X
$D91E: F0 C0        BEQ $D8E0
$D920: 20 D3 3C     JSR $3CD3
$D923: 66 C2        ROR $C2
$D925: 2E 80 D1     ROL $D180      ; -> $D180
$D928: DE 21 D2     DEC $D221,X
$D92B: 66 3A        ROR $3A
$D92D: C0 20        CPY #20
$D92F: 41 D1        EOR ($D1,X)
$D931: FE 80 51     INC $5180,X
$D934: C0 20        CPY #20
$D936: D1 3C        CMP ($3C),Y
$D938: 42          .byte $42
$D939: 80          .byte $80
$D93A: 42          .byte $42
$D93B: D1 3C        CMP ($3C),Y
$D93D: C0 20        CPY #20
$D93F: D1 1E        CMP ($1E),Y
$D941: 45 80        EOR $80
$D943: D1 0C        CMP ($0C),Y
$D945: 38           SEC
$D946: D1 78        CMP ($78),Y
$D948: C0 20        CPY #20
$D94A: D2          .byte $D2
$D94B: E6 66        INC $66
$D94D: 2A           ROL
$D94E: D1 78        CMP ($78),Y
$D950: 80          .byte $80
$D951: D2          .byte $D2
$D952: 78           SEI
$D953: 6C 23 D1     JMP $D123      ; -> $D123
$D956: E6 C0        INC $C0
$D958: 20 D1 F0     JSR $F0D1      ; -> $F0D1
$D95B: 46 80        LSR $80
$D95D: 26 D3        ROL $D3
$D95F: 62          .byte $62
$D960: 66 FE        ROR $FE
$D962: C0 20        CPY #20
$D964: D2          .byte $D2
$D965: C6 EE        DEC $EE
$D967: 2B          .byte $2B
$D968: D1 D6        CMP ($D6),Y
$D96A: 80          .byte $80
$D96B: D1 D6        CMP ($D6),Y
$D96D: 41 C0        EOR ($C0,X)
$D96F: 20 D5 C6     JSR $C6D5      ; -> $C6D5
$D972: E6 F6        INC $F6
$D974: FE DE 80     INC $80DE,X
$D977: D1 CE        CMP ($CE),Y
$D979: 41 C0        EOR ($C0,X)
$D97B: 20 D2 38     JSR $38D2
$D97E: 6C 31 80     JMP $8031      ; -> $8031
$D981: 31 D2        AND ($D2),Y
$D983: 6C 38 C0     JMP $C038      ; -> $C038
$D986: 20 D1 7C     JSR $7CD1
$D989: 33          .byte $33
$D98A: D1 7C        CMP ($7C),Y
$D98C: 80          .byte $80
$D98D: 46 D1        LSR $D1
$D98F: F0 C0        BEQ $D951
$D991: 20 D1 7C     JSR $7CD1
$D994: 41 80        EOR ($80,X)
$D996: 21 D5        AND ($D5,X)
$D998: D6 DE        DEC $DE,X
$D99A: 7C          .byte $7C
$D99B: 0C          .byte $0C
$D99C: 0E C0 D1     ASL $D1C0      ; -> $D1C0
$D99F: FC          .byte $FC
$D9A0: 33          .byte $33
$D9A1: D1 7E        CMP ($7E),Y
$D9A3: 80          .byte $80
$D9A4: D1 6C        CMP ($6C),Y
$D9A6: 33          .byte $33
$D9A7: D1 E6        CMP ($E6),Y
$D9A9: C0 20        CPY #20
$D9AB: D1 7C        CMP ($7C),Y
$D9AD: 21 D2        AND ($D2,X)
$D9AF: 60           RTS
$D9B0: 38           SEC
$D9B1: 80          .byte $80
$D9B2: D2          .byte $D2
$D9B3: 0C          .byte $0C
$D9B4: 06 21        ASL $21
$D9B6: D1 7C        CMP ($7C),Y
$D9B8: C0 20        CPY #20
$D9BA: E2          .byte $E2
$D9BB: 7E D1 5A     ROR $5AD1,X
$D9BE: 22          .byte $22
$D9BF: 80          .byte $80
$D9C0: 52          .byte $52
$D9C1: C0 20        CPY #20
$D9C3: 51 80        EOR ($80),Y
$D9C5: 31 D2        AND ($D2),Y
$D9C7: EE 38 C0     INC $C038      ; -> $C038
$D9CA: 20 D1 82     JSR $82D1      ; -> $82D1
$D9CD: 41 80        EOR ($80,X)
$D9CF: 21 D3        AND ($D3,X)
$D9D1: 6C 38 10     JMP $1038
$D9D4: C0 20        CPY #20
$D9D6: 41 D1        EOR ($D1,X)
$D9D8: D6 80        DEC $80,X
$D9DA: E2          .byte $E2
$D9DB: D6 D1        DEC $D1,X
$D9DD: FE 2A C0     INC $C02A,X
$D9E0: 20 21 2A     JSR $2A21
$D9E3: D1 38        CMP ($38),Y
$D9E5: 80          .byte $80
$D9E6: D1 38        CMP ($38),Y
$D9E8: 2A           ROL
$D9E9: 21 C0        AND ($C0,X)
$D9EB: 20 43 D1     JSR $D143      ; -> $D143
$D9EE: 24 80        BIT $80
$D9F0: D1 3C        CMP ($3C),Y
$D9F2: 32          .byte $32
$D9F3: D1 3C        CMP ($3C),Y
$D9F5: C0 20        CPY #20
$D9F7: D5 FE        CMP $FE,X
$D9F9: C6 86        DEC $86
$D9FB: 0C          .byte $0C
$D9FC: 18           CLC
$D9FD: 80          .byte $80
$D9FE: D5 30        CMP $30,X
$DA00: 60           RTS
$DA01: C2          .byte $C2
$DA02: C6 FE        DEC $FE
$DA04: C0 20        CPY #20
$DA06: D1 3C        CMP ($3C),Y
$DA08: 44          .byte $44
$DA09: 80          .byte $80
$DA0A: 54          .byte $54
$DA0B: D1 3C        CMP ($3C),Y
$DA0D: C0 20        CPY #20
$DA0F: E2          .byte $E2
$DA10: 40           RTI
$DA11: E2          .byte $E2
$DA12: 20 80 E2     JSR $E280      ; -> $E280
$DA15: 10 E2        BPL $D9F9
$DA17: 08           PHP
$DA18: E2          .byte $E2
$DA19: 04          .byte $04
$DA1A: C0 D2        CPY #D2
$DA1C: 00           BRK
$DA1D: 3C          .byte $3C
$DA1E: 45 80        EOR $80
$DA20: 55 D1        EOR $D1,X
$DA22: 3C          .byte $3C
$DA23: C0 30        CPY #30
$DA25: D1 10        CMP ($10),Y
$DA27: 2C 80 2A     BIT $2A80
$DA2A: 31 C0        AND ($C0),Y
$DA2C: 70 D1        BVS $D9FF
$DA2E: 80          .byte $80
$DA2F: B0 D1        BCS $DA02
$DA31: FE C0 40     INC $40C0,X
$DA34: D3          .byte $D3
$DA35: 10 20        BPL $DA57
$DA37: 30 80        BMI $D9B9
$DA39: D1 30        CMP ($30),Y
$DA3B: C0 80        CPY #80
$DA3D: D3          .byte $D3
$DA3E: 78           SEI
$DA3F: 0C          .byte $0C
$DA40: 7C          .byte $7C
$DA41: 80          .byte $80
$DA42: 38           SEC
$DA43: D1 76        CMP ($76),Y
$DA45: C0 20        CPY #20
$DA47: D1 E0        CMP ($E0),Y
$DA49: 26 D3        ROL $D3
$DA4B: 78           SEI
$DA4C: 6C 66 80     JMP $8066      ; -> $8066
$DA4F: 33          .byte $33
$DA50: D1 DC        CMP ($DC),Y
$DA52: C0 50        CPY #50
$DA54: D3          .byte $D3
$DA55: 7C          .byte $7C
$DA56: C6 C0        DEC $C0
$DA58: 80          .byte $80
$DA59: 2E D2 C6     ROL $C6D2      ; -> $C6D2
$DA5C: 7C          .byte $7C
$DA5D: C0 20        CPY #20
$DA5F: D1 1C        CMP ($1C),Y
$DA61: 25 D3        AND $D3
$DA63: 3C          .byte $3C
$DA64: 6C CC 80     JMP $80CC      ; -> $80CC
$DA67: 38           SEC
$DA68: D1 7E        CMP ($7E),Y
$DA6A: C0 50        CPY #50
$DA6C: D3          .byte $D3
$DA6D: 7C          .byte $7C
$DA6E: C6 FE        DEC $FE
$DA70: 80          .byte $80
$DA71: D1 C0        CMP ($C0),Y
$DA73: 21 D1        AND ($D1,X)
$DA75: 7C          .byte $7C
$DA76: C0 20        CPY #20
$DA78: D6 38        DEC $38,X
$DA7A: 6C 64 60     JMP $6064
$DA7D: F0 60        BEQ $DADF
$DA7F: 80          .byte $80
$DA80: 46 C0        LSR $C0
$DA82: 50 D1        BVC $DA55
$DA84: 76 28        ROR $28,X
$DA86: 80          .byte $80
$DA87: 38           SEC
$DA88: D4          .byte $D4
$DA89: 7C          .byte $7C
$DA8A: 0C          .byte $0C
$DA8B: CC 78 B0     CPY $B078      ; -> $B078
$DA8E: D1 E0        CMP ($E0),Y
$DA90: 26 D3        ROL $D3
$DA92: 6C 76 66     JMP $6676
$DA95: 80          .byte $80
$DA96: 33          .byte $33
$DA97: D1 E6        CMP ($E6),Y
$DA99: C0 20        CPY #20
$DA9B: 22          .byte $22
$DA9C: D2          .byte $D2
$DA9D: 00           BRK
$DA9E: 38           SEC
$DA9F: 22          .byte $22
$DAA0: 80          .byte $80
$DAA1: 32          .byte $32
$DAA2: D1 3C        CMP ($3C),Y
$DAA4: C0 20        CPY #20
$DAA6: 29 D2        AND #D2
$DAA8: 00           BRK
$DAA9: 0E 29 80     ASL $8029      ; -> $8029
$DAAC: 49 23        EOR #23
$DAAE: D1 3C        CMP ($3C),Y
$DAB0: B0 D1        BCS $DA83
$DAB2: E0 26        CPX #26
$DAB4: D3          .byte $D3
$DAB5: 66 6C        ROR $6C
$DAB7: 78           SEI
$DAB8: 80          .byte $80
$DAB9: D4          .byte $D4
$DABA: 78           SEI
$DABB: 6C 66 E6     JMP $E666      ; -> $E666
$DABE: C0 20        CPY #20
$DAC0: D1 70        CMP ($70),Y
$DAC2: 54          .byte $54
$DAC3: 80          .byte $80
$DAC4: 34          .byte $34
$DAC5: D1 7C        CMP ($7C),Y
$DAC7: C0 50        CPY #50
$DAC9: D3          .byte $D3
$DACA: EC FE D6     CPX $D6FE      ; -> $D6FE
$DACD: 80          .byte $80
$DACE: E4 D6        CPX $D6
$DAD0: C0 50        CPY #50
$DAD2: D1 FC        CMP ($FC),Y
$DAD4: 23          .byte $23
$DAD5: 80          .byte $80
$DAD6: 43          .byte $43
$DAD7: C0 50        CPY #50
$DAD9: D1 7C        CMP ($7C),Y
$DADB: 21 80        AND ($80,X)
$DADD: 31 D1        AND ($D1),Y
$DADF: 7C          .byte $7C
$DAE0: C0 50        CPY #50
$DAE2: D1 DC        CMP ($DC),Y
$DAE4: 23          .byte $23
$DAE5: 80          .byte $80
$DAE6: 33          .byte $33
$DAE7: D1 7C        CMP ($7C),Y
$DAE9: 26 D1        ROL $D1
$DAEB: F0 C0        BEQ $DAAD
$DAED: 20 D1 7E     JSR $7ED1
$DAF0: 28           PLP
$DAF1: 80          .byte $80
$DAF2: 38           SEC
$DAF3: D1 7C        CMP ($7C),Y
$DAF5: 25 D1        AND $D1
$DAF7: 1E C0 20     ASL $20C0,X
$DAFA: D3          .byte $D3
$DAFB: DC 76 62     CPY $6276,X
$DAFE: 80          .byte $80
$DAFF: 36 D1        ROL $D1,X
$DB01: F0 C0        BEQ $DAC3
$DB03: 50 D3        BVC $DAD8
$DB05: 7C          .byte $7C
$DB06: C6 60        DEC $60
$DB08: 80          .byte $80
$DB09: D4          .byte $D4
$DB0A: 38           SEC
$DB0B: 0C          .byte $0C
$DB0C: C6 7C        DEC $7C
$DB0E: C0 20        CPY #20
$DB10: D1 10        CMP ($10),Y
$DB12: 24 D1        BIT $D1
$DB14: FC          .byte $FC
$DB15: 24 80        BIT $80
$DB17: 24 D2        BIT $D2
$DB19: 36 1C        ROL $1C,X
$DB1B: C0 50        CPY #50
$DB1D: 38           SEC
$DB1E: 80          .byte $80
$DB1F: 38           SEC
$DB20: D1 7A        CMP ($7A),Y
$DB22: C0 50        CPY #50
$DB24: 33          .byte $33
$DB25: 80          .byte $80
$DB26: 23          .byte $23
$DB27: D2          .byte $D2
$DB28: 3C          .byte $3C
$DB29: 18           CLC
$DB2A: C0 50        CPY #50
$DB2C: 31 80        AND ($80),Y
$DB2E: E2          .byte $E2
$DB2F: D6 D2        DEC $D2,X
$DB31: FE 6C C0     INC $C06C,X
$DB34: 50 D3        BVC $DB09
$DB36: C6 6C        DEC $6C
$DB38: 38           SEC
$DB39: 80          .byte $80
$DB3A: 2C D2 6C     BIT $6CD2
$DB3D: C6 C0        DEC $C0
$DB3F: 50 D1        BVC $DB12
$DB41: 86 21        STX $21
$DB43: 80          .byte $80
$DB44: 31 D4        AND ($D4),Y
$DB46: 7E 06 0C     ROR $0C06,X
$DB49: F8           SED
$DB4A: C0 20        CPY #20
$DB4C: D3          .byte $D3
$DB4D: FE CC 18     INC $18CC,X
$DB50: 80          .byte $80
$DB51: D4          .byte $D4
$DB52: 30 60        BMI $DBB4
$DB54: C6 FE        DEC $FE
$DB56: C0 20        CPY #20
$DB58: D2          .byte $D2
$DB59: 0C          .byte $0C
$DB5A: 08           PHP
$DB5B: 32          .byte $32
$DB5C: D1 30        CMP ($30),Y
$DB5E: 80          .byte $80
$DB5F: D1 30        CMP ($30),Y
$DB61: 32          .byte $32
$DB62: D2          .byte $D2
$DB63: 08           PHP
$DB64: 0C          .byte $0C
$DB65: C0 52        CPY #52
$DB67: A0 52        LDY #52
$DB69: C0 D2        CPY #D2
$DB6B: 30 10        BMI $DB7D
$DB6D: 32          .byte $32
$DB6E: D1 0C        CMP ($0C),Y
$DB70: 80          .byte $80
$DB71: D1 0C        CMP ($0C),Y
$DB73: 32          .byte $32
$DB74: D2          .byte $D2
$DB75: 10 30        BPL $DBA7
$DB77: C0 50        CPY #50
$DB79: D1 32        CMP ($32),Y
$DB7B: 80          .byte $80
$DB7C: D1 4C        CMP ($4C),Y
$DB7E: C0 C0        CPY #C0
$DB80: 70 00        BVS $DB82
$DB82: A9 40        LDA #40
$DB84: 8D 00 01     STA $0100
$DB87: A9 1F        LDA #1F
$DB89: 8D 06 01     STA $0106
$DB8C: A9 F0        LDA #F0
$DB8E: 8D 07 01     STA $0107
$DB91: A5 C0        LDA $C0
$DB93: 85 C1        STA $C1
$DB95: A9 B0        LDA #B0
$DB97: 85 C2        STA $C2
$DB99: A9 DB        LDA #DB
$DB9B: 85 C3        STA $C3
$DB9D: A9 00        LDA #00
$DB9F: 8D 0F 01     STA $010F
$DBA2: A9 10        LDA #10
$DBA4: 8D 0E 01     STA $010E
$DBA7: 20 21 06     JSR $0621
$DBAA: A9 FF        LDA #FF
$DBAC: 8D 01 02     STA $0201
$DBAF: 60           RTS
$DBB0: 00           BRK
$DBB1: 00           BRK
$DBB2: 00           BRK
$DBB3: 00           BRK
$DBB4: 00           BRK
$DBB5: 00           BRK
$DBB6: FF          .byte $FF
$DBB7: FF          .byte $FF
$DBB8: 00           BRK
$DBB9: 00           BRK
$DBBA: 00           BRK
$DBBB: 00           BRK
$DBBC: 00           BRK
$DBBD: 00           BRK
$DBBE: 00           BRK
$DBBF: 00           BRK
$DBC0: 60           RTS
$DBC1: 41 42        EOR ($42,X)
$DBC3: 43          .byte $43
$DBC4: 44          .byte $44
$DBC5: 45 46        EOR $46
$DBC7: 47          .byte $47
$DBC8: FF          .byte $FF
$DBC9: A0 00        LDY #00
$DBCB: B1 C2        LDA ($C2),Y
$DBCD: C9 FF        CMP #FF
$DBCF: F0 21        BEQ $DBF2
$DBD1: C9 20        CMP #20
$DBD3: F0 11        BEQ $DBE6
$DBD5: 38           SEC
$DBD6: E9 21        SBC #21
$DBD8: 0A           ASL
$DBD9: 69 01        ADC #01
$DBDB: 99 20 00     STA $0020,Y
$DBDE: 69 01        ADC #01
$DBE0: 99 40 00     STA $0040,Y
$DBE3: 4C EE DB     JMP $DBEE      ; -> $DBEE
$DBE6: A9 00        LDA #00
$DBE8: 99 20 00     STA $0020,Y
$DBEB: 99 40 00     STA $0040,Y
$DBEE: C8           INY
$DBEF: 4C CB DB     JMP $DBCB      ; -> $DBCB
$DBF2: AD 02 01     LDA $0102
$DBF5: 29 7F        AND #7F
$DBF7: 8D 02 01     STA $0102
$DBFA: 8D 00 20     STA $2000      ; -> PPU_CTRL
$DBFD: AD 09 01     LDA $0109
$DC00: C9 1E        CMP #1E
$DC02: D0 09        BNE $DC0D
$DC04: A9 00        LDA #00
$DC06: 8D 09 01     STA $0109
$DC09: A9 01        LDA #01
$DC0B: 85 11        STA $11
$DC0D: A5 11        LDA $11
$DC0F: F0 09        BEQ $DC1A
$DC11: AD 05 01     LDA $0105
$DC14: 18           CLC
$DC15: 69 10        ADC #10
$DC17: 8D 05 01     STA $0105
$DC1A: AD 05 01     LDA $0105
$DC1D: C9 F0        CMP #F0
$DC1F: 90 05        BCC $DC26
$DC21: A9 00        LDA #00
$DC23: 8D 05 01     STA $0105
$DC26: 20 6C DD     JSR $DD6C      ; -> $DD6C
$DC29: 20 21 80     JSR $8021      ; -> $8021
$DC2C: 8C 0E 01     STY $010E
$DC2F: AD 06 01     LDA $0106
$DC32: 8D 06 20     STA $2006      ; -> PPU_ADDR
$DC35: AD 07 01     LDA $0107
$DC38: 8D 06 20     STA $2006      ; -> PPU_ADDR
$DC3B: A2 00        LDX #00
$DC3D: B5 20        LDA $20,X
$DC3F: 8D 07 20     STA $2007      ; -> PPU_DATA
$DC42: E8           INX
$DC43: EC 0E 01     CPX $010E
$DC46: 90 F5        BCC $DC3D
$DC48: AD 07 01     LDA $0107
$DC4B: 18           CLC
$DC4C: 69 20        ADC #20
$DC4E: 8D 07 01     STA $0107
$DC51: AD 06 01     LDA $0106
$DC54: 69 00        ADC #00
$DC56: 8D 06 01     STA $0106
$DC59: AD 06 01     LDA $0106
$DC5C: 8D 06 20     STA $2006      ; -> PPU_ADDR
$DC5F: AD 07 01     LDA $0107
$DC62: 8D 06 20     STA $2006      ; -> PPU_ADDR
$DC65: A2 00        LDX #00
$DC67: B5 40        LDA $40,X
$DC69: 8D 07 20     STA $2007      ; -> PPU_DATA
$DC6C: E8           INX
$DC6D: EC 0E 01     CPX $010E
$DC70: 90 F5        BCC $DC67
$DC72: AD 04 01     LDA $0104
$DC75: 8D 05 20     STA $2005      ; -> PPU_SCROLL
$DC78: AD 05 01     LDA $0105
$DC7B: 8D 05 20     STA $2005      ; -> PPU_SCROLL
$DC7E: AD 02 01     LDA $0102
$DC81: 09 80        ORA #80
$DC83: 8D 02 01     STA $0102
$DC86: 8D 00 20     STA $2000      ; -> PPU_CTRL
$DC89: 60           RTS
$DC8A: C9 20        CMP #20
$DC8C: F0 10        BEQ $DC9E
$DC8E: 38           SEC
$DC8F: E9 21        SBC #21
$DC91: 0A           ASL
$DC92: 18           CLC
$DC93: 69 01        ADC #01
$DC95: 85 20        STA $20
$DC97: 69 01        ADC #01
$DC99: 85 21        STA $21
$DC9B: 4C A4 DC     JMP $DCA4      ; -> $DCA4
$DC9E: A9 00        LDA #00
$DCA0: 85 20        STA $20
$DCA2: 85 21        STA $21
$DCA4: 20 6C DD     JSR $DD6C      ; -> $DD6C
$DCA7: AD 02 01     LDA $0102
$DCAA: 29 7F        AND #7F
$DCAC: 8D 02 01     STA $0102
$DCAF: 8D 00 20     STA $2000      ; -> PPU_CTRL
$DCB2: 20 21 80     JSR $8021      ; -> $8021
$DCB5: AD 06 01     LDA $0106
$DCB8: 8D 06 20     STA $2006      ; -> PPU_ADDR
$DCBB: AD 07 01     LDA $0107
$DCBE: 8D 06 20     STA $2006      ; -> PPU_ADDR
$DCC1: A5 20        LDA $20
$DCC3: 8D 07 20     STA $2007      ; -> PPU_DATA
$DCC6: AD 07 01     LDA $0107
$DCC9: 18           CLC
$DCCA: 69 20        ADC #20
$DCCC: 8D 07 01     STA $0107
$DCCF: AD 06 01     LDA $0106
$DCD2: 69 00        ADC #00
$DCD4: 8D 06 01     STA $0106
$DCD7: AD 06 01     LDA $0106
$DCDA: 8D 06 20     STA $2006      ; -> PPU_ADDR
$DCDD: AD 07 01     LDA $0107
$DCE0: 8D 06 20     STA $2006      ; -> PPU_ADDR
$DCE3: A5 21        LDA $21
$DCE5: 8D 07 20     STA $2007      ; -> PPU_DATA
$DCE8: AD 04 01     LDA $0104
$DCEB: 8D 05 20     STA $2005      ; -> PPU_SCROLL
$DCEE: AD 05 01     LDA $0105
$DCF1: 8D 05 20     STA $2005      ; -> PPU_SCROLL
$DCF4: AD 02 01     LDA $0102
$DCF7: 09 80        ORA #80
$DCF9: 8D 02 01     STA $0102
$DCFC: 8D 00 20     STA $2000      ; -> PPU_CTRL
$DCFF: 60           RTS
$DD00: A9 12        LDA #12
$DD02: 8D 00 01     STA $0100
$DD05: A9 85        LDA #85
$DD07: 8D 01 01     STA $0101
$DD0A: A5 C0        LDA $C0
$DD0C: 8D 38 01     STA $0138
$DD0F: A9 1D        LDA #1D
$DD11: 8D 39 01     STA $0139
$DD14: A9 DD        LDA #DD
$DD16: 8D 3A 01     STA $013A
$DD19: 20 21 06     JSR $0621
$DD1C: 60           RTS
$DD1D: A5 13        LDA $13
$DD1F: C9 FF        CMP #FF
$DD21: D0 06        BNE $DD29
$DD23: A9 00        LDA #00
$DD25: 8D 01 02     STA $0201
$DD28: 60           RTS
$DD29: C9 0A        CMP #0A
$DD2B: B0 08        BCS $DD35
$DD2D: A9 FF        LDA #FF
$DD2F: 8D 01 02     STA $0201
$DD32: 4C 44 DD     JMP $DD44      ; -> $DD44
$DD35: A9 00        LDA #00
$DD37: 8D 01 02     STA $0201
$DD3A: A5 13        LDA $13
$DD3C: C9 0F        CMP #0F
$DD3E: 90 04        BCC $DD44
$DD40: A9 00        LDA #00
$DD42: 85 13        STA $13
$DD44: E6 13        INC $13
$DD46: A5 11        LDA $11
$DD48: D0 09        BNE $DD53
$DD4A: AD 09 01     LDA $0109
$DD4D: 18           CLC
$DD4E: 69 01        ADC #01
$DD50: 4C 55 DD     JMP $DD55      ; -> $DD55
$DD53: A9 1D        LDA #1D
$DD55: 0A           ASL
$DD56: 0A           ASL
$DD57: 0A           ASL
$DD58: 8D 00 02     STA $0200
$DD5B: A9 00        LDA #00
$DD5D: 8D 02 02     STA $0202
$DD60: A5 12        LDA $12
$DD62: 0A           ASL
$DD63: 0A           ASL
$DD64: 0A           ASL
$DD65: 18           CLC
$DD66: 69 28        ADC #28
$DD68: 8D 03 02     STA $0203
$DD6B: 60           RTS
$DD6C: A9 20        LDA #20
$DD6E: 8D 06 01     STA $0106
$DD71: A9 00        LDA #00
$DD73: 8D 07 01     STA $0107
$DD76: AE 09 01     LDX $0109
$DD79: E0 00        CPX #00
$DD7B: F0 15        BEQ $DD92
$DD7D: AD 07 01     LDA $0107
$DD80: 18           CLC
$DD81: 69 20        ADC #20
$DD83: 8D 07 01     STA $0107
$DD86: AD 06 01     LDA $0106
$DD89: 69 00        ADC #00
$DD8B: 8D 06 01     STA $0106
$DD8E: CA           DEX
$DD8F: 4C 79 DD     JMP $DD79      ; -> $DD79
$DD92: AE 08 01     LDX $0108
$DD95: E0 00        CPX #00
$DD97: F0 15        BEQ $DDAE
$DD99: AD 07 01     LDA $0107
$DD9C: 18           CLC
$DD9D: 69 01        ADC #01
$DD9F: 8D 07 01     STA $0107
$DDA2: AD 06 01     LDA $0106
$DDA5: 69 00        ADC #00
$DDA7: 8D 06 01     STA $0106
$DDAA: CA           DEX
$DDAB: 4C 95 DD     JMP $DD95      ; -> $DD95
$DDAE: 60           RTS
$DDAF: AD 35 DE     LDA $DE35      ; -> $DE35
$DDB2: 85 C2        STA $C2
$DDB4: AD 36 DE     LDA $DE36      ; -> $DE36
$DDB7: 85 C3        STA $C3
$DDB9: 20 C9 DB     JSR $DBC9      ; -> $DBC9
$DDBC: EE 09 01     INC $0109
$DDBF: EE 09 01     INC $0109
$DDC2: AD 37 DE     LDA $DE37      ; -> $DE37
$DDC5: 85 C2        STA $C2
$DDC7: AD 38 DE     LDA $DE38      ; -> $DE38
$DDCA: 85 C3        STA $C3
$DDCC: 20 C9 DB     JSR $DBC9      ; -> $DBC9
$DDCF: EE 09 01     INC $0109
$DDD2: EE 09 01     INC $0109
$DDD5: 60           RTS
$DDD6: A5 15        LDA $15
$DDD8: 18           CLC
$DDD9: 69 02        ADC #02
$DDDB: 0A           ASL
$DDDC: AA           TAX
$DDDD: BD 35 DE     LDA $DE35,X
$DDE0: 85 C2        STA $C2
$DDE2: BD 36 DE     LDA $DE36,X
$DDE5: 85 C3        STA $C3
$DDE7: 20 C9 DB     JSR $DBC9      ; -> $DBC9
$DDEA: 60           RTS
$DDEB: A5 15        LDA $15
$DDED: A8           TAY
$DDEE: 0A           ASL
$DDEF: AA           TAX
$DDF0: BD DA DE     LDA $DEDA,X
$DDF3: 85 C5        STA $C5
$DDF5: BD DB DE     LDA $DEDB,X
$DDF8: 85 C6        STA $C6
$DDFA: BD 1D DE     LDA $DE1D,X
$DDFD: 85 16        STA $16
$DDFF: A0 00        LDY #00
$DE01: B1 C5        LDA ($C5),Y
$DE03: 85 C2        STA $C2
$DE05: C8           INY
$DE06: B1 C5        LDA ($C5),Y
$DE08: 85 C3        STA $C3
$DE0A: C8           INY
$DE0B: 98           TYA
$DE0C: 48           PHA
$DE0D: 20 C9 DB     JSR $DBC9      ; -> $DBC9
$DE10: 68           PLA
$DE11: A8           TAY
$DE12: EE 09 01     INC $0109
$DE15: EE 09 01     INC $0109
$DE18: C4 16        CPY $16
$DE1A: 90 E5        BCC $DE01
$DE1C: 60           RTS
$DE1D: 1E 1E 1C     ASL $1C1E,X
$DE20: 1C          .byte $1C
$DE21: 1C          .byte $1C
$DE22: 1C          .byte $1C
$DE23: A9 6B        LDA #6B
$DE25: 85 C2        STA $C2
$DE27: A9 E4        LDA #E4
$DE29: 85 C3        STA $C3
$DE2B: 20 C9 DB     JSR $DBC9      ; -> $DBC9
$DE2E: EE 09 01     INC $0109
$DE31: EE 09 01     INC $0109
$DE34: 60           RTS
$DE35: 3F          .byte $3F
$DE36: DE 5E DE     DEC $DE5E,X
$DE39: 7D DE 9C     ADC $9CDE,X
$DE3C: DE BB DE     DEC $DEBB,X
$DE3F: 53          .byte $53
$DE40: 55 42        EOR $42,X
$DE42: 4F          .byte $4F
$DE43: 52          .byte $52
$DE44: 28           PLP
$DE45: 52          .byte $52
$DE46: 29 20        AND #20
$DE48: 57          .byte $57
$DE49: 69 6E        ADC #6E
$DE4B: 64          .byte $64
$DE4C: 6F          .byte $6F
$DE4D: 77          .byte $77
$DE4E: 73          .byte $73
$DE4F: 20 32 30     JSR $3032
$DE52: 30 32        BMI $DE86
$DE54: 20 20 20     JSR $2020
$DE57: 20 20 20     JSR $2020
$DE5A: 20 20 20     JSR $2020
$DE5D: FF          .byte $FF
$DE5E: 28           PLP
$DE5F: 43          .byte $43
$DE60: 29 43        AND #43
$DE62: 6F          .byte $6F
$DE63: 70 79        BVS $DEDE
$DE65: 72          .byte $72
$DE66: 69 67        ADC #67
$DE68: 68           PLA
$DE69: 74          .byte $74
$DE6A: 20 53 55     JSR $5553
$DE6D: 42          .byte $42
$DE6E: 4F          .byte $4F
$DE6F: 52          .byte $52
$DE70: 20 32 30     JSR $3032
$DE73: 30 30        BMI $DEA5
$DE75: 2D 32 30     AND $3032
$DE78: 30 32        BMI $DEAC
$DE7A: 2E 20 FF     ROL $FF20      ; -> $FF20
$DE7D: 43          .byte $43
$DE7E: 3A          .byte $3A
$DE7F: 5C          .byte $5C
$DE80: 3E 20 20     ROL $2020,X
$DE83: 20 20 20     JSR $2020
$DE86: 20 20 20     JSR $2020
$DE89: 20 20 20     JSR $2020
$DE8C: 20 20 20     JSR $2020
$DE8F: 20 20 20     JSR $2020
$DE92: 20 20 20     JSR $2020
$DE95: 20 20 20     JSR $2020
$DE98: 20 20 20     JSR $2020
$DE9B: FF          .byte $FF
$DE9C: 44          .byte $44
$DE9D: 3A          .byte $3A
$DE9E: 5C          .byte $5C
$DE9F: 3E 20 20     ROL $2020,X
$DEA2: 20 20 20     JSR $2020
$DEA5: 20 20 20     JSR $2020
$DEA8: 20 20 20     JSR $2020
$DEAB: 20 20 20     JSR $2020
$DEAE: 20 20 20     JSR $2020
$DEB1: 20 20 20     JSR $2020
$DEB4: 20 20 20     JSR $2020
$DEB7: 20 20 20     JSR $2020
$DEBA: FF          .byte $FF
$DEBB: 45 3A        EOR $3A
$DEBD: 5C          .byte $5C
$DEBE: 3E 20 20     ROL $2020,X
$DEC1: 20 20 20     JSR $2020
$DEC4: 20 20 20     JSR $2020
$DEC7: 20 20 20     JSR $2020
$DECA: 20 20 20     JSR $2020
$DECD: 20 20 20     JSR $2020
$DED0: 20 20 20     JSR $2020
$DED3: 20 20 20     JSR $2020
$DED6: 20 20 20     JSR $2020
$DED9: FF          .byte $FF
$DEDA: E0 DE        CPX #DE
$DEDC: CF          .byte $CF
$DEDD: E0 9D        CPX #9D
$DEDF: E2          .byte $E2
$DEE0: FE DE 1D     INC $1DDE,X
$DEE3: DF          .byte $DF
$DEE4: 3C          .byte $3C
$DEE5: DF          .byte $DF
$DEE6: 5B          .byte $5B
$DEE7: DF          .byte $DF
$DEE8: 7A          .byte $7A
$DEE9: DF          .byte $DF
$DEEA: 99 DF B8     STA $B8DF,Y
$DEED: DF          .byte $DF
$DEEE: D7          .byte $D7
$DEEF: DF          .byte $DF
$DEF0: F6 DF        INC $DF,X
$DEF2: 15 E0        ORA $E0,X
$DEF4: 34          .byte $34
$DEF5: E0 53        CPX #53
$DEF7: E0 72        CPX #72
$DEF9: E0 91        CPX #91
$DEFB: E0 B0        CPX #B0
$DEFD: E0 56        CPX #56
$DEFF: 6F          .byte $6F
$DF00: 6C 75 6D     JMP $6D75
$DF03: 65 20        ADC $20
$DF05: 69 6E        ADC #6E
$DF07: 20 64 72     JSR $7264
$DF0A: 69 76        ADC #76
$DF0C: 65 72        ADC $72
$DF0E: 20 63 20     JSR $2063
$DF11: 69 73        ADC #73
$DF13: 20 53 55     JSR $5553
$DF16: 42          .byte $42
$DF17: 4F          .byte $4F
$DF18: 52          .byte $52
$DF19: 5F          .byte $5F
$DF1A: 43          .byte $43
$DF1B: 20 FF 56     JSR $56FF
$DF1E: 6F          .byte $6F
$DF1F: 6C 75 6D     JMP $6D75
$DF22: 65 20        ADC $20
$DF24: 53          .byte $53
$DF25: 65 72        ADC $72
$DF27: 69 61        ADC #61
$DF29: 6C 20 4E     JMP $4E20
$DF2C: 75 6D        ADC $6D,X
$DF2E: 62          .byte $62
$DF2F: 65 72        ADC $72
$DF31: 20 69 73     JSR $7369
$DF34: 20 38 41     JSR $4138
$DF37: 35 35        AND $35,X
$DF39: 20 20 FF     JSR $FF20      ; -> $FF20
$DF3C: 44          .byte $44
$DF3D: 69 72        ADC #72
$DF3F: 65 63        ADC $63
$DF41: 74          .byte $74
$DF42: 6F          .byte $6F
$DF43: 72          .byte $72
$DF44: 79 20 6F     ADC $6F20,Y
$DF47: 66 20        ROR $20
$DF49: 43          .byte $43
$DF4A: 3A          .byte $3A
$DF4B: 5C          .byte $5C
$DF4C: 20 20 20     JSR $2020
$DF4F: 20 20 20     JSR $2020
$DF52: 20 20 20     JSR $2020
$DF55: 20 20 20     JSR $2020
$DF58: 20 20 FF     JSR $FF20      ; -> $FF20
$DF5B: 2E 20 20     ROL $2020
$DF5E: 20 20 20     JSR $2020
$DF61: 20 20 20     JSR $2020
$DF64: 20 20 3C     JSR $3C20
$DF67: 44          .byte $44
$DF68: 49 52        EOR #52
$DF6A: 3E 20 20     ROL $2020,X
$DF6D: 20 20 20     JSR $2020
$DF70: 20 30 36     JSR $3630
$DF73: 2D 31 32     AND $3231
$DF76: 2D 30 31     AND $3130
$DF79: FF          .byte $FF
$DF7A: 2E 2E 20     ROL $202E
$DF7D: 20 20 20     JSR $2020
$DF80: 20 20 20     JSR $2020
$DF83: 20 20 3C     JSR $3C20
$DF86: 44          .byte $44
$DF87: 49 52        EOR #52
$DF89: 3E 20 20     ROL $2020,X
$DF8C: 20 20 20     JSR $2020
$DF8F: 20 30 36     JSR $3630
$DF92: 2D 31 32     AND $3231
$DF95: 2D 30 31     AND $3130
$DF98: FF          .byte $FF
$DF99: 43          .byte $43
$DF9A: 4F          .byte $4F
$DF9B: 4D 4D 41     EOR $414D
$DF9E: 4E 44 20     LSR $2044
$DFA1: 20 43 4F     JSR $4F43
$DFA4: 4D 20 20     EOR $2020
$DFA7: 39 34 2C     AND $2C34,Y
$DFAA: 32          .byte $32
$DFAB: 38           SEC
$DFAC: 32          .byte $32
$DFAD: 20 20 30     JSR $3020
$DFB0: 36 2D        ROL $2D,X
$DFB2: 31 32        AND ($32),Y
$DFB4: 2D 30 31     AND $3130
$DFB7: FF          .byte $FF
$DFB8: 52          .byte $52
$DFB9: 5A          .byte $5A
$DFBA: 4D 20 20     EOR $2020
$DFBD: 20 20 20     JSR $2020
$DFC0: 20 45 58     JSR $5845
$DFC3: 45 20        EOR $20
$DFC5: 20 31 36     JSR $3631
$DFC8: 2C 32 32     BIT $3232
$DFCB: 30 20        BMI $DFED
$DFCD: 20 30 36     JSR $3630
$DFD0: 2D 32 30     AND $3032
$DFD3: 2D 30 31     AND $3130
$DFD6: FF          .byte $FF
$DFD7: 57          .byte $57
$DFD8: 42          .byte $42
$DFD9: 20 20 20     JSR $2020
$DFDC: 20 20 20     JSR $2020
$DFDF: 20 45 58     JSR $5845
$DFE2: 45 20        EOR $20
$DFE4: 20 33 32     JSR $3233
$DFE7: 2C 33 30     BIT $3033
$DFEA: 30 20        BMI $E00C
$DFEC: 20 30 37     JSR $3730
$DFEF: 2D 32 31     AND $3132
$DFF2: 2D 30 31     AND $3130
$DFF5: FF          .byte $FF
$DFF6: 4B          .byte $4B
$DFF7: 45 59        EOR $59
$DFF9: 20 20 20     JSR $2020
$DFFC: 20 20 20     JSR $2020
$DFFF: 45 58        EOR $58
$E001: 45 20        EOR $20
$E003: 20 31 30     JSR $3031
$E006: 2C 30 31     BIT $3130
$E009: 30 20        BMI $E02B
$E00B: 20 31 30     JSR $3031
$E00E: 2D 31 30     AND $3031
$E011: 2D 30 31     AND $3130
$E014: FF          .byte $FF
$E015: 47          .byte $47
$E016: 42          .byte $42
$E017: 41 53        EOR ($53,X)
$E019: 49 43        EOR #43
$E01B: 20 20 20     JSR $2020
$E01E: 45 58        EOR $58
$E020: 45 20        EOR $20
$E022: 20 31 32     JSR $3231
$E025: 2C 33 30     BIT $3033
$E028: 32          .byte $32
$E029: 20 20 31     JSR $3120
$E02C: 30 2D        BMI $E05B
$E02E: 31 35        AND ($35),Y
$E030: 2D 30 31     AND $3130
$E033: FF          .byte $FF
$E034: 44          .byte $44
$E035: 52          .byte $52
$E036: 41 57        EOR ($57,X)
$E038: 20 20 20     JSR $2020
$E03B: 20 20 45     JSR $4520
$E03E: 58           CLI
$E03F: 45 20        EOR $20
$E041: 20 31 30     JSR $3031
$E044: 2C 30 30     BIT $3030
$E047: 30 20        BMI $E069
$E049: 20 31 30     JSR $3031
$E04C: 2D 31 35     AND $3531
$E04F: 2D 30 31     AND $3130
$E052: FF          .byte $FF
$E053: 43          .byte $43
$E054: 41 4C        EOR ($4C,X)
$E056: 42          .byte $42
$E057: 4F          .byte $4F
$E058: 41 52        EOR ($52,X)
$E05A: 44          .byte $44
$E05B: 20 45 58     JSR $5845
$E05E: 45 20        EOR $20
$E060: 20 31 30     JSR $3031
$E063: 2C 33 30     BIT $3033
$E066: 33          .byte $33
$E067: 20 20 31     JSR $3120
$E06A: 30 2D        BMI $E099
$E06C: 32          .byte $32
$E06D: 33          .byte $33
$E06E: 2D 30 31     AND $3130
$E071: FF          .byte $FF
$E072: 41 42        EOR ($42,X)
$E074: 43          .byte $43
$E075: 20 20 20     JSR $2020
$E078: 20 20 20     JSR $2020
$E07B: 45 58        EOR $58
$E07D: 45 20        EOR $20
$E07F: 20 31 36     JSR $3631
$E082: 2C 33 30     BIT $3033
$E085: 35 20        AND $20,X
$E087: 20 31 32     JSR $3231
$E08A: 2D 32 39     AND $3932
$E08D: 2D 30 31     AND $3130
$E090: FF          .byte $FF
$E091: 20 20 20     JSR $2020
$E094: 38           SEC
$E095: 20 66 69     JSR $6966
$E098: 6C 65 28     JMP $2865
$E09B: 73          .byte $73
$E09C: 29 20        AND #20
$E09E: 20 20 32     JSR $3220
$E0A1: 30 31        BMI $E0D4
$E0A3: 2C 37 32     BIT $3237
$E0A6: 32          .byte $32
$E0A7: 20 62 79     JSR $7962
$E0AA: 74          .byte $74
$E0AB: 65 73        ADC $73
$E0AD: 20 20 FF     JSR $FF20      ; -> $FF20
$E0B0: 20 20 20     JSR $2020
$E0B3: 32          .byte $32
$E0B4: 20 64 69     JSR $6964
$E0B7: 72          .byte $72
$E0B8: 28           PLP
$E0B9: 73          .byte $73
$E0BA: 29 20        AND #20
$E0BC: 20 20 32     JSR $3220
$E0BF: 30 30        BMI $E0F1
$E0C1: 20 62 79     JSR $7962
$E0C4: 74          .byte $74
$E0C5: 65 73        ADC $73
$E0C7: 20 66 72     JSR $7266
$E0CA: 65 65        ADC $65
$E0CC: 20 20 FF     JSR $FF20      ; -> $FF20
$E0CF: EB          .byte $EB
$E0D0: E0 0A        CPX #0A
$E0D2: E1 29        SBC ($29,X)
$E0D4: E1 48        SBC ($48,X)
$E0D6: E1 67        SBC ($67,X)
$E0D8: E1 86        SBC ($86,X)
$E0DA: E1 A5        SBC ($A5,X)
$E0DC: E1 C4        SBC ($C4,X)
$E0DE: E1 E3        SBC ($E3,X)
$E0E0: E1 02        SBC ($02,X)
$E0E2: E2          .byte $E2
$E0E3: 21 E2        AND ($E2,X)
$E0E5: 40           RTI
$E0E6: E2          .byte $E2
$E0E7: 5F          .byte $5F
$E0E8: E2          .byte $E2
$E0E9: 7E E2 56     ROR $56E2,X
$E0EC: 6F          .byte $6F
$E0ED: 6C 75 6D     JMP $6D75
$E0F0: 65 20        ADC $20
$E0F2: 69 6E        ADC #6E
$E0F4: 20 64 72     JSR $7264
$E0F7: 69 76        ADC #76
$E0F9: 65 72        ADC $72
$E0FB: 20 64 20     JSR $2064
$E0FE: 69 73        ADC #73
$E100: 20 53 55     JSR $5553
$E103: 42          .byte $42
$E104: 4F          .byte $4F
$E105: 52          .byte $52
$E106: 5F          .byte $5F
$E107: 44          .byte $44
$E108: 20 FF 56     JSR $56FF
$E10B: 6F          .byte $6F
$E10C: 6C 75 6D     JMP $6D75
$E10F: 65 20        ADC $20
$E111: 53          .byte $53
$E112: 65 72        ADC $72
$E114: 69 61        ADC #61
$E116: 6C 20 4E     JMP $4E20
$E119: 75 6D        ADC $6D,X
$E11B: 62          .byte $62
$E11C: 65 72        ADC $72
$E11E: 20 69 73     JSR $7369
$E121: 20 38 42     JSR $4238
$E124: 36 36        ROL $36,X
$E126: 20 20 FF     JSR $FF20      ; -> $FF20
$E129: 44          .byte $44
$E12A: 69 72        ADC #72
$E12C: 65 63        ADC $63
$E12E: 74          .byte $74
$E12F: 6F          .byte $6F
$E130: 72          .byte $72
$E131: 79 20 6F     ADC $6F20,Y
$E134: 66 20        ROR $20
$E136: 44          .byte $44
$E137: 3A          .byte $3A
$E138: 5C          .byte $5C
$E139: 20 20 20     JSR $2020
$E13C: 20 20 20     JSR $2020
$E13F: 20 20 20     JSR $2020
$E142: 20 20 20     JSR $2020
$E145: 20 20 FF     JSR $FF20      ; -> $FF20
$E148: 2E 20 20     ROL $2020
$E14B: 20 20 20     JSR $2020
$E14E: 20 20 20     JSR $2020
$E151: 20 20 3C     JSR $3C20
$E154: 44          .byte $44
$E155: 49 52        EOR #52
$E157: 3E 20 20     ROL $2020,X
$E15A: 20 20 20     JSR $2020
$E15D: 20 30 36     JSR $3630
$E160: 2D 31 32     AND $3231
$E163: 2D 30 31     AND $3130
$E166: FF          .byte $FF
$E167: 2E 2E 20     ROL $202E
$E16A: 20 20 20     JSR $2020
$E16D: 20 20 20     JSR $2020
$E170: 20 20 3C     JSR $3C20
$E173: 44          .byte $44
$E174: 49 52        EOR #52
$E176: 3E 20 20     ROL $2020,X
$E179: 20 20 20     JSR $2020
$E17C: 20 30 36     JSR $3630
$E17F: 2D 31 32     AND $3231
$E182: 2D 30 31     AND $3130
$E185: FF          .byte $FF
$E186: 43          .byte $43
$E187: 41 52        EOR ($52,X)
$E189: 44          .byte $44
$E18A: 20 20 20     JSR $2020
$E18D: 20 20 45     JSR $4520
$E190: 58           CLI
$E191: 45 20        EOR $20
$E193: 20 31 36     JSR $3631
$E196: 2C 33 32     BIT $3233
$E199: 33          .byte $33
$E19A: 20 20 30     JSR $3020
$E19D: 36 2D        ROL $2D,X
$E19F: 31 32        AND ($32),Y
$E1A1: 2D 30 31     AND $3130
$E1A4: FF          .byte $FF
$E1A5: 4D 49 4E     EOR $4E49
$E1A8: 45 20        EOR $20
$E1AA: 20 20 20     JSR $2020
$E1AD: 20 45 58     JSR $5845
$E1B0: 45 20        EOR $20
$E1B2: 20 31 37     JSR $3731
$E1B5: 2C 33 31     BIT $3133
$E1B8: 30 20        BMI $E1DA
$E1BA: 20 30 36     JSR $3630
$E1BD: 2D 32 31     AND $3132
$E1C0: 2D 30 31     AND $3130
$E1C3: FF          .byte $FF
$E1C4: 52          .byte $52
$E1C5: 49 43        EOR #43
$E1C7: 48           PHA
$E1C8: 20 20 20     JSR $2020
$E1CB: 20 20 45     JSR $4520
$E1CE: 58           CLI
$E1CF: 45 20        EOR $20
$E1D1: 20 31 36     JSR $3631
$E1D4: 2C 32 32     BIT $3232
$E1D7: 30 20        BMI $E1F9
$E1D9: 20 30 36     JSR $3630
$E1DC: 2D 33 30     AND $3033
$E1DF: 2D 30 31     AND $3130
$E1E2: FF          .byte $FF
$E1E3: 47          .byte $47
$E1E4: 52          .byte $52
$E1E5: 41 50        EOR ($50,X)
$E1E7: 48           PHA
$E1E8: 20 20 20     JSR $2020
$E1EB: 20 45 58     JSR $5845
$E1EE: 45 20        EOR $20
$E1F0: 20 33 32     JSR $3233
$E1F3: 2C 33 30     BIT $3033
$E1F6: 30 20        BMI $E218
$E1F8: 20 30 37     JSR $3730
$E1FB: 2D 31 35     AND $3531
$E1FE: 2D 30 31     AND $3130
$E201: FF          .byte $FF
$E202: 41 50        EOR ($50,X)
$E204: 50 4C        BVC $E252
$E206: 45 20        EOR $20
$E208: 20 20 20     JSR $2020
$E20B: 45 58        EOR $58
$E20D: 45 20        EOR $20
$E20F: 20 31 30     JSR $3031
$E212: 2C 30 31     BIT $3130
$E215: 30 20        BMI $E237
$E217: 20 30 38     JSR $3830
$E21A: 2D 31 32     AND $3231
$E21D: 2D 30 31     AND $3130
$E220: FF          .byte $FF
$E221: 4D 41 47     EOR $4741
$E224: 49 43        EOR #43
$E226: 20 20 20     JSR $2020
$E229: 20 45 58     JSR $5845
$E22C: 45 20        EOR $20
$E22E: 20 31 36     JSR $3631
$E231: 2C 33 30     BIT $3033
$E234: 35 20        AND $20,X
$E236: 20 30 39     JSR $3930
$E239: 2D 32 32     AND $3232
$E23C: 2D 30 31     AND $3130
$E23F: FF          .byte $FF
$E240: 45 4C        EOR $4C
$E242: 45 50        EOR $50
$E244: 48           PHA
$E245: 41 4E        EOR ($4E,X)
$E247: 54          .byte $54
$E248: 20 45 58     JSR $5845
$E24B: 45 20        EOR $20
$E24D: 20 31 37     JSR $3731
$E250: 2C 33 33     BIT $3333
$E253: 33          .byte $33
$E254: 20 20 31     JSR $3120
$E257: 32          .byte $32
$E258: 2D 31 35     AND $3531
$E25B: 2D 30 31     AND $3130
$E25E: FF          .byte $FF
$E25F: 20 20 20     JSR $2020
$E262: 37          .byte $37
$E263: 20 66 69     JSR $6966
$E266: 6C 65 28     JMP $2865
$E269: 73          .byte $73
$E26A: 29 20        AND #20
$E26C: 20 20 31     JSR $3120
$E26F: 32          .byte $32
$E270: 35 2C        AND $2C,X
$E272: 38           SEC
$E273: 30 31        BMI $E2A6
$E275: 20 62 79     JSR $7962
$E278: 74          .byte $74
$E279: 65 73        ADC $73
$E27B: 20 20 FF     JSR $FF20      ; -> $FF20
$E27E: 20 20 20     JSR $2020
$E281: 32          .byte $32
$E282: 20 64 69     JSR $6964
$E285: 72          .byte $72
$E286: 28           PLP
$E287: 73          .byte $73
$E288: 29 20        AND #20
$E28A: 20 20 20     JSR $2020
$E28D: 31 30        AND ($30),Y
$E28F: 20 62 79     JSR $7962
$E292: 74          .byte $74
$E293: 65 73        ADC $73
$E295: 20 66 72     JSR $7266
$E298: 65 65        ADC $65
$E29A: 20 20 FF     JSR $FF20      ; -> $FF20
$E29D: B9 E2 D8     LDA $D8E2,Y
$E2A0: E2          .byte $E2
$E2A1: F7          .byte $F7
$E2A2: E2          .byte $E2
$E2A3: 16 E3        ASL $E3,X
$E2A5: 35 E3        AND $E3,X
$E2A7: 54          .byte $54
$E2A8: E3          .byte $E3
$E2A9: 73          .byte $73
$E2AA: E3          .byte $E3
$E2AB: 92          .byte $92
$E2AC: E3          .byte $E3
$E2AD: B1 E3        LDA ($E3),Y
$E2AF: D0 E3        BNE $E294
$E2B1: EF          .byte $EF
$E2B2: E3          .byte $E3
$E2B3: 0E E4 2D     ASL $2DE4
$E2B6: E4 4C        CPX $4C
$E2B8: E4 56        CPX $56
$E2BA: 6F          .byte $6F
$E2BB: 6C 75 6D     JMP $6D75
$E2BE: 65 20        ADC $20
$E2C0: 69 6E        ADC #6E
$E2C2: 20 64 72     JSR $7264
$E2C5: 69 76        ADC #76
$E2C7: 65 72        ADC $72
$E2C9: 20 63 20     JSR $2063
$E2CC: 69 73        ADC #73
$E2CE: 20 53 55     JSR $5553
$E2D1: 42          .byte $42
$E2D2: 4F          .byte $4F
$E2D3: 52          .byte $52
$E2D4: 5F          .byte $5F
$E2D5: 45 20        EOR $20
$E2D7: FF          .byte $FF
$E2D8: 56 6F        LSR $6F,X
$E2DA: 6C 75 6D     JMP $6D75
$E2DD: 65 20        ADC $20
$E2DF: 53          .byte $53
$E2E0: 65 72        ADC $72
$E2E2: 69 61        ADC #61
$E2E4: 6C 20 4E     JMP $4E20
$E2E7: 75 6D        ADC $6D,X
$E2E9: 62          .byte $62
$E2EA: 65 72        ADC $72
$E2EC: 20 69 73     JSR $7369
$E2EF: 20 37 42     JSR $4237
$E2F2: 31 36        AND ($36),Y
$E2F4: 20 20 FF     JSR $FF20      ; -> $FF20
$E2F7: 44          .byte $44
$E2F8: 69 72        ADC #72
$E2FA: 65 63        ADC $63
$E2FC: 74          .byte $74
$E2FD: 6F          .byte $6F
$E2FE: 72          .byte $72
$E2FF: 79 20 6F     ADC $6F20,Y
$E302: 66 20        ROR $20
$E304: 45 3A        EOR $3A
$E306: 5C          .byte $5C
$E307: 20 20 20     JSR $2020
$E30A: 20 20 20     JSR $2020
$E30D: 20 20 20     JSR $2020
$E310: 20 20 20     JSR $2020
$E313: 20 20 FF     JSR $FF20      ; -> $FF20
$E316: 2E 20 20     ROL $2020
$E319: 20 20 20     JSR $2020
$E31C: 20 20 20     JSR $2020
$E31F: 20 20 3C     JSR $3C20
$E322: 44          .byte $44
$E323: 49 52        EOR #52
$E325: 3E 20 20     ROL $2020,X
$E328: 20 20 20     JSR $2020
$E32B: 20 30 36     JSR $3630
$E32E: 2D 31 32     AND $3231
$E331: 2D 30 31     AND $3130
$E334: FF          .byte $FF
$E335: 2E 2E 20     ROL $202E
$E338: 20 20 20     JSR $2020
$E33B: 20 20 20     JSR $2020
$E33E: 20 20 3C     JSR $3C20
$E341: 44          .byte $44
$E342: 49 52        EOR #52
$E344: 3E 20 20     ROL $2020,X
$E347: 20 20 20     JSR $2020
$E34A: 20 30 36     JSR $3630
$E34D: 2D 31 32     AND $3231
$E350: 2D 30 31     AND $3130
$E353: FF          .byte $FF
$E354: 45 44        EOR $44
$E356: 49 54        EOR #54
$E358: 20 20 20     JSR $2020
$E35B: 20 20 45     JSR $4520
$E35E: 58           CLI
$E35F: 45 20        EOR $20
$E361: 20 33 32     JSR $3233
$E364: 2C 31 36     BIT $3631
$E367: 38           SEC
$E368: 20 20 30     JSR $3020
$E36B: 38           SEC
$E36C: 2D 32 32     AND $3232
$E36F: 2D 30 31     AND $3130
$E372: FF          .byte $FF
$E373: 43          .byte $43
$E374: 41 4C        EOR ($4C,X)
$E376: 45 4E        EOR $4E
$E378: 44          .byte $44
$E379: 41 52        EOR ($52,X)
$E37B: 20 45 58     JSR $5845
$E37E: 45 20        EOR $20
$E380: 20 30 33     JSR $3330
$E383: 2C 31 30     BIT $3031
$E386: 37          .byte $37
$E387: 20 20 31     JSR $3120
$E38A: 32          .byte $32
$E38B: 2D 31 32     AND $3231
$E38E: 2D 30 31     AND $3130
$E391: FF          .byte $FF
$E392: 4B          .byte $4B
$E393: 45 59        EOR $59
$E395: 53          .byte $53
$E396: 50 45        BVC $E3DD
$E398: 45 44        EOR $44
$E39A: 20 45 58     JSR $5845
$E39D: 45 20        EOR $20
$E39F: 20 30 32     JSR $3230
$E3A2: 2C 31 37     BIT $3731
$E3A5: 30 20        BMI $E3C7
$E3A7: 20 31 32     JSR $3231
$E3AA: 2D 31 32     AND $3231
$E3AD: 2D 30 31     AND $3130
$E3B0: FF          .byte $FF
$E3B1: 4D 45 53     EOR $5345
$E3B4: 53          .byte $53
$E3B5: 41 47        EOR ($47,X)
$E3B7: 45 20        EOR $20
$E3B9: 20 45 58     JSR $5845
$E3BC: 45 20        EOR $20
$E3BE: 20 30 33     JSR $3330
$E3C1: 2C 31 38     BIT $3831
$E3C4: 35 20        AND $20,X
$E3C6: 20 31 32     JSR $3231
$E3C9: 2D 32 30     AND $3032
$E3CC: 2D 30 31     AND $3130
$E3CF: FF          .byte $FF
$E3D0: 4D 55 53     EOR $5355
$E3D3: 42          .byte $42
$E3D4: 4F          .byte $4F
$E3D5: 41 52        EOR ($52,X)
$E3D7: 44          .byte $44
$E3D8: 20 45 58     JSR $5845
$E3DB: 45 20        EOR $20
$E3DD: 20 30 33     JSR $3330
$E3E0: 2C 32 32     BIT $3232
$E3E3: 30 20        BMI $E405
$E3E5: 20 31 32     JSR $3231
$E3E8: 2D 32 37     AND $3732
$E3EB: 2D 30 31     AND $3130
$E3EE: FF          .byte $FF
$E3EF: 4D 55 53     EOR $5355
$E3F2: 49 43        EOR #43
$E3F4: 20 20 20     JSR $2020
$E3F7: 20 45 58     JSR $5845
$E3FA: 45 20        EOR $20
$E3FC: 20 30 32     JSR $3230
$E3FF: 2C 32 37     BIT $3732
$E402: 30 20        BMI $E424
$E404: 20 31 32     JSR $3231
$E407: 2D 32 38     AND $3832
$E40A: 2D 30 31     AND $3130
$E40D: FF          .byte $FF
$E40E: 54          .byte $54
$E40F: 45 4D        EOR $4D
$E411: 50 20        BVC $E433
$E413: 20 20 20     JSR $2020
$E416: 20 54 4D     JSR $4D54
$E419: 50 20        BVC $E43B
$E41B: 20 20 20     JSR $2020
$E41E: 20 20 31     JSR $3120
$E421: 30 20        BMI $E443
$E423: 20 31 32     JSR $3231
$E426: 2D 32 38     AND $3832
$E429: 2D 30 31     AND $3130
$E42C: FF          .byte $FF
$E42D: 20 20 20     JSR $2020
$E430: 37          .byte $37
$E431: 20 66 69     JSR $6966
$E434: 6C 65 28     JMP $2865
$E437: 73          .byte $73
$E438: 29 20        AND #20
$E43A: 20 20 34     JSR $3420
$E43D: 36 2C        ROL $2C,X
$E43F: 31 33        AND ($33),Y
$E441: 30 20        BMI $E463
$E443: 20 62 79     JSR $7962
$E446: 74          .byte $74
$E447: 65 73        ADC $73
$E449: 20 20 FF     JSR $FF20      ; -> $FF20
$E44C: 20 20 20     JSR $2020
$E44F: 32          .byte $32
$E450: 20 64 69     JSR $6964
$E453: 72          .byte $72
$E454: 28           PLP
$E455: 73          .byte $73
$E456: 29 20        AND #20
$E458: 20 20 20     JSR $2020
$E45B: 31 35        AND ($35),Y
$E45D: 20 62 79     JSR $7962
$E460: 74          .byte $74
$E461: 65 73        ADC $73
$E463: 20 66 72     JSR $7266
$E466: 65 65        ADC $65
$E468: 20 20 FF     JSR $FF20      ; -> $FF20
$E46B: 42          .byte $42
$E46C: 61 64        ADC ($64,X)
$E46E: 20 63 6F     JSR $6F63
$E471: 6D 6D 61     ADC $616D
$E474: 6E 64 20     ROR $2064
$E477: 6F          .byte $6F
$E478: 72          .byte $72
$E479: 20 66 69     JSR $6966
$E47C: 6C 65 20     JMP $2065
$E47F: 6E 61 6D     ROR $6D61
$E482: 65 20        ADC $20
$E484: 20 20 20     JSR $2020
$E487: 20 20 FF     JSR $FF20      ; -> $FF20
$E48A: A2 00        LDX #00
$E48C: B5 40        LDA $40,X
$E48E: C9 20        CMP #20
$E490: D0 0A        BNE $E49C
$E492: E8           INX
$E493: E4 12        CPX $12
$E495: 90 F5        BCC $E48C
$E497: A9 00        LDA #00
$E499: 85 20        STA $20
$E49B: 60           RTS
$E49C: A0 00        LDY #00
$E49E: B5 40        LDA $40,X
$E4A0: C9 20        CMP #20
$E4A2: F0 19        BEQ $E4BD
$E4A4: C9 41        CMP #41
$E4A6: 90 06        BCC $E4AE
$E4A8: C9 5B        CMP #5B
$E4AA: B0 02        BCS $E4AE
$E4AC: 69 20        ADC #20
$E4AE: 99 20 00     STA $0020,Y
$E4B1: C8           INY
$E4B2: E8           INX
$E4B3: E4 12        CPX $12
$E4B5: 90 E7        BCC $E49E
$E4B7: A9 00        LDA #00
$E4B9: 99 20 00     STA $0020,Y
$E4BC: 60           RTS
$E4BD: B5 40        LDA $40,X
$E4BF: C9 20        CMP #20
$E4C1: D0 0B        BNE $E4CE
$E4C3: E8           INX
$E4C4: E4 12        CPX $12
$E4C6: 90 F5        BCC $E4BD
$E4C8: A9 00        LDA #00
$E4CA: 99 20 00     STA $0020,Y
$E4CD: 60           RTS
$E4CE: A9 FF        LDA #FF
$E4D0: 85 20        STA $20
$E4D2: 60           RTS
$E4D3: A9 1D        LDA #1D
$E4D5: 85 C2        STA $C2
$E4D7: A9 E5        LDA #E5
$E4D9: 85 C3        STA $C3
$E4DB: A2 00        LDX #00
$E4DD: A0 00        LDY #00
$E4DF: B5 20        LDA $20,X
$E4E1: C9 00        CMP #00
$E4E3: D0 07        BNE $E4EC
$E4E5: B1 C2        LDA ($C2),Y
$E4E7: C9 00        CMP #00
$E4E9: D0 0A        BNE $E4F5
$E4EB: 60           RTS
$E4EC: D1 C2        CMP ($C2),Y
$E4EE: D0 05        BNE $E4F5
$E4F0: E8           INX
$E4F1: C8           INY
$E4F2: 4C DF E4     JMP $E4DF      ; -> $E4DF
$E4F5: A2 00        LDX #00
$E4F7: B1 C2        LDA ($C2),Y
$E4F9: F0 08        BEQ $E503
$E4FB: C9 FF        CMP #FF
$E4FD: F0 18        BEQ $E517
$E4FF: C8           INY
$E500: 4C F7 E4     JMP $E4F7      ; -> $E4F7
$E503: C8           INY
$E504: 98           TYA
$E505: 18           CLC
$E506: 65 C2        ADC $C2
$E508: 85 C2        STA $C2
$E50A: A5 C3        LDA $C3
$E50C: 69 00        ADC #00
$E50E: 85 C3        STA $C3
$E510: A0 00        LDY #00
$E512: E6 14        INC $14
$E514: 4C DF E4     JMP $E4DF      ; -> $E4DF
$E517: A9 01        LDA #01
$E519: 60           RTS
$E51A: A9 01        LDA #01
$E51C: 60           RTS
$E51D: 64          .byte $64
$E51E: 69 72        ADC #72
$E520: 00           BRK
$E521: 63          .byte $63
$E522: 6C 73 00     JMP $0073
$E525: 76 65        ROR $65,X
$E527: 72          .byte $72
$E528: 00           BRK
$E529: 63          .byte $63
$E52A: 3A          .byte $3A
$E52B: 00           BRK
$E52C: 64          .byte $64
$E52D: 3A          .byte $3A
$E52E: 00           BRK
$E52F: 65 3A        ADC $3A
$E531: 00           BRK
$E532: 65 78        ADC $78
$E534: 69 74        ADC #74
$E536: 00           BRK
$E537: 63          .byte $63
$E538: 6F          .byte $6F
$E539: 6D 6D 61     ADC $616D
$E53C: 6E 64 00     ROR $0064
$E53F: 63          .byte $63
$E540: 6F          .byte $6F
$E541: 6D 6D 61     ADC $616D
$E544: 6E 64 2E     ROR $2E64
$E547: 63          .byte $63
$E548: 6F          .byte $6F
$E549: 6D 00 77     ADC $7700
$E54C: 62          .byte $62
$E54D: 00           BRK
$E54E: 77          .byte $77
$E54F: 62          .byte $62
$E550: 2E 65 78     ROL $7865
$E553: 65 00        ADC $00
$E555: 72          .byte $72
$E556: 7A          .byte $7A
$E557: 6D 00 72     ADC $7200
$E55A: 7A          .byte $7A
$E55B: 6D 2E 65     ADC $652E
$E55E: 78           SEI
$E55F: 65 00        ADC $00
$E561: 65 64        ADC $64
$E563: 69 74        ADC #74
$E565: 00           BRK
$E566: 65 64        ADC $64
$E568: 69 74        ADC #74
$E56A: 2E 65 78     ROL $7865
$E56D: 65 00        ADC $00
$E56F: 6B          .byte $6B
$E570: 65 79        ADC $79
$E572: 00           BRK
$E573: 6B          .byte $6B
$E574: 65 79        ADC $79
$E576: 2E 65 78     ROL $7865
$E579: 65 00        ADC $00
$E57B: 67          .byte $67
$E57C: 62          .byte $62
$E57D: 61 73        ADC ($73,X)
$E57F: 69 63        ADC #63
$E581: 00           BRK
$E582: 67          .byte $67
$E583: 62          .byte $62
$E584: 61 73        ADC ($73,X)
$E586: 69 63        ADC #63
$E588: 2E 65 78     ROL $7865
$E58B: 65 00        ADC $00
$E58D: 63          .byte $63
$E58E: 61 6C        ADC ($6C,X)
$E590: 62          .byte $62
$E591: 6F          .byte $6F
$E592: 61 72        ADC ($72,X)
$E594: 64          .byte $64
$E595: 00           BRK
$E596: 63          .byte $63
$E597: 61 6C        ADC ($6C,X)
$E599: 62          .byte $62
$E59A: 6F          .byte $6F
$E59B: 61 72        ADC ($72,X)
$E59D: 64          .byte $64
$E59E: 2E 65 78     ROL $7865
$E5A1: 65 00        ADC $00
$E5A3: 63          .byte $63
$E5A4: 61 72        ADC ($72,X)
$E5A6: 64          .byte $64
$E5A7: 00           BRK
$E5A8: 63          .byte $63
$E5A9: 61 72        ADC ($72,X)
$E5AB: 64          .byte $64
$E5AC: 2E 65 78     ROL $7865
$E5AF: 65 00        ADC $00
$E5B1: 67          .byte $67
$E5B2: 72          .byte $72
$E5B3: 61 70        ADC ($70,X)
$E5B5: 68           PLA
$E5B6: 00           BRK
$E5B7: 67          .byte $67
$E5B8: 72          .byte $72
$E5B9: 61 70        ADC ($70,X)
$E5BB: 68           PLA
$E5BC: 2E 65 78     ROL $7865
$E5BF: 65 00        ADC $00
$E5C1: 6D 61 67     ADC $6761
$E5C4: 69 63        ADC #63
$E5C6: 00           BRK
$E5C7: 6D 61 67     ADC $6761
$E5CA: 69 63        ADC #63
$E5CC: 2E 65 78     ROL $7865
$E5CF: 65 00        ADC $00
$E5D1: 6D 75 73     ADC $7375
$E5D4: 62          .byte $62
$E5D5: 6F          .byte $6F
$E5D6: 61 72        ADC ($72,X)
$E5D8: 64          .byte $64
$E5D9: 00           BRK
$E5DA: 6D 75 73     ADC $7375
$E5DD: 62          .byte $62
$E5DE: 6F          .byte $6F
$E5DF: 61 72        ADC ($72,X)
$E5E1: 64          .byte $64
$E5E2: 2E 65 78     ROL $7865
$E5E5: 65 00        ADC $00
$E5E7: 65 6C        ADC $6C
$E5E9: 65 70        ADC $70
$E5EB: 68           PLA
$E5EC: 61 6E        ADC ($6E,X)
$E5EE: 74          .byte $74
$E5EF: 00           BRK
$E5F0: 65 6C        ADC $6C
$E5F2: 65 70        ADC $70
$E5F4: 68           PLA
$E5F5: 61 6E        ADC ($6E,X)
$E5F7: 74          .byte $74
$E5F8: 2E 65 78     ROL $7865
$E5FB: 65 00        ADC $00
$E5FD: 6D 69 6E     ADC $6E69
$E600: 65 00        ADC $00
$E602: 6D 69 6E     ADC $6E69
$E605: 65 2E        ADC $2E
$E607: 65 78        ADC $78
$E609: 65 00        ADC $00
$E60B: 6D 65 73     ADC $7365
$E60E: 73          .byte $73
$E60F: 61 67        ADC ($67,X)
$E611: 65 00        ADC $00
$E613: 6D 65 73     ADC $7365
$E616: 73          .byte $73
$E617: 61 67        ADC ($67,X)
$E619: 65 2E        ADC $2E
$E61B: 65 78        ADC $78
$E61D: 65 00        ADC $00
$E61F: 63          .byte $63
$E620: 61 6C        ADC ($6C,X)
$E622: 65 6E        ADC $6E
$E624: 64          .byte $64
$E625: 61 72        ADC ($72,X)
$E627: 00           BRK
$E628: 63          .byte $63
$E629: 61 6C        ADC ($6C,X)
$E62B: 65 6E        ADC $6E
$E62D: 64          .byte $64
$E62E: 61 72        ADC ($72,X)
$E630: 2E 65 78     ROL $7865
$E633: 65 00        ADC $00
$E635: 6D 75 73     ADC $7375
$E638: 69 63        ADC #63
$E63A: 00           BRK
$E63B: 6D 75 73     ADC $7375
$E63E: 69 63        ADC #63
$E640: 2E 65 78     ROL $7865
$E643: 65 00        ADC $00
$E645: 61 62        ADC ($62,X)
$E647: 63          .byte $63
$E648: 00           BRK
$E649: 61 62        ADC ($62,X)
$E64B: 63          .byte $63
$E64C: 2E 65 78     ROL $7865
$E64F: 65 00        ADC $00
$E651: 64          .byte $64
$E652: 72          .byte $72
$E653: 61 77        ADC ($77,X)
$E655: 00           BRK
$E656: 64          .byte $64
$E657: 72          .byte $72
$E658: 61 77        ADC ($77,X)
$E65A: 2E 65 78     ROL $7865
$E65D: 65 00        ADC $00
$E65F: 61 70        ADC ($70,X)
$E661: 70 6C        BVS $E6CF
$E663: 65 00        ADC $00
$E665: 61 70        ADC ($70,X)
$E667: 70 6C        BVS $E6D5
$E669: 65 2E        ADC $2E
$E66B: 65 78        ADC $78
$E66D: 65 00        ADC $00
$E66F: 72          .byte $72
$E670: 69 63        ADC #63
$E672: 68           PLA
$E673: 00           BRK
$E674: 72          .byte $72
$E675: 69 63        ADC #63
$E677: 68           PLA
$E678: 2E 65 78     ROL $7865
$E67B: 65 00        ADC $00
$E67D: 6B          .byte $6B
$E67E: 65 79        ADC $79
$E680: 73          .byte $73
$E681: 70 65        BVS $E6E8
$E683: 65 64        ADC $64
$E685: 00           BRK
$E686: 6B          .byte $6B
$E687: 65 79        ADC $79
$E689: 73          .byte $73
$E68A: 70 65        BVS $E6F1
$E68C: 65 64        ADC $64
$E68E: 2E 65 78     ROL $7865
$E691: 65 00        ADC $00
$E693: FF          .byte $FF
$E694: 20 0F 80     JSR $800F      ; -> $800F
$E697: A9 00        LDA #00
$E699: 8D 04 01     STA $0104
$E69C: 8D 05 01     STA $0105
$E69F: 8D 05 20     STA $2005      ; -> PPU_SCROLL
$E6A2: 8D 05 20     STA $2005      ; -> PPU_SCROLL
$E6A5: 20 92 80     JSR $8092      ; -> $8092
$E6A8: 20 54 80     JSR $8054      ; -> $8054
$E6AB: 20 06 88     JSR $8806      ; -> $8806
$E6AE: 20 C6 E8     JSR $E8C6      ; -> $E8C6
$E6B1: 20 18 80     JSR $8018      ; -> $8018
$E6B4: 20 67 EB     JSR $EB67      ; -> $EB67
$E6B7: 20 CF EB     JSR $EBCF      ; -> $EBCF
$E6BA: A9 00        LDA #00
$E6BC: 85 14        STA $14
$E6BE: 20 81 EC     JSR $EC81      ; -> $EC81
$E6C1: 20 BF 80     JSR $80BF      ; -> $80BF
$E6C4: 20 42 9D     JSR $9D42      ; -> $9D42
$E6C7: 20 E0 EC     JSR $ECE0      ; -> $ECE0
$E6CA: A9 00        LDA #00
$E6CC: 85 11        STA $11
$E6CE: A9 01        LDA #01
$E6D0: 85 15        STA $15
$E6D2: 20 B1 80     JSR $80B1      ; -> $80B1
$E6D5: A9 00        LDA #00
$E6D7: 85 14        STA $14
$E6D9: 4C 78 E7     JMP $E778      ; -> $E778
$E6DC: A9 51        LDA #51
$E6DE: 8D 00 01     STA $0100
$E6E1: A9 03        LDA #03
$E6E3: 8D 01 01     STA $0101
$E6E6: 20 21 06     JSR $0621
$E6E9: A5 E1        LDA $E1
$E6EB: D0 03        BNE $E6F0
$E6ED: 4C 98 E7     JMP $E798      ; -> $E798
$E6F0: C9 88        CMP #88
$E6F2: F0 3E        BEQ $E732
$E6F4: C9 82        CMP #82
$E6F6: F0 57        BEQ $E74F
$E6F8: C9 0D        CMP #0D
$E6FA: F0 72        BEQ $E76E
$E6FC: C9 1B        CMP #1B
$E6FE: F0 03        BEQ $E703
$E700: 4C 98 E7     JMP $E798      ; -> $E798
$E703: 20 38 80     JSR $8038      ; -> $8038
$E706: A9 00        LDA #00
$E708: 8D 15 40     STA $4015      ; -> APU_EN
$E70B: 20 92 80     JSR $8092      ; -> $8092
$E70E: 20 42 9D     JSR $9D42      ; -> $9D42
$E711: 20 A2 A4     JSR $A4A2      ; -> $A4A2
$E714: 20 94 A4     JSR $A494      ; -> $A494
$E717: 20 1F 88     JSR $881F      ; -> $881F
$E71A: 20 94 A4     JSR $A494      ; -> $A494
$E71D: A9 C0        LDA #C0
$E71F: 8D 39 01     STA $0139
$E722: A9 A7        LDA #A7
$E724: 8D 3A 01     STA $013A
$E727: A5 C0        LDA $C0
$E729: 8D 38 01     STA $0138
$E72C: 20 62 80     JSR $8062      ; -> $8062
$E72F: 4C DB 82     JMP $82DB      ; -> $82DB
$E732: A5 14        LDA $14
$E734: F0 62        BEQ $E798
$E736: 20 67 EB     JSR $EB67      ; -> $EB67
$E739: A9 0C        LDA #0C
$E73B: 85 11        STA $11
$E73D: 20 98 ED     JSR $ED98      ; -> $ED98
$E740: 20 79 EC     JSR $EC79      ; -> $EC79
$E743: C6 14        DEC $14
$E745: 20 81 EC     JSR $EC81      ; -> $EC81
$E748: A5 15        LDA $15
$E74A: D0 2C        BNE $E778
$E74C: 4C 98 E7     JMP $E798      ; -> $E798
$E74F: A5 14        LDA $14
$E751: C9 04        CMP #04
$E753: F0 43        BEQ $E798
$E755: 20 67 EB     JSR $EB67      ; -> $EB67
$E758: A9 0C        LDA #0C
$E75A: 85 11        STA $11
$E75C: 20 98 ED     JSR $ED98      ; -> $ED98
$E75F: 20 79 EC     JSR $EC79      ; -> $EC79
$E762: E6 14        INC $14
$E764: 20 81 EC     JSR $EC81      ; -> $EC81
$E767: A5 15        LDA $15
$E769: D0 0D        BNE $E778
$E76B: 4C 98 E7     JMP $E798      ; -> $E798
$E76E: 20 67 EB     JSR $EB67      ; -> $EB67
$E771: A9 0C        LDA #0C
$E773: 85 11        STA $11
$E775: 20 98 ED     JSR $ED98      ; -> $ED98
$E778: A9 01        LDA #01
$E77A: 85 15        STA $15
$E77C: A9 41        LDA #41
$E77E: 8D 00 01     STA $0100
$E781: A9 00        LDA #00
$E783: 8D 01 01     STA $0101
$E786: A5 14        LDA $14
$E788: 8D 12 01     STA $0112
$E78B: 20 21 06     JSR $0621
$E78E: 20 72 EB     JSR $EB72      ; -> $EB72
$E791: A9 00        LDA #00
$E793: 85 11        STA $11
$E795: 8D 28 01     STA $0128
$E798: 20 EC 80     JSR $80EC      ; -> $80EC
$E79B: AD 39 05     LDA $0539
$E79E: 8D 03 02     STA $0203
$E7A1: 8D 07 02     STA $0207
$E7A4: AD 3A 05     LDA $053A
$E7A7: 8D 00 02     STA $0200
$E7AA: 18           CLC
$E7AB: 69 08        ADC #08
$E7AD: 8D 04 02     STA $0204
$E7B0: AD 46 05     LDA $0546
$E7B3: D0 03        BNE $E7B8
$E7B5: 4C 65 E8     JMP $E865      ; -> $E865
$E7B8: AD 3A 05     LDA $053A
$E7BB: C9 08        CMP #08
$E7BD: 90 27        BCC $E7E6
$E7BF: C9 10        CMP #10
$E7C1: B0 03        BCS $E7C6
$E7C3: 4C 03 E7     JMP $E703      ; -> $E703
$E7C6: C9 30        CMP #30
$E7C8: 90 1C        BCC $E7E6
$E7CA: C9 40        CMP #40
$E7CC: B0 52        BCS $E820
$E7CE: AD 39 05     LDA $0539
$E7D1: C9 98        CMP #98
$E7D3: 90 11        BCC $E7E6
$E7D5: A2 00        LDX #00
$E7D7: A9 98        LDA #98
$E7D9: 18           CLC
$E7DA: 69 10        ADC #10
$E7DC: CD 39 05     CMP $0539
$E7DF: B0 08        BCS $E7E9
$E7E1: E8           INX
$E7E2: E0 05        CPX #05
$E7E4: 90 F3        BCC $E7D9
$E7E6: 4C 65 E8     JMP $E865      ; -> $E865
$E7E9: E0 00        CPX #00
$E7EB: F0 10        BEQ $E7FD
$E7ED: E0 01        CPX #01
$E7EF: F0 0F        BEQ $E800
$E7F1: E0 02        CPX #02
$E7F3: F0 22        BEQ $E817
$E7F5: E0 03        CPX #03
$E7F7: F0 24        BEQ $E81D
$E7F9: E0 04        CPX #04
$E7FB: F0 1D        BEQ $E81A
$E7FD: 4C 78 E7     JMP $E778      ; -> $E778
$E800: 20 67 EB     JSR $EB67      ; -> $EB67
$E803: 20 38 80     JSR $8038      ; -> $8038
$E806: A9 00        LDA #00
$E808: 85 15        STA $15
$E80A: 8D 15 40     STA $4015      ; -> APU_EN
$E80D: A9 0C        LDA #0C
$E80F: 85 11        STA $11
$E811: 20 98 ED     JSR $ED98      ; -> $ED98
$E814: 4C DC E6     JMP $E6DC      ; -> $E6DC
$E817: 4C 03 E7     JMP $E703      ; -> $E703
$E81A: 4C 32 E7     JMP $E732      ; -> $E732
$E81D: 4C 4F E7     JMP $E74F      ; -> $E74F
$E820: AD 39 05     LDA $0539
$E823: C9 60        CMP #60
$E825: 90 BF        BCC $E7E6
$E827: C9 90        CMP #90
$E829: B0 BB        BCS $E7E6
$E82B: A9 50        LDA #50
$E82D: A2 00        LDX #00
$E82F: CD 3A 05     CMP $053A
$E832: B0 B2        BCS $E7E6
$E834: 69 10        ADC #10
$E836: CD 3A 05     CMP $053A
$E839: B0 0B        BCS $E846
$E83B: 18           CLC
$E83C: 69 08        ADC #08
$E83E: E8           INX
$E83F: E0 05        CPX #05
$E841: 90 EC        BCC $E82F
$E843: 4C E6 E7     JMP $E7E6      ; -> $E7E6
$E846: 8A           TXA
$E847: 48           PHA
$E848: 20 67 EB     JSR $EB67      ; -> $EB67
$E84B: A9 0C        LDA #0C
$E84D: 85 11        STA $11
$E84F: 20 98 ED     JSR $ED98      ; -> $ED98
$E852: 20 79 EC     JSR $EC79      ; -> $EC79
$E855: 68           PLA
$E856: 85 14        STA $14
$E858: 20 81 EC     JSR $EC81      ; -> $EC81
$E85B: A5 15        LDA $15
$E85D: D0 03        BNE $E862
$E85F: 4C DC E6     JMP $E6DC      ; -> $E6DC
$E862: 4C 78 E7     JMP $E778      ; -> $E778
$E865: A5 15        LDA $15
$E867: D0 03        BNE $E86C
$E869: 4C DC E6     JMP $E6DC      ; -> $E6DC
$E86C: AD 28 01     LDA $0128
$E86F: C9 03        CMP #03
$E871: 90 16        BCC $E889
$E873: A9 00        LDA #00
$E875: 8D 28 01     STA $0128
$E878: A5 11        LDA $11
$E87A: C9 0A        CMP #0A
$E87C: D0 06        BNE $E884
$E87E: A9 00        LDA #00
$E880: 85 11        STA $11
$E882: F0 02        BEQ $E886
$E884: E6 11        INC $11
$E886: 20 98 ED     JSR $ED98      ; -> $ED98
$E889: A9 41        LDA #41
$E88B: 8D 00 01     STA $0100
$E88E: A9 05        LDA #05
$E890: 8D 01 01     STA $0101
$E893: 20 21 06     JSR $0621
$E896: AD 12 01     LDA $0112
$E899: D0 03        BNE $E89E
$E89B: 4C DC E6     JMP $E6DC      ; -> $E6DC
$E89E: 20 67 EB     JSR $EB67      ; -> $EB67
$E8A1: A9 0C        LDA #0C
$E8A3: 85 11        STA $11
$E8A5: 20 98 ED     JSR $ED98      ; -> $ED98
$E8A8: A5 14        LDA $14
$E8AA: C9 04        CMP #04
$E8AC: 90 0D        BCC $E8BB
$E8AE: 20 79 EC     JSR $EC79      ; -> $EC79
$E8B1: A9 00        LDA #00
$E8B3: 85 14        STA $14
$E8B5: 20 81 EC     JSR $EC81      ; -> $EC81
$E8B8: 4C 78 E7     JMP $E778      ; -> $E778
$E8BB: 20 79 EC     JSR $EC79      ; -> $EC79
$E8BE: E6 14        INC $14
$E8C0: 20 81 EC     JSR $EC81      ; -> $EC81
$E8C3: 4C 78 E7     JMP $E778      ; -> $E778
$E8C6: A9 D1        LDA #D1
$E8C8: 8D 00 01     STA $0100
$E8CB: A9 00        LDA #00
$E8CD: 8D 01 01     STA $0101
$E8D0: A5 C0        LDA $C0
$E8D2: 85 C1        STA $C1
$E8D4: A9 02        LDA #02
$E8D6: 85 C2        STA $C2
$E8D8: A9 E9        LDA #E9
$E8DA: 85 C3        STA $C3
$E8DC: A9 C0        LDA #C0
$E8DE: 85 CF        STA $CF
$E8E0: A9 07        LDA #07
$E8E2: 85 D0        STA $D0
$E8E4: A9 70        LDA #70
$E8E6: 8D 0C 01     STA $010C
$E8E9: A9 80        LDA #80
$E8EB: 8D 12 01     STA $0112
$E8EE: A9 08        LDA #08
$E8F0: 8D 08 01     STA $0108
$E8F3: A9 00        LDA #00
$E8F5: 8D 09 01     STA $0109
$E8F8: 8D 10 01     STA $0110
$E8FB: 8D 11 01     STA $0111
$E8FE: 20 21 06     JSR $0621
$E901: 60           RTS
$E902: 16 1A        ASL $1A,X
$E904: 34          .byte $34
$E905: 01 7E        ORA ($7E,X)
$E907: 01 A8        ORA ($A8,X)
$E909: 01 61        ORA ($61,X)
$E90B: 02          .byte $02
$E90C: FF          .byte $FF
$E90D: 00           BRK
$E90E: 7F          .byte $7F
$E90F: 80          .byte $80
$E910: FE 87 E0     INC $E087,X
$E913: 07          .byte $07
$E914: 77          .byte $77
$E915: EE F0 7E     INC $7EF0
$E918: 75 81        ADC $81,X
$E91A: 72          .byte $72
$E91B: AE C0 30     LDX $30C0
$E91E: D1 FE        CMP ($FE),Y
$E920: C0 30        CPY #30
$E922: D1 00        CMP ($00),Y
$E924: 70 D1        BVS $E8F7
$E926: 7F          .byte $7F
$E927: 70 D1        BVS $E8FA
$E929: 7F          .byte $7F
$E92A: C0 C0        CPY #C0
$E92C: 84 81        STY $81
$E92E: 70 D1        BVS $E901
$E930: FE 81 70     INC $7081,X
$E933: 91 70        STA ($70),Y
$E935: D1 7F        CMP ($7F),Y
$E937: 81 80        STA ($80,X)
$E939: E7          .byte $E7
$E93A: 40           RTI
$E93B: D3          .byte $D3
$E93C: 00           BRK
$E93D: BF          .byte $BF
$E93E: AD E2 B3     LDA $B3E2      ; -> $B3E2
$E941: D4          .byte $D4
$E942: AD BF 80     LDA $80BF      ; -> $80BF
$E945: FF          .byte $FF
$E946: C2          .byte $C2
$E947: 42          .byte $42
$E948: 81 84        STA ($84,X)
$E94A: C1 41        CMP ($41,X)
$E94C: 83          .byte $83
$E94D: 82          .byte $82
$E94E: A1 60        LDA ($60,X)
$E950: 73          .byte $73
$E951: D1 81        CMP ($81),Y
$E953: 72          .byte $72
$E954: D1 7E        CMP ($7E),Y
$E956: 71 80        ADC ($80),Y
$E958: D1 00        CMP ($00),Y
$E95A: 8D 8B 41     STA $418B
$E95D: D1 06        CMP ($06),Y
$E95F: 37          .byte $37
$E960: 30 D5        BMI $E937
$E962: F1 F4        SBC ($F4),Y
$E964: F2          .byte $F2
$E965: F5 F2        SBC $F2,X
$E967: 61 D2        ADC ($D2,X)
$E969: 80          .byte $80
$E96A: C0 54        CPY #54
$E96C: D3          .byte $D3
$E96D: 7E 3E 9E     ROR $9E3E,X
$E970: 43          .byte $43
$E971: 45 32        EOR $32
$E973: D5 70        CMP $70,X
$E975: 75 72        ADC $72,X
$E977: 75 72        ADC $72,X
$E979: 41 46        EOR ($46,X)
$E97B: 34          .byte $34
$E97C: D5 0E        CMP $0E,X
$E97E: 4E AE 4E     LSR $4EAE
$E981: AE 43 D1     LDX $D143      ; -> $D143
$E984: 83          .byte $83
$E985: 35 32        AND $32,X
$E987: D5 7C        CMP $7C,X
$E989: 7A          .byte $7A
$E98A: 75 72        ADC $72,X
$E98C: 75 41        ADC $41,X
$E98E: D1 C0        CMP ($C0),Y
$E990: 36 34        ROL $34,X
$E992: D5 3E        CMP $3E,X
$E994: 9E          .byte $9E
$E995: 4E AE 4E     LSR $4EAE
$E998: 43          .byte $43
$E999: D2          .byte $D2
$E99A: 84 86        STY $86
$E99C: 25 32        AND $32
$E99E: D5 73        CMP $73,X
$E9A0: 75 72        ADC $72,X
$E9A2: 75 72        ADC $72,X
$E9A4: 71 D1        ADC ($D1),Y
$E9A6: 80          .byte $80
$E9A7: 34          .byte $34
$E9A8: 39 D2 6E     AND $6ED2,Y
$E9AB: AE 73 D1     LDX $D173      ; -> $D173
$E9AE: 81 32        STA ($32,X)
$E9B0: 38           SEC
$E9B1: D2          .byte $D2
$E9B2: 76 75        ROR $75,X
$E9B4: 41 D2        EOR ($D2,X)
$E9B6: 20 60 26     JSR $2660
$E9B9: 30 D5        BMI $E990
$E9BB: CF          .byte $CF
$E9BC: AF          .byte $AF
$E9BD: 4F          .byte $4F
$E9BE: AF          .byte $AF
$E9BF: 4F          .byte $4F
$E9C0: 81 82        STA ($82,X)
$E9C2: 37          .byte $37
$E9C3: D1 06        CMP ($06),Y
$E9C5: 41 D5        EOR ($D5,X)
$E9C7: F5 F2        SBC $F2,X
$E9C9: F5 F2        SBC $F2,X
$E9CB: F1 30        SBC ($30),Y
$E9CD: D2          .byte $D2
$E9CE: C0 80        CPY #80
$E9D0: 61 D3        ADC ($D3,X)
$E9D2: 5E BE 7E     LSR $7EBE,X
$E9D5: 54          .byte $54
$E9D6: 45 43        EOR $43
$E9D8: D5 75        CMP $75,X
$E9DA: 72          .byte $72
$E9DB: 75 72        ADC $72,X
$E9DD: 70 32        BVS $EA11
$E9DF: 46 41        LSR $41
$E9E1: D5 4E        CMP $4E,X
$E9E3: AE 4E AE     LDX $AE4E      ; -> $AE4E
$E9E6: 0E 34 35     ASL $3534
$E9E9: D1 83        CMP ($83),Y
$E9EB: 43          .byte $43
$E9EC: D5 72        CMP $72,X
$E9EE: 75 72        ADC $72,X
$E9F0: 79 7C 32     ADC $327C,Y
$E9F3: 36 D1        ROL $D1,X
$E9F5: C0 41        CPY #41
$E9F7: D5 AE        CMP $AE,X
$E9F9: 4E AE 5E     LSR $5EAE
$E9FC: 3E 34 25     ROL $2534,X
$E9FF: D2          .byte $D2
$EA00: 86 84        STX $84
$EA02: 43          .byte $43
$EA03: D5 75        CMP $75,X
$EA05: 72          .byte $72
$EA06: 74          .byte $74
$EA07: 71 73        ADC ($73),Y
$EA09: 32          .byte $32
$EA0A: D1 80        CMP ($80),Y
$EA0C: 71 D2        ADC ($D2),Y
$EA0E: 2E 6E 39     ROL $396E
$EA11: 34          .byte $34
$EA12: D1 81        CMP ($81),Y
$EA14: 73          .byte $73
$EA15: D2          .byte $D2
$EA16: 74          .byte $74
$EA17: 76 38        ROR $38,X
$EA19: 32          .byte $32
$EA1A: 26 D2        ROL $D2
$EA1C: 60           RTS
$EA1D: 20 41 D5     JSR $D541      ; -> $D541
$EA20: AF          .byte $AF
$EA21: 4F          .byte $4F
$EA22: 2F          .byte $2F
$EA23: 8F          .byte $8F
$EA24: CF          .byte $CF
$EA25: A0 94        LDY #94
$EA27: 81 D1        STA ($D1,X)
$EA29: FE 60 D2     INC $D260,X
$EA2C: 00           BRK
$EA2D: FF          .byte $FF
$EA2E: 81 60        STA ($60,X)
$EA30: D2          .byte $D2
$EA31: 00           BRK
$EA32: 80          .byte $80
$EA33: 71 D1        ADC ($D1),Y
$EA35: 7E 60 A1     ROR $A160,X
$EA38: 60           RTS
$EA39: 91 D1        STA ($D1),Y
$EA3B: 7F          .byte $7F
$EA3C: 60           RTS
$EA3D: D1 00        CMP ($00),Y
$EA3F: 40           RTI
$EA40: 4A           LSR
$EA41: 30 D1        BMI $EA14
$EA43: E0 E3        CPX #E3
$EA45: EF          .byte $EF
$EA46: D1 EE        CMP ($EE),Y
$EA48: 40           RTI
$EA49: 41 30        EOR ($30,X)
$EA4B: D1 00        CMP ($00),Y
$EA4D: 30 D1        BMI $EA20
$EA4F: 00           BRK
$EA50: 30 D1        BMI $EA23
$EA52: F7          .byte $F7
$EA53: 47          .byte $47
$EA54: 30 D1        BMI $EA27
$EA56: 07          .byte $07
$EA57: E3          .byte $E3
$EA58: F7          .byte $F7
$EA59: D1 77        CMP ($77),Y
$EA5B: 8A           TXA
$EA5C: 89          .byte $89
$EA5D: 85 88        STA $88
$EA5F: D1 F1        CMP ($F1),Y
$EA61: 3A          .byte $3A
$EA62: D1 E0        CMP ($E0),Y
$EA64: 30 D1        BMI $EA37
$EA66: EE E3 EF     INC $EFE3      ; -> $EFE3
$EA69: D1 E0        CMP ($E0),Y
$EA6B: 40           RTI
$EA6C: 41 30        EOR ($30,X)
$EA6E: D1 00        CMP ($00),Y
$EA70: 30 D1        BMI $EA43
$EA72: 00           BRK
$EA73: 30 D1        BMI $EA46
$EA75: 87          .byte $87
$EA76: 47          .byte $47
$EA77: 30 D1        BMI $EA4A
$EA79: 77          .byte $77
$EA7A: E3          .byte $E3
$EA7B: F7          .byte $F7
$EA7C: D1 07        CMP ($07),Y
$EA7E: 30 00        BMI $EA80
$EA80: 00           BRK
$EA81: 00           BRK
$EA82: 00           BRK
$EA83: 00           BRK
$EA84: 00           BRK
$EA85: 00           BRK
$EA86: 00           BRK
$EA87: 00           BRK
$EA88: 00           BRK
$EA89: 00           BRK
$EA8A: 00           BRK
$EA8B: 00           BRK
$EA8C: 00           BRK
$EA8D: 00           BRK
$EA8E: 00           BRK
$EA8F: 00           BRK
$EA90: 00           BRK
$EA91: 00           BRK
$EA92: 00           BRK
$EA93: 00           BRK
$EA94: 00           BRK
$EA95: 00           BRK
$EA96: 00           BRK
$EA97: 00           BRK
$EA98: 00           BRK
$EA99: 00           BRK
$EA9A: 00           BRK
$EA9B: 00           BRK
$EA9C: 00           BRK
$EA9D: 00           BRK
$EA9E: 00           BRK
$EA9F: 00           BRK
$EAA0: 00           BRK
$EAA1: 00           BRK
$EAA2: 00           BRK
$EAA3: 00           BRK
$EAA4: 00           BRK
$EAA5: 00           BRK
$EAA6: 00           BRK
$EAA7: 00           BRK
$EAA8: 00           BRK
$EAA9: 00           BRK
$EAAA: 0C          .byte $0C
$EAAB: 03          .byte $03
$EAAC: 01 08        ORA ($08,X)
$EAAE: 30 31        BMI $EAE1
$EAB0: 10 2B        BPL $EADD
$EAB2: 2E 33 06     ROL $0633
$EAB5: 0E 29 04     ASL $0429
$EAB8: 0B          .byte $0B
$EAB9: 0D D1 00     ORA $00D1
$EABC: C2          .byte $C2
$EABD: 92          .byte $92
$EABE: F3          .byte $F3
$EABF: 04          .byte $04
$EAC0: 7A          .byte $7A
$EAC1: D1 07        CMP ($07),Y
$EAC3: A3          .byte $A3
$EAC4: D3          .byte $D3
$EAC5: 09 04        ORA #04
$EAC7: 0B          .byte $0B
$EAC8: 80          .byte $80
$EAC9: D2          .byte $D2
$EACA: 0D 08 80     ORA $8008      ; -> $8008
$EACD: 23          .byte $23
$EACE: D2          .byte $D2
$EACF: 04          .byte $04
$EAD0: 0B          .byte $0B
$EAD1: 80          .byte $80
$EAD2: D2          .byte $D2
$EAD3: 0D 08 80     ORA $8008      ; -> $8008
$EAD6: 23          .byte $23
$EAD7: D2          .byte $D2
$EAD8: 04          .byte $04
$EAD9: 0B          .byte $0B
$EADA: 80          .byte $80
$EADB: D2          .byte $D2
$EADC: 0D 08 8B     ORA $8B08      ; -> $8B08
$EADF: 23          .byte $23
$EAE0: D2          .byte $D2
$EAE1: 04          .byte $04
$EAE2: 0B          .byte $0B
$EAE3: 80          .byte $80
$EAE4: D1 0F        CMP ($0F),Y
$EAE6: A6 D3        LDX $D3
$EAE8: 07          .byte $07
$EAE9: 04          .byte $04
$EAEA: 0B          .byte $0B
$EAEB: 80          .byte $80
$EAEC: FC          .byte $FC
$EAED: 11 D2        ORA ($D2),Y
$EAEF: 04          .byte $04
$EAF0: 0B          .byte $0B
$EAF1: 80          .byte $80
$EAF2: D1 11        CMP ($11),Y
$EAF4: FA          .byte $FA
$EAF5: 1D D1 1C     ORA $1CD1,X
$EAF8: F3          .byte $F3
$EAF9: 27          .byte $27
$EAFA: 7C          .byte $7C
$EAFB: D1 2A        CMP ($2A),Y
$EAFD: A7          .byte $A7
$EAFE: D3          .byte $D3
$EAFF: 2C 03 2D     BIT $2D03
$EB02: A8           TAY
$EB03: D1 2F        CMP ($2F),Y
$EB05: A1 D1        LDA ($D1,X)
$EB07: 30 A0        BMI $EAA9
$EB09: D1 31        CMP ($31),Y
$EB0B: A1 D1        LDA ($D1,X)
$EB0D: 30 A0        BMI $EAAF
$EB0F: D1 31        CMP ($31),Y
$EB11: A1 D1        LDA ($D1,X)
$EB13: 30 A0        BMI $EAB5
$EB15: D1 31        CMP ($31),Y
$EB17: A1 D1        LDA ($D1,X)
$EB19: 30 A0        BMI $EABB
$EB1B: D1 31        CMP ($31),Y
$EB1D: A1 D1        LDA ($D1,X)
$EB1F: 30 A0        BMI $EAC1
$EB21: D1 31        CMP ($31),Y
$EB23: A1 D1        LDA ($D1,X)
$EB25: 30 A0        BMI $EAC7
$EB27: D1 31        CMP ($31),Y
$EB29: A1 D1        LDA ($D1,X)
$EB2B: 30 A0        BMI $EACD
$EB2D: D1 31        CMP ($31),Y
$EB2F: A1 D1        LDA ($D1,X)
$EB31: 30 A0        BMI $EAD3
$EB33: D1 31        CMP ($31),Y
$EB35: A1 D1        LDA ($D1,X)
$EB37: 30 A0        BMI $EAD9
$EB39: D1 31        CMP ($31),Y
$EB3B: A1 D1        LDA ($D1,X)
$EB3D: 30 A0        BMI $EADF
$EB3F: D1 31        CMP ($31),Y
$EB41: A1 D1        LDA ($D1,X)
$EB43: 30 A0        BMI $EAE5
$EB45: D1 31        CMP ($31),Y
$EB47: A1 D1        LDA ($D1,X)
$EB49: 30 A0        BMI $EAEB
$EB4B: D1 31        CMP ($31),Y
$EB4D: A1 D1        LDA ($D1,X)
$EB4F: 30 A0        BMI $EAF1
$EB51: D1 31        CMP ($31),Y
$EB53: A1 D1        LDA ($D1,X)
$EB55: 30 A0        BMI $EAF7
$EB57: D1 31        CMP ($31),Y
$EB59: A1 D1        LDA ($D1,X)
$EB5B: 32          .byte $32
$EB5C: A9 D1        LDA #D1
$EB5E: 34          .byte $34
$EB5F: C1 C1        CMP ($C1,X)
$EB61: 71 00        ADC ($00),Y
$EB63: 0D 30 10     ORA $1030
$EB66: 0C          .byte $0C
$EB67: A9 C1        LDA #C1
$EB69: 85 C2        STA $C2
$EB6B: A9 EB        LDA #EB
$EB6D: 85 C3        STA $C3
$EB6F: 4C 7A EB     JMP $EB7A      ; -> $EB7A
$EB72: A9 C8        LDA #C8
$EB74: 85 C2        STA $C2
$EB76: A9 EB        LDA #EB
$EB78: 85 C3        STA $C3
$EB7A: A9 28        LDA #28
$EB7C: 8D 00 01     STA $0100
$EB7F: A9 00        LDA #00
$EB81: 8D 01 01     STA $0101
$EB84: A9 01        LDA #01
$EB86: 8D 0D 01     STA $010D
$EB89: A9 A7        LDA #A7
$EB8B: 8D 0C 01     STA $010C
$EB8E: A5 C0        LDA $C0
$EB90: 85 C1        STA $C1
$EB92: A9 07        LDA #07
$EB94: 8D 09 03     STA $0309
$EB97: 20 21 06     JSR $0621
$EB9A: A9 3B        LDA #3B
$EB9C: 8D 00 01     STA $0100
$EB9F: A9 00        LDA #00
$EBA1: 8D 01 01     STA $0101
$EBA4: A9 14        LDA #14
$EBA6: 8D 08 01     STA $0108
$EBA9: A9 02        LDA #02
$EBAB: 8D 09 01     STA $0109
$EBAE: A9 5A        LDA #5A
$EBB0: 8D 10 01     STA $0110
$EBB3: A9 A7        LDA #A7
$EBB5: 8D 0C 01     STA $010C
$EBB8: A9 07        LDA #07
$EBBA: 8D 0E 01     STA $010E
$EBBD: 20 21 06     JSR $0621
$EBC0: 60           RTS
$EBC1: 73          .byte $73
$EBC2: 74          .byte $74
$EBC3: 6F          .byte $6F
$EBC4: 70 20        BVS $EBE6
$EBC6: 20 20 70     JSR $7020
$EBC9: 6C 61 79     JMP $7961
$EBCC: 69 6E        ADC #6E
$EBCE: 67          .byte $67
$EBCF: A9 00        LDA #00
$EBD1: 85 10        STA $10
$EBD3: A6 10        LDX $10
$EBD5: BD 47 EC     LDA $EC47,X
$EBD8: 8D 0C 01     STA $010C
$EBDB: A5 10        LDA $10
$EBDD: 0A           ASL
$EBDE: AA           TAX
$EBDF: BD 51 EC     LDA $EC51,X
$EBE2: 85 C2        STA $C2
$EBE4: BD 52 EC     LDA $EC52,X
$EBE7: 85 C3        STA $C3
$EBE9: A9 28        LDA #28
$EBEB: 8D 00 01     STA $0100
$EBEE: A9 00        LDA #00
$EBF0: 8D 01 01     STA $0101
$EBF3: A9 02        LDA #02
$EBF5: 8D 0D 01     STA $010D
$EBF8: A5 C0        LDA $C0
$EBFA: 85 C1        STA $C1
$EBFC: A9 06        LDA #06
$EBFE: 8D 09 03     STA $0309
$EC01: 20 21 06     JSR $0621
$EC04: E6 10        INC $10
$EC06: A5 10        LDA $10
$EC08: C9 05        CMP #05
$EC0A: F0 02        BEQ $EC0E
$EC0C: D0 C5        BNE $EBD3
$EC0E: A9 00        LDA #00
$EC10: 85 10        STA $10
$EC12: A6 10        LDX $10
$EC14: BD 47 EC     LDA $EC47,X
$EC17: 8D 0C 01     STA $010C
$EC1A: A9 0C        LDA #0C
$EC1C: 8D 08 01     STA $0108
$EC1F: BD 4C EC     LDA $EC4C,X
$EC22: 8D 09 01     STA $0109
$EC25: A9 3B        LDA #3B
$EC27: 8D 00 01     STA $0100
$EC2A: A9 00        LDA #00
$EC2C: 8D 01 01     STA $0101
$EC2F: A9 5A        LDA #5A
$EC31: 8D 10 01     STA $0110
$EC34: A9 06        LDA #06
$EC36: 8D 0E 01     STA $010E
$EC39: 20 21 06     JSR $0621
$EC3C: E6 10        INC $10
$EC3E: A5 10        LDA $10
$EC40: C9 05        CMP #05
$EC42: F0 02        BEQ $EC46
$EC44: D0 CC        BNE $EC12
$EC46: 60           RTS
$EC47: B6 C2        LDX $C2,Y
$EC49: CE DA EA     DEC $EADA      ; -> $EADA
$EC4C: 0A           ASL
$EC4D: 0D 10 13     ORA $1310
$EC50: 16 5B        ASL $5B,X
$EC52: EC 61 EC     CPX $EC61      ; -> $EC61
$EC55: 67          .byte $67
$EC56: EC 6D EC     CPX $EC6D      ; -> $EC6D
$EC59: 73          .byte $73
$EC5A: EC D0 A1     CPX $A1D0      ; -> $A1D0
$EC5D: D1 E0        CMP ($E0),Y
$EC5F: D7          .byte $D7
$EC60: D3          .byte $D3
$EC61: B6 C1        LDX $C1,Y
$EC63: CA           DEX
$EC64: E9 C0        SBC #C0
$EC66: C9 CD        CMP #CD
$EC68: DE B9 FE     DEC $FEB9,X
$EC6B: B9 FE B7     LDA $B7FE,Y
$EC6E: E1 CA        SBC ($CA,X)
$EC70: D5 B8        CMP $B8,X
$EC72: E8           INX
$EC73: C2          .byte $C2
$EC74: F4          .byte $F4
$EC75: B1 A8        LDA ($A8),Y
$EC77: B8           CLV
$EC78: E8           INX
$EC79: A9 02        LDA #02
$EC7B: 8D 0D 01     STA $010D
$EC7E: 4C 86 EC     JMP $EC86      ; -> $EC86
$EC81: A9 31        LDA #31
$EC83: 8D 0D 01     STA $010D
$EC86: A5 14        LDA $14
$EC88: 85 10        STA $10
$EC8A: AA           TAX
$EC8B: BD 47 EC     LDA $EC47,X
$EC8E: 8D 0C 01     STA $010C
$EC91: A5 10        LDA $10
$EC93: 0A           ASL
$EC94: AA           TAX
$EC95: BD 51 EC     LDA $EC51,X
$EC98: 85 C2        STA $C2
$EC9A: BD 52 EC     LDA $EC52,X
$EC9D: 85 C3        STA $C3
$EC9F: A9 28        LDA #28
$ECA1: 8D 00 01     STA $0100
$ECA4: A9 00        LDA #00
$ECA6: 8D 01 01     STA $0101
$ECA9: A5 C0        LDA $C0
$ECAB: 85 C1        STA $C1
$ECAD: A9 06        LDA #06
$ECAF: 8D 09 03     STA $0309
$ECB2: 20 21 06     JSR $0621
$ECB5: A6 10        LDX $10
$ECB7: BD 47 EC     LDA $EC47,X
$ECBA: 8D 0C 01     STA $010C
$ECBD: A9 0C        LDA #0C
$ECBF: 8D 08 01     STA $0108
$ECC2: BD 4C EC     LDA $EC4C,X
$ECC5: 8D 09 01     STA $0109
$ECC8: A9 3B        LDA #3B
$ECCA: 8D 00 01     STA $0100
$ECCD: A9 00        LDA #00
$ECCF: 8D 01 01     STA $0101
$ECD2: A9 5A        LDA #5A
$ECD4: 8D 10 01     STA $0110
$ECD7: A9 06        LDA #06
$ECD9: 8D 0E 01     STA $010E
$ECDC: 20 21 06     JSR $0621
$ECDF: 60           RTS
$ECE0: A9 CA        LDA #CA
$ECE2: 8D 00 01     STA $0100
$ECE5: A9 01        LDA #01
$ECE7: 8D 01 01     STA $0101
$ECEA: A5 C0        LDA $C0
$ECEC: 85 C1        STA $C1
$ECEE: A9 75        LDA #75
$ECF0: 85 C2        STA $C2
$ECF2: A9 ED        LDA #ED
$ECF4: 85 C3        STA $C3
$ECF6: A9 00        LDA #00
$ECF8: 8D 0C 01     STA $010C
$ECFB: 20 21 06     JSR $0621
$ECFE: A9 40        LDA #40
$ED00: 8D 00 01     STA $0100
$ED03: A5 C0        LDA $C0
$ED05: 85 C1        STA $C1
$ED07: A9 8D        LDA #8D
$ED09: 85 C2        STA $C2
$ED0B: A9 ED        LDA #ED
$ED0D: 85 C3        STA $C3
$ED0F: A9 00        LDA #00
$ED11: 8D 0F 01     STA $010F
$ED14: A9 07        LDA #07
$ED16: 8D 0E 01     STA $010E
$ED19: A9 3F        LDA #3F
$ED1B: 8D 06 01     STA $0106
$ED1E: A9 11        LDA #11
$ED20: 8D 07 01     STA $0107
$ED23: 20 21 06     JSR $0621
$ED26: A9 00        LDA #00
$ED28: 8D 11 01     STA $0111
$ED2B: AA           TAX
$ED2C: A9 58        LDA #58
$ED2E: 8D 06 01     STA $0106
$ED31: A9 32        LDA #32
$ED33: 8D 07 01     STA $0107
$ED36: A0 00        LDY #00
$ED38: AD 07 01     LDA $0107
$ED3B: 9D 08 02     STA $0208,X
$ED3E: AD 06 01     LDA $0106
$ED41: 9D 0B 02     STA $020B,X
$ED44: A9 01        LDA #01
$ED46: 9D 0A 02     STA $020A,X
$ED49: B9 94 ED     LDA $ED94,Y
$ED4C: 9D 09 02     STA $0209,X
$ED4F: E8           INX
$ED50: E8           INX
$ED51: E8           INX
$ED52: E8           INX
$ED53: AD 07 01     LDA $0107
$ED56: 38           SEC
$ED57: E9 08        SBC #08
$ED59: 8D 07 01     STA $0107
$ED5C: C8           INY
$ED5D: C0 04        CPY #04
$ED5F: 90 D7        BCC $ED38
$ED61: AD 06 01     LDA $0106
$ED64: 18           CLC
$ED65: 69 0A        ADC #0A
$ED67: 8D 06 01     STA $0106
$ED6A: EE 11 01     INC $0111
$ED6D: AD 11 01     LDA $0111
$ED70: C9 05        CMP #05
$ED72: 90 BD        BCC $ED31
$ED74: 60           RTS
$ED75: 00           BRK
$ED76: F0 00        BEQ $ED78
$ED78: 00           BRK
$ED79: 00           BRK
$ED7A: 00           BRK
$ED7B: 00           BRK
$ED7C: 00           BRK
$ED7D: 00           BRK
$ED7E: 00           BRK
$ED7F: 00           BRK
$ED80: 00           BRK
$ED81: 00           BRK
$ED82: 00           BRK
$ED83: 00           BRK
$ED84: 00           BRK
$ED85: 81 C0        STA ($C0,X)
$ED87: 40           RTI
$ED88: C1 C1        CMP ($C1,X)
$ED8A: C0 40        CPY #40
$ED8C: 00           BRK
$ED8D: 0A           ASL
$ED8E: 1A          .byte $1A
$ED8F: 2A           ROL
$ED90: 0E 0E 0E     ASL $0E0E
$ED93: 0E 00 00     ASL $0000
$ED96: 01 02        ORA ($02,X)
$ED98: A5 11        LDA $11
$ED9A: 0A           ASL
$ED9B: 0A           ASL
$ED9C: 18           CLC
$ED9D: 65 11        ADC $11
$ED9F: A8           TAY
$EDA0: A2 00        LDX #00
$EDA2: B9 DE ED     LDA $EDDE,Y
$EDA5: 95 16        STA $16,X
$EDA7: E8           INX
$EDA8: C8           INY
$EDA9: E0 05        CPX #05
$EDAB: 90 F5        BCC $EDA2
$EDAD: A9 00        LDA #00
$EDAF: 85 12        STA $12
$EDB1: AA           TAX
$EDB2: A4 12        LDY $12
$EDB4: B9 16 00     LDA $0016,Y
$EDB7: 85 13        STA $13
$EDB9: A0 00        LDY #00
$EDBB: C4 13        CPY $13
$EDBD: B0 05        BCS $EDC4
$EDBF: A9 00        LDA #00
$EDC1: 4C CA ED     JMP $EDCA      ; -> $EDCA
$EDC4: C0 04        CPY #04
$EDC6: F0 0D        BEQ $EDD5
$EDC8: A9 01        LDA #01
$EDCA: 9D 0A 02     STA $020A,X
$EDCD: E8           INX
$EDCE: E8           INX
$EDCF: E8           INX
$EDD0: E8           INX
$EDD1: C8           INY
$EDD2: 4C BB ED     JMP $EDBB      ; -> $EDBB
$EDD5: E6 12        INC $12
$EDD7: A5 12        LDA $12
$EDD9: C9 05        CMP #05
$EDDB: 90 D5        BCC $EDB2
$EDDD: 60           RTS
$EDDE: 02          .byte $02
$EDDF: 02          .byte $02
$EDE0: 01 02        ORA ($02,X)
$EDE2: 00           BRK
$EDE3: 03          .byte $03
$EDE4: 02          .byte $02
$EDE5: 01 02        ORA ($02,X)
$EDE7: 03          .byte $03
$EDE8: 04          .byte $04
$EDE9: 01 02        ORA ($02,X)
$EDEB: 03          .byte $03
$EDEC: 00           BRK
$EDED: 04          .byte $04
$EDEE: 01 02        ORA ($02,X)
$EDF0: 03          .byte $03
$EDF1: 01 03        ORA ($03,X)
$EDF3: 00           BRK
$EDF4: 03          .byte $03
$EDF5: 04          .byte $04
$EDF6: 02          .byte $02
$EDF7: 02          .byte $02
$EDF8: 03          .byte $03
$EDF9: 04          .byte $04
$EDFA: 03          .byte $03
$EDFB: 00           BRK
$EDFC: 01 02        ORA ($02,X)
$EDFE: 03          .byte $03
$EDFF: 02          .byte $02
$EE00: 03          .byte $03
$EE01: 00           BRK
$EE02: 04          .byte $04
$EE03: 02          .byte $02
$EE04: 01 04        ORA ($04,X)
$EE06: 01 00        ORA ($00,X)
$EE08: 01 00        ORA ($00,X)
$EE0A: 01 01        ORA ($01,X)
$EE0C: 01 00        ORA ($00,X)
$EE0E: 01 00        ORA ($00,X)
$EE10: 02          .byte $02
$EE11: 01 00        ORA ($00,X)
$EE13: 00           BRK
$EE14: 01 01        ORA ($01,X)
$EE16: 02          .byte $02
$EE17: 01 00        ORA ($00,X)
$EE19: 02          .byte $02
$EE1A: 00           BRK
$EE1B: 00           BRK
$EE1C: 00           BRK
$EE1D: 00           BRK
$EE1E: 00           BRK
$EE1F: 20 54 80     JSR $8054      ; -> $8054
$EE22: 20 B0 EE     JSR $EEB0      ; -> $EEB0
$EE25: 20 91 EF     JSR $EF91      ; -> $EF91
$EE28: A9 00        LDA #00
$EE2A: 85 06        STA $06
$EE2C: 20 35 EF     JSR $EF35      ; -> $EF35
$EE2F: 20 D0 EE     JSR $EED0      ; -> $EED0
$EE32: 20 B1 80     JSR $80B1      ; -> $80B1
$EE35: A9 51        LDA #51
$EE37: 8D 00 01     STA $0100
$EE3A: A9 03        LDA #03
$EE3C: 8D 01 01     STA $0101
$EE3F: 20 21 06     JSR $0621
$EE42: A5 E1        LDA $E1
$EE44: C9 89        CMP #89
$EE46: F0 0A        BEQ $EE52
$EE48: C9 83        CMP #83
$EE4A: F0 0F        BEQ $EE5B
$EE4C: C9 1B        CMP #1B
$EE4E: F0 25        BEQ $EE75
$EE50: D0 29        BNE $EE7B
$EE52: A5 06        LDA $06
$EE54: F0 25        BEQ $EE7B
$EE56: C6 06        DEC $06
$EE58: 4C 63 EE     JMP $EE63      ; -> $EE63
$EE5B: A5 06        LDA $06
$EE5D: C9 05        CMP #05
$EE5F: B0 1A        BCS $EE7B
$EE61: E6 06        INC $06
$EE63: 20 B0 EE     JSR $EEB0      ; -> $EEB0
$EE66: 20 35 EF     JSR $EF35      ; -> $EF35
$EE69: A5 06        LDA $06
$EE6B: C9 03        CMP #03
$EE6D: B0 0C        BCS $EE7B
$EE6F: 20 D0 EE     JSR $EED0      ; -> $EED0
$EE72: 4C 7B EE     JMP $EE7B      ; -> $EE7B
$EE75: 20 92 80     JSR $8092      ; -> $8092
$EE78: 4C 53 82     JMP $8253      ; -> $8253
$EE7B: 20 EC 80     JSR $80EC      ; -> $80EC
$EE7E: AD 39 05     LDA $0539
$EE81: 8D 03 02     STA $0203
$EE84: 8D 07 02     STA $0207
$EE87: AD 3A 05     LDA $053A
$EE8A: 8D 00 02     STA $0200
$EE8D: 18           CLC
$EE8E: 69 08        ADC #08
$EE90: 8D 04 02     STA $0204
$EE93: AD 46 05     LDA $0546
$EE96: F0 9D        BEQ $EE35
$EE98: AD 3A 05     LDA $053A
$EE9B: C9 10        CMP #10
$EE9D: B0 96        BCS $EE35
$EE9F: AD 39 05     LDA $0539
$EEA2: C9 D0        CMP #D0
$EEA4: 90 8F        BCC $EE35
$EEA6: C9 E0        CMP #E0
$EEA8: 90 A8        BCC $EE52
$EEAA: C9 F0        CMP #F0
$EEAC: 90 AD        BCC $EE5B
$EEAE: B0 C5        BCS $EE75
$EEB0: A9 32        LDA #32
$EEB2: 8D 00 01     STA $0100
$EEB5: A9 3F        LDA #3F
$EEB7: 8D 06 01     STA $0106
$EEBA: A9 00        LDA #00
$EEBC: 8D 07 01     STA $0107
$EEBF: 8D 0F 01     STA $010F
$EEC2: A9 0D        LDA #0D
$EEC4: 8D 0C 01     STA $010C
$EEC7: A9 10        LDA #10
$EEC9: 8D 0E 01     STA $010E
$EECC: 20 21 06     JSR $0621
$EECF: 60           RTS
$EED0: A5 06        LDA $06
$EED2: 0A           ASL
$EED3: AA           TAX
$EED4: BD FF EE     LDA $EEFF,X
$EED7: 85 C2        STA $C2
$EED9: BD 00 EF     LDA $EF00,X
$EEDC: 85 C3        STA $C3
$EEDE: A9 40        LDA #40
$EEE0: 8D 00 01     STA $0100
$EEE3: A5 C0        LDA $C0
$EEE5: 85 C1        STA $C1
$EEE7: A9 00        LDA #00
$EEE9: 8D 0F 01     STA $010F
$EEEC: A9 10        LDA #10
$EEEE: 8D 0E 01     STA $010E
$EEF1: A9 3F        LDA #3F
$EEF3: 8D 06 01     STA $0106
$EEF6: A9 00        LDA #00
$EEF8: 8D 07 01     STA $0107
$EEFB: 20 21 06     JSR $0621
$EEFE: 60           RTS
$EEFF: 05 EF        ORA $EF
$EF01: 15 EF        ORA $EF,X
$EF03: 25 EF        AND $EF
$EF05: 0E 11 31     ASL $3111
$EF08: 30 0E        BMI $EF18
$EF0A: 38           SEC
$EF0B: 19 09 0E     ORA $0E09,Y
$EF0E: 30 19        BMI $EF29
$EF10: 25 0E        AND $0E
$EF12: 3C          .byte $3C
$EF13: 0C          .byte $0C
$EF14: 0E 0E 31     ASL $310E
$EF17: 38           SEC
$EF18: 09 0E        ORA #0E
$EF1A: 31 30        AND ($30),Y
$EF1C: 29 0E        AND #0E
$EF1E: 3A          .byte $3A
$EF1F: 29 09        AND #09
$EF21: 0E 0E 0E     ASL $0E0E
$EF24: 0E 0F 20     ASL $200F
$EF27: 16 1A        ASL $1A,X
$EF29: 0F          .byte $0F
$EF2A: 20 27 17     JSR $1727
$EF2D: 0F          .byte $0F
$EF2E: 20 02 38     JSR $3802
$EF31: 0F          .byte $0F
$EF32: 0C          .byte $0C
$EF33: 0F          .byte $0F
$EF34: 0F          .byte $0F
$EF35: 20 0F 80     JSR $800F      ; -> $800F
$EF38: A5 06        LDA $06
$EF3A: 0A           ASL
$EF3B: AA           TAX
$EF3C: BD 7F EF     LDA $EF7F,X
$EF3F: 85 C2        STA $C2
$EF41: BD 80 EF     LDA $EF80,X
$EF44: 85 C3        STA $C3
$EF46: A6 06        LDX $06
$EF48: BD 8B EF     LDA $EF8B,X
$EF4B: 85 C1        STA $C1
$EF4D: A9 D1        LDA #D1
$EF4F: 8D 00 01     STA $0100
$EF52: A9 00        LDA #00
$EF54: 8D 01 01     STA $0101
$EF57: 8D 11 01     STA $0111
$EF5A: 8D 0C 01     STA $010C
$EF5D: 8D 08 01     STA $0108
$EF60: 8D 09 01     STA $0109
$EF63: A9 C0        LDA #C0
$EF65: 85 CF        STA $CF
$EF67: A9 07        LDA #07
$EF69: 85 D0        STA $D0
$EF6B: A9 00        LDA #00
$EF6D: 8D 12 01     STA $0112
$EF70: 20 21 06     JSR $0621
$EF73: A9 18        LDA #18
$EF75: 8D 00 01     STA $0100
$EF78: 20 21 06     JSR $0621
$EF7B: 20 18 80     JSR $8018      ; -> $8018
$EF7E: 60           RTS
$EF7F: FB          .byte $FB
$EF80: F8           SED
$EF81: 60           RTS
$EF82: 8E 2F 94     STX $942F      ; -> $942F
$EF85: 96 F0        STX $F0,Y
$EF87: 58           CLI
$EF88: F3          .byte $F3
$EF89: 42          .byte $42
$EF8A: F7          .byte $F7
$EF8B: 00           BRK
$EF8C: 0E 0D 0D     ASL $0D0D
$EF8F: 0D 0D A9     ORA $A90D      ; -> $A90D
$EF92: CA           DEX
$EF93: 8D 00 01     STA $0100
$EF96: A9 01        LDA #01
$EF98: 8D 01 01     STA $0101
$EF9B: A5 C0        LDA $C0
$EF9D: 85 C1        STA $C1
$EF9F: A9 27        LDA #27
$EFA1: 85 C2        STA $C2
$EFA3: A9 F0        LDA #F0
$EFA5: 85 C3        STA $C3
$EFA7: A9 10        LDA #10
$EFA9: 8D 0C 01     STA $010C
$EFAC: 20 21 06     JSR $0621
$EFAF: A9 40        LDA #40
$EFB1: 8D 00 01     STA $0100
$EFB4: A5 C0        LDA $C0
$EFB6: 85 C1        STA $C1
$EFB8: A9 93        LDA #93
$EFBA: 85 C2        STA $C2
$EFBC: A9 F0        LDA #F0
$EFBE: 85 C3        STA $C3
$EFC0: A9 00        LDA #00
$EFC2: 8D 0F 01     STA $010F
$EFC5: A9 03        LDA #03
$EFC7: 8D 0E 01     STA $010E
$EFCA: A9 3F        LDA #3F
$EFCC: 8D 06 01     STA $0106
$EFCF: A9 11        LDA #11
$EFD1: 8D 07 01     STA $0107
$EFD4: 20 21 06     JSR $0621
$EFD7: A9 00        LDA #00
$EFD9: 8D 07 01     STA $0107
$EFDC: A9 10        LDA #10
$EFDE: 8D 11 01     STA $0111
$EFE1: A2 00        LDX #00
$EFE3: A0 00        LDY #00
$EFE5: A9 D0        LDA #D0
$EFE7: 8D 06 01     STA $0106
$EFEA: AD 07 01     LDA $0107
$EFED: 9D 08 02     STA $0208,X
$EFF0: AD 11 01     LDA $0111
$EFF3: 9D 09 02     STA $0209,X
$EFF6: A9 00        LDA #00
$EFF8: 9D 0A 02     STA $020A,X
$EFFB: AD 06 01     LDA $0106
$EFFE: 9D 0B 02     STA $020B,X
$F001: E8           INX
$F002: E8           INX
$F003: E8           INX
$F004: E8           INX
$F005: EE 11 01     INC $0111
$F008: AD 06 01     LDA $0106
$F00B: 18           CLC
$F00C: 69 08        ADC #08
$F00E: 8D 06 01     STA $0106
$F011: C8           INY
$F012: C0 06        CPY #06
$F014: D0 0C        BNE $F022
$F016: AD 07 01     LDA $0107
$F019: 18           CLC
$F01A: 69 08        ADC #08
$F01C: 8D 07 01     STA $0107
$F01F: 4C E5 EF     JMP $EFE5      ; -> $EFE5
$F022: C0 0C        CPY #0C
$F024: 90 C4        BCC $EFEA
$F026: 60           RTS
$F027: FF          .byte $FF
$F028: 7F          .byte $7F
$F029: 00           BRK
$F02A: 01 80        ORA ($80,X)
$F02C: 81 83        STA ($83,X)
$F02E: C1 87        CMP ($87,X)
$F030: 8F          .byte $8F
$F031: E1 F1        SBC ($F1,X)
$F033: 31 61        AND ($61),Y
$F035: 86 8C        STX $8C
$F037: D1 FF        CMP ($FF),Y
$F039: 34          .byte $34
$F03A: 25 26        AND $26
$F03C: D1 00        CMP ($00),Y
$F03E: 71 D1        ADC ($D1),Y
$F040: FF          .byte $FF
$F041: 33          .byte $33
$F042: 25 27        AND $27
$F044: D1 00        CMP ($00),Y
$F046: 80          .byte $80
$F047: 34          .byte $34
$F048: 29 28        AND #28
$F04A: D1 00        CMP ($00),Y
$F04C: 71 D1        ADC ($D1),Y
$F04E: FF          .byte $FF
$F04F: 33          .byte $33
$F050: 2B          .byte $2B
$F051: 2A           ROL
$F052: D1 00        CMP ($00),Y
$F054: 80          .byte $80
$F055: 34          .byte $34
$F056: D5 8C        CMP $8C,X
$F058: 86 83        STX $83
$F05A: 81 00        STA ($00,X)
$F05C: 71 D1        ADC ($D1),Y
$F05E: FF          .byte $FF
$F05F: 33          .byte $33
$F060: D5 31        CMP $31,X
$F062: 61 C1        ADC ($C1,X)
$F064: 81 01        STA ($01,X)
$F066: 70 28        BVS $F090
$F068: 29 34        AND #34
$F06A: D1 FF        CMP ($FF),Y
$F06C: 71 D1        ADC ($D1),Y
$F06E: FF          .byte $FF
$F06F: 2A           ROL
$F070: 2B          .byte $2B
$F071: 33          .byte $33
$F072: 90 26        BCC $F09A
$F074: 25 34        AND $34
$F076: D1 FF        CMP ($FF),Y
$F078: 71 D1        ADC ($D1),Y
$F07A: FF          .byte $FF
$F07B: 27          .byte $27
$F07C: 25 33        AND $33
$F07E: 90 D4        BCC $F054
$F080: 81 83        STA ($83,X)
$F082: 86 8C        STX $8C
$F084: 34          .byte $34
$F085: D1 FF        CMP ($FF),Y
$F087: 71 D5        ADC ($D5),Y
$F089: FF          .byte $FF
$F08A: 81 C1        STA ($C1,X)
$F08C: 61 31        ADC ($31,X)
$F08E: 33          .byte $33
$F08F: 90 C2        BCC $F053
$F091: 42          .byte $42
$F092: 00           BRK
$F093: 20 10 0E     JSR $0E10
$F096: 20 1E 48     JSR $481E
$F099: 04          .byte $04
$F09A: F5 01        SBC $01,X
$F09C: 35 02        AND $02,X
$F09E: B2          .byte $B2
$F09F: 02          .byte $02
$F0A0: 00           BRK
$F0A1: FF          .byte $FF
$F0A2: 1E 01 E0     ASL $E001,X
$F0A5: 03          .byte $03
$F0A6: 1C          .byte $1C
$F0A7: FC          .byte $FC
$F0A8: 07          .byte $07
$F0A9: 30 0E        BMI $F0B9
$F0AB: 0F          .byte $0F
$F0AC: 80          .byte $80
$F0AD: C0 3C        CPY #3C
$F0AF: EE C0 B0     INC $B0C0      ; -> $B0C0
$F0B2: D1 1E        CMP ($1E),Y
$F0B4: 70 D1        BVS $F087
$F0B6: 1E 70 D1     ASL $D170,X
$F0B9: FF          .byte $FF
$F0BA: 70 D1        BVS $F08D
$F0BC: FF          .byte $FF
$F0BD: 70 D1        BVS $F090
$F0BF: FC          .byte $FC
$F0C0: 70 D1        BVS $F093
$F0C2: FC          .byte $FC
$F0C3: C0 20        CPY #20
$F0C5: D2          .byte $D2
$F0C6: 0C          .byte $0C
$F0C7: 0F          .byte $0F
$F0C8: 42          .byte $42
$F0C9: 40           RTI
$F0CA: 82          .byte $82
$F0CB: C0 20        CPY #20
$F0CD: D2          .byte $D2
$F0CE: 18           CLC
$F0CF: 38           SEC
$F0D0: 20 25 60     JSR $6025
$F0D3: 45 40        EOR $40
$F0D5: D2          .byte $D2
$F0D6: FF          .byte $FF
$F0D7: 80          .byte $80
$F0D8: 60           RTS
$F0D9: D1 FF        CMP ($FF),Y
$F0DB: 2C D3 BF     BIT $BFD3      ; -> $BFD3
$F0DE: 00           BRK
$F0DF: 7F          .byte $7F
$F0E0: 29 D2        AND #D2
$F0E2: FF          .byte $FF
$F0E3: 30 40        BMI $F125
$F0E5: 29 D1        AND #D1
$F0E7: FF          .byte $FF
$F0E8: 29 D7        AND #D7
$F0EA: B7          .byte $B7
$F0EB: 30 B7        BMI $F0A4
$F0ED: 0C          .byte $0C
$F0EE: 00           BRK
$F0EF: FF          .byte $FF
$F0F0: 07          .byte $07
$F0F1: 40           RTI
$F0F2: D3          .byte $D3
$F0F3: 0C          .byte $0C
$F0F4: 00           BRK
$F0F5: FF          .byte $FF
$F0F6: 28           PLP
$F0F7: D4          .byte $D4
$F0F8: F7          .byte $F7
$F0F9: 00           BRK
$F0FA: F8           SED
$F0FB: 00           BRK
$F0FC: 23          .byte $23
$F0FD: 60           RTS
$F0FE: 23          .byte $23
$F0FF: 60           RTS
$F100: 21 D1        AND ($D1,X)
$F102: 01 50        ORA ($50,X)
$F104: 21 53        AND ($53,X)
$F106: D1 00        CMP ($00),Y
$F108: 21 D1        AND ($D1,X)
$F10A: E0 50        CPX #50
$F10C: 21 54        AND ($54,X)
$F10E: D1 00        CMP ($00),Y
$F110: 24 60        BIT $60
$F112: 24 90        BIT $90
$F114: D6 3C        DEC $3C,X
$F116: 38           SEC
$F117: 78           SEI
$F118: 70 0E        BVS $F128
$F11A: 1E 26 80     ASL $8026,X
$F11D: 82          .byte $82
$F11E: 80          .byte $80
$F11F: D1 0F        CMP ($0F),Y
$F121: 28           PLP
$F122: D2          .byte $D2
$F123: 03          .byte $03
$F124: 3C          .byte $3C
$F125: 22          .byte $22
$F126: D1 0F        CMP ($0F),Y
$F128: 90 2C        BCC $F156
$F12A: D1 C0        CMP ($C0),Y
$F12C: 20 25 80     JSR $8025      ; -> $8025
$F12F: D2          .byte $D2
$F130: 71 7F        ADC ($7F),Y
$F132: 2A           ROL
$F133: D2          .byte $D2
$F134: 00           BRK
$F135: 71 21        ADC ($21),Y
$F137: 80          .byte $80
$F138: E2          .byte $E2
$F139: CE 2B D2     DEC $D22B      ; -> $D22B
$F13C: 00           BRK
$F13D: C0 21        CPY #21
$F13F: 80          .byte $80
$F140: 26 27        ROL $27
$F142: 20 27 C0     JSR $C027      ; -> $C027
$F145: 20 23 80     JSR $8023      ; -> $8023
$F148: 63          .byte $63
$F149: 21 80        AND ($80,X)
$F14B: 64          .byte $64
$F14C: 21 C0        AND ($C0,X)
$F14E: 20 2D 40     JSR $402D
$F151: D2          .byte $D2
$F152: F0 70        BEQ $F1C4
$F154: C0 20        CPY #20
$F156: 62          .byte $62
$F157: D2          .byte $D2
$F158: FC          .byte $FC
$F159: 7C          .byte $7C
$F15A: 80          .byte $80
$F15B: D1 03        CMP ($03),Y
$F15D: C0 30        CPY #30
$F15F: D1 C1        CMP ($C1),Y
$F161: 33          .byte $33
$F162: D1 00        CMP ($00),Y
$F164: 25 90        AND $90
$F166: D1 FF        CMP ($FF),Y
$F168: E2          .byte $E2
$F169: CC D2 FF     CPY $FFD2      ; -> $FFD2
$F16C: 0E 21 D1     ASL $D121      ; -> $D121
$F16F: 0E 80 2F     ASL $2F80
$F172: D6 EF        DEC $EF,X
$F174: EE 0E FE     INC $FE0E      ; -> $FE0E
$F177: FC          .byte $FC
$F178: 3C          .byte $3C
$F179: 80          .byte $80
$F17A: 26 D1        ROL $D1
$F17C: FC          .byte $FC
$F17D: 36 D2        ROL $D2,X
$F17F: 3C          .byte $3C
$F180: 7C          .byte $7C
$F181: C0 D1        CPY #D1
$F183: 00           BRK
$F184: 28           PLP
$F185: 90 53        BCC $F1DA
$F187: 21 90        AND ($90,X)
$F189: 54          .byte $54
$F18A: 21 C0        AND ($C0,X)
$F18C: 20 E2 F8     JSR $F8E2      ; -> $F8E2
$F18F: B0 D4        BCS $F165
$F191: 7C          .byte $7C
$F192: 00           BRK
$F193: 1E 00 22     ASL $2200,X
$F196: C0 D2        CPY #D2
$F198: 03          .byte $03
$F199: 00           BRK
$F19A: 23          .byte $23
$F19B: A0 D6        LDY #D6
$F19D: 0E 00 FF     ASL $FF00      ; -> $FF00
$F1A0: 00           BRK
$F1A1: FF          .byte $FF
$F1A2: CC A0 D6     CPY $D6A0      ; -> $D6A0
$F1A5: 3C          .byte $3C
$F1A6: 00           BRK
$F1A7: FE 00 EE     INC $EE00,X
$F1AA: EF          .byte $EF
$F1AB: A0 D6        LDY #D6
$F1AD: 7C          .byte $7C
$F1AE: 00           BRK
$F1AF: 1C          .byte $1C
$F1B0: 00           BRK
$F1B1: 1C          .byte $1C
$F1B2: FC          .byte $FC
$F1B3: C0 D1        CPY #D1
$F1B5: 07          .byte $07
$F1B6: C0 30        CPY #30
$F1B8: D2          .byte $D2
$F1B9: FF          .byte $FF
$F1BA: 00           BRK
$F1BB: 23          .byte $23
$F1BC: C0 D2        CPY #D2
$F1BE: FF          .byte $FF
$F1BF: 00           BRK
$F1C0: 24 C0        BIT $C0
$F1C2: D1 F8        CMP ($F8),Y
$F1C4: C0 D5        CPY #D5
$F1C6: F0 70        BEQ $F238
$F1C8: 78           SEI
$F1C9: 00           BRK
$F1CA: 3C          .byte $3C
$F1CB: 80          .byte $80
$F1CC: 26 D1        ROL $D1
$F1CE: 00           BRK
$F1CF: 32          .byte $32
$F1D0: D2          .byte $D2
$F1D1: 00           BRK
$F1D2: 1E 80 22     ASL $2280,X
$F1D5: D1 00        CMP ($00),Y
$F1D7: 25 D3        AND $D3
$F1D9: 07          .byte $07
$F1DA: 00           BRK
$F1DB: 0F          .byte $0F
$F1DC: 80          .byte $80
$F1DD: D6 0F        DEC $0F,X
$F1DF: 1E 00 C1     ASL $C100,X
$F1E2: C0 80        CPY #80
$F1E4: A0 25        LDY #25
$F1E6: D2          .byte $D2
$F1E7: 00           BRK
$F1E8: FF          .byte $FF
$F1E9: 2A           ROL
$F1EA: D2          .byte $D2
$F1EB: 00           BRK
$F1EC: 71 80        ADC ($80),Y
$F1EE: 21 D2        AND ($D2,X)
$F1F0: 00           BRK
$F1F1: EE 2B D2     INC $D22B      ; -> $D22B
$F1F4: 00           BRK
$F1F5: CE 80 21     DEC $2180
$F1F8: D2          .byte $D2
$F1F9: 00           BRK
$F1FA: 1C          .byte $1C
$F1FB: 27          .byte $27
$F1FC: D2          .byte $D2
$F1FD: 00           BRK
$F1FE: 1C          .byte $1C
$F1FF: 80          .byte $80
$F200: 27          .byte $27
$F201: C0 20        CPY #20
$F203: 23          .byte $23
$F204: D1 00        CMP ($00),Y
$F206: 33          .byte $33
$F207: D2          .byte $D2
$F208: 00           BRK
$F209: 01 80        ORA ($80,X)
$F20B: 21 D1        AND ($D1,X)
$F20D: 00           BRK
$F20E: 34          .byte $34
$F20F: D2          .byte $D2
$F210: 00           BRK
$F211: E0 80        CPX #80
$F213: 21 C0        AND ($C0,X)
$F215: 20 2D 80     JSR $802D      ; -> $802D
$F218: D4          .byte $D4
$F219: 1E 0E 00     ASL $000E,X
$F21C: 0C          .byte $0C
$F21D: A0 42        LDY #42
$F21F: D1 00        CMP ($00),Y
$F221: 52          .byte $52
$F222: 80          .byte $80
$F223: D4          .byte $D4
$F224: 1E 3C 00     ASL $003C,X
$F227: 18           CLC
$F228: A0 25        LDY #25
$F22A: 40           RTI
$F22B: 45 60        EOR $60
$F22D: D3          .byte $D3
$F22E: 80          .byte $80
$F22F: FF          .byte $FF
$F230: 71 30        ADC ($30),Y
$F232: D1 BF        CMP ($BF),Y
$F234: 2C D1 FF     BIT $FFD1      ; -> $FFD1
$F237: 60           RTS
$F238: D3          .byte $D3
$F239: 30 FF        BMI $F23A
$F23B: C0 20        CPY #20
$F23D: D2          .byte $D2
$F23E: 30 B7        BMI $F1F7
$F240: 29 D1        AND #D1
$F242: FF          .byte $FF
$F243: 60           RTS
$F244: D2          .byte $D2
$F245: 07          .byte $07
$F246: FF          .byte $FF
$F247: 40           RTI
$F248: D1 F7        CMP ($F7),Y
$F24A: 28           PLP
$F24B: D1 FF        CMP ($FF),Y
$F24D: 70 D1        BVS $F220
$F24F: 01 70        ORA ($70,X)
$F251: D1 01        CMP ($01),Y
$F253: 60           RTS
$F254: D2          .byte $D2
$F255: 01 FF        ORA ($FF,X)
$F257: 23          .byte $23
$F258: D1 00        CMP ($00),Y
$F25A: 43          .byte $43
$F25B: D1 FF        CMP ($FF),Y
$F25D: 60           RTS
$F25E: D2          .byte $D2
$F25F: E0 FF        CPX #FF
$F261: 24 D1        BIT $D1
$F263: 00           BRK
$F264: 44          .byte $44
$F265: D1 FF        CMP ($FF),Y
$F267: 70 D1        BVS $F23A
$F269: E0 70        CPX #70
$F26B: D2          .byte $D2
$F26C: E0 1E        CPX #1E
$F26E: 70 D1        BVS $F241
$F270: 1E 70 D1     ASL $D170,X
$F273: 03          .byte $03
$F274: 70 D1        BVS $F247
$F276: 03          .byte $03
$F277: 70 D1        BVS $F24A
$F279: FF          .byte $FF
$F27A: 70 D1        BVS $F24D
$F27C: FF          .byte $FF
$F27D: 70 D1        BVS $F250
$F27F: 01 70        ORA ($70,X)
$F281: D1 01        CMP ($01),Y
$F283: 70 D1        BVS $F256
$F285: E0 70        CPX #70
$F287: D1 E0        CMP ($E0),Y
$F289: 70 00        BVS $F28B
$F28B: 00           BRK
$F28C: 00           BRK
$F28D: 00           BRK
$F28E: 00           BRK
$F28F: 00           BRK
$F290: 00           BRK
$F291: 00           BRK
$F292: 00           BRK
$F293: 00           BRK
$F294: 00           BRK
$F295: 00           BRK
$F296: 00           BRK
$F297: 00           BRK
$F298: 00           BRK
$F299: 00           BRK
$F29A: 00           BRK
$F29B: 00           BRK
$F29C: 00           BRK
$F29D: 40           RTI
$F29E: 50 50        BVC $F2F0
$F2A0: 10 00        BPL $F2A2
$F2A2: 00           BRK
$F2A3: 00           BRK
$F2A4: 00           BRK
$F2A5: 04          .byte $04
$F2A6: 05 05        ORA $05
$F2A8: 01 00        ORA ($00,X)
$F2AA: 00           BRK
$F2AB: 00           BRK
$F2AC: 00           BRK
$F2AD: 00           BRK
$F2AE: 00           BRK
$F2AF: 00           BRK
$F2B0: 00           BRK
$F2B1: 00           BRK
$F2B2: 00           BRK
$F2B3: 00           BRK
$F2B4: 00           BRK
$F2B5: 00           BRK
$F2B6: 00           BRK
$F2B7: 00           BRK
$F2B8: 00           BRK
$F2B9: 00           BRK
$F2BA: 00           BRK
$F2BB: 00           BRK
$F2BC: 00           BRK
$F2BD: 00           BRK
$F2BE: 00           BRK
$F2BF: 00           BRK
$F2C0: 00           BRK
$F2C1: 00           BRK
$F2C2: 00           BRK
$F2C3: 80          .byte $80
$F2C4: E0 10        CPX #10
$F2C6: 00           BRK
$F2C7: F0 C0        BEQ $F289
$F2C9: 60           RTS
$F2CA: 40           RTI
$F2CB: 00           BRK
$F2CC: 46 02        LSR $02
$F2CE: 01 03        ORA ($03,X)
$F2D0: 04          .byte $04
$F2D1: 05 06        ORA $06
$F2D3: 07          .byte $07
$F2D4: 08           PHP
$F2D5: 09 0A        ORA #0A
$F2D7: 0B          .byte $0B
$F2D8: 0C          .byte $0C
$F2D9: 0D 0E C0     ORA $C00E      ; -> $C00E
$F2DC: C0 C0        CPY #C0
$F2DE: C0 C0        CPY #C0
$F2E0: C0 C0        CPY #C0
$F2E2: C0 C0        CPY #C0
$F2E4: C0 C0        CPY #C0
$F2E6: C0 C0        CPY #C0
$F2E8: C0 C0        CPY #C0
$F2EA: C0 C0        CPY #C0
$F2EC: C0 C0        CPY #C0
$F2EE: C0 C0        CPY #C0
$F2F0: C0 C0        CPY #C0
$F2F2: C0 C0        CPY #C0
$F2F4: C0 C0        CPY #C0
$F2F6: 70 D1        BVS $F2C9
$F2F8: 01 20        ORA ($20,X)
$F2FA: 22          .byte $22
$F2FB: D1 03        CMP ($03),Y
$F2FD: C0 C0        CPY #C0
$F2FF: D1 00        CMP ($00),Y
$F301: FB          .byte $FB
$F302: 04          .byte $04
$F303: C0 90        CPY #90
$F305: FB          .byte $FB
$F306: 0F          .byte $0F
$F307: C0 90        CPY #90
$F309: FB          .byte $FB
$F30A: 1A          .byte $1A
$F30B: C0 A0        CPY #A0
$F30D: D2          .byte $D2
$F30E: 25 00        AND $00
$F310: F8           SED
$F311: 26 C0        ROL $C0
$F313: 90 FB        BCC $F310
$F315: 2E C0 90     ROL $90C0      ; -> $90C0
$F318: FB          .byte $FB
$F319: 39 C0 A0     AND $A0C0,Y
$F31C: D3          .byte $D3
$F31D: 44          .byte $44
$F31E: 00           BRK
$F31F: 45 31        EOR $31
$F321: D1 47        CMP ($47),Y
$F323: 21 D1        AND ($D1,X)
$F325: 48           PHA
$F326: C0 C0        CPY #C0
$F328: C0 C0        CPY #C0
$F32A: C0 C0        CPY #C0
$F32C: C0 C0        CPY #C0
$F32E: C0 C0        CPY #C0
$F330: C0 C0        CPY #C0
$F332: C0 C0        CPY #C0
$F334: C0 C0        CPY #C0
$F336: C0 C0        CPY #C0
$F338: C0 C0        CPY #C0
$F33A: C0 C0        CPY #C0
$F33C: C0 C0        CPY #C0
$F33E: C0 C0        CPY #C0
$F340: C0 C0        CPY #C0
$F342: C0 C0        CPY #C0
$F344: C0 C0        CPY #C0
$F346: B0 00        BCS $F348
$F348: 0F          .byte $0F
$F349: 02          .byte $02
$F34A: 12          .byte $12
$F34B: 22          .byte $22
$F34C: 0F          .byte $0F
$F34D: 12          .byte $12
$F34E: 22          .byte $22
$F34F: 32          .byte $32
$F350: 0F          .byte $0F
$F351: 06 07        ASL $07
$F353: 08           PHP
$F354: 0F          .byte $0F
$F355: 09 0A        ORA #0A
$F357: 0B          .byte $0B
$F358: 20 1E 5E     JSR $5E1E
$F35B: 04          .byte $04
$F35C: 16 03        ASL $03,X
$F35E: 56 03        LSR $03,X
$F360: DA          .byte $DA
$F361: 03          .byte $03
$F362: 00           BRK
$F363: FF          .byte $FF
$F364: 7F          .byte $7F
$F365: FE 01 E0     INC $E001,X
$F368: 03          .byte $03
$F369: 80          .byte $80
$F36A: 07          .byte $07
$F36B: 0F          .byte $0F
$F36C: FC          .byte $FC
$F36D: B3          .byte $B3
$F36E: F0 FD        BEQ $F36D
$F370: 36 3F        ROL $3F,X
$F372: C0 C0        CPY #C0
$F374: 50 D3        BVC $F349
$F376: 0F          .byte $0F
$F377: 19 18 C0     ORA $C018,Y
$F37A: D4          .byte $D4
$F37B: 00           BRK
$F37C: 3E B3 33     ROL $33B3,X
$F37F: C0 D4        CPY #D4
$F381: 00           BRK
$F382: 01 03        ORA ($03,X)
$F384: 07          .byte $07
$F385: C0 D9        CPY #D9
$F387: 00           BRK
$F388: 8F          .byte $8F
$F389: 8C 98 1E     STY $1E98
$F38C: 07          .byte $07
$F38D: 01 19        ORA ($19,X)
$F38F: 0F          .byte $0F
$F390: B0 D1        BCS $F363
$F392: 3E 3B D1     ROL $D13B,X
$F395: 3E B0 D3     ROL $D3B0,X
$F398: 05 01        ORA $01
$F39A: 71 24        ADC ($24),Y
$F39C: B0 D5        BCS $F373
$F39E: 9E          .byte $9E
$F39F: 93          .byte $93
$F3A0: 83          .byte $83
$F3A1: 9B          .byte $9B
$F3A2: 8E B0 C1     STX $C1B0      ; -> $C1B0
$F3A5: 71 D3        ADC ($D3),Y
$F3A7: E0 C4        CPX #C4
$F3A9: C8           INY
$F3AA: 27          .byte $27
$F3AB: 31 D3        AND ($D3),Y
$F3AD: E0 DB        CPX #DB
$F3AF: D7          .byte $D7
$F3B0: E2          .byte $E2
$F3B1: BF          .byte $BF
$F3B2: 31 50        AND ($50),Y
$F3B4: 31 D1        AND ($D1),Y
$F3B6: 00           BRK
$F3B7: 81 42        STA ($42,X)
$F3B9: 41 42        EOR ($42,X)
$F3BB: 71 D1        ADC ($D1),Y
$F3BD: FC          .byte $FC
$F3BE: 71 D1        ADC ($D1),Y
$F3C0: FC          .byte $FC
$F3C1: 51 D3        EOR ($D3),Y
$F3C3: E0 00        CPX #00
$F3C5: 1C          .byte $1C
$F3C6: 51 D1        EOR ($D1),Y
$F3C8: E0 20        CPX #20
$F3CA: 51 D1        EOR ($D1),Y
$F3CC: 07          .byte $07
$F3CD: 20 51 D1     JSR $D151      ; -> $D151
$F3D0: 07          .byte $07
$F3D1: 20 61 D2     JSR $D261      ; -> $D261
$F3D4: 7F          .byte $7F
$F3D5: 0F          .byte $0F
$F3D6: 61 D2        ADC ($D2,X)
$F3D8: 7F          .byte $7F
$F3D9: 8F          .byte $8F
$F3DA: 21 D6        AND ($D6,X)
$F3DC: FE FC E0     INC $E0FC,X
$F3DF: F0 E1        BEQ $F3C2
$F3E1: C2          .byte $C2
$F3E2: 21 D6        AND ($D6,X)
$F3E4: FE FD E0     INC $E0FD,X
$F3E7: F7          .byte $F7
$F3E8: EE DD 80     INC $80DD      ; -> $80DD
$F3EB: D2          .byte $D2
$F3EC: 7F          .byte $7F
$F3ED: 0F          .byte $0F
$F3EE: E4 F7        CPX $F7
$F3F0: E2          .byte $E2
$F3F1: EF          .byte $EF
$F3F2: 70 D2        BVS $F3C6
$F3F4: 01 FF        ORA ($FF,X)
$F3F6: 63          .byte $63
$F3F7: D2          .byte $D2
$F3F8: FD 7F 71     SBC $717F,X
$F3FB: D1 7F        CMP ($7F),Y
$F3FD: A1 D5        LDA ($D5,X)
$F3FF: E1 F8        SBC ($F8,X)
$F401: FC          .byte $FC
$F402: FE F8 31     INC $31F8,X
$F405: D5 E1        CMP $E1,X
$F407: FA          .byte $FA
$F408: FD FE F9     SBC $F9FE,X
$F40B: 41 D4        EOR ($D4,X)
$F40D: F0 00        BEQ $F40F
$F40F: 03          .byte $03
$F410: 00           BRK
$F411: 41 D7        EOR ($D7,X)
$F413: F0 0F        BEQ $F424
$F415: 7C          .byte $7C
$F416: FF          .byte $FF
$F417: F0 C1        BEQ $F3DA
$F419: 80          .byte $80
$F41A: 20 DC 1F     JSR $1FDC
$F41D: C0 00        CPY #00
$F41F: F0 C0        BEQ $F3E1
$F421: 80          .byte $80
$F422: 00           BRK
$F423: F8           SED
$F424: E0 3F        CPX #3F
$F426: FF          .byte $FF
$F427: E0 40        CPX #40
$F429: D1 80        CMP ($80),Y
$F42B: 70 D3        BVS $F400
$F42D: 7F          .byte $7F
$F42E: 88           DEY
$F42F: BB          .byte $BB
$F430: C0 D5        CPY #D5
$F432: 00           BRK
$F433: FF          .byte $FF
$F434: F6 76        INC $76,X
$F436: 01 70        ORA ($70,X)
$F438: D7          .byte $D7
$F439: 71 3E        ADC ($3E),Y
$F43B: 3F          .byte $3F
$F43C: 00           BRK
$F43D: 1F          .byte $1F
$F43E: FF          .byte $FF
$F43F: 3F          .byte $3F
$F440: 21 D1        AND ($D1,X)
$F442: 0F          .byte $0F
$F443: 20 D1 03     JSR $03D1
$F446: 30 D5        BMI $F41D
$F448: FF          .byte $FF
$F449: 0F          .byte $0F
$F44A: F0 00        BEQ $F44C
$F44C: FC          .byte $FC
$F44D: 51 D3        EOR ($D3),Y
$F44F: 3F          .byte $3F
$F450: 00           BRK
$F451: FF          .byte $FF
$F452: 30 21        BMI $F475
$F454: D1 3F        CMP ($3F),Y
$F456: 20 61 D3     JSR $D361      ; -> $D361
$F459: 7F          .byte $7F
$F45A: 80          .byte $80
$F45B: 7F          .byte $7F
$F45C: 20 31 D5     JSR $D531      ; -> $D531
$F45F: 7F          .byte $7F
$F460: 00           BRK
$F461: 80          .byte $80
$F462: FF          .byte $FF
$F463: F8           SED
$F464: 41 D2        EOR ($D2,X)
$F466: 00           BRK
$F467: FF          .byte $FF
$F468: 20 41 20     JSR $2041
$F46B: D2          .byte $D2
$F46C: FF          .byte $FF
$F46D: 00           BRK
$F46E: 41 D4        EOR ($D4,X)
$F470: 7F          .byte $7F
$F471: 80          .byte $80
$F472: 7F          .byte $7F
$F473: 00           BRK
$F474: 41 D4        EOR ($D4,X)
$F476: 7F          .byte $7F
$F477: 00           BRK
$F478: 80          .byte $80
$F479: 00           BRK
$F47A: 51 D3        EOR ($D3),Y
$F47C: 00           BRK
$F47D: FF          .byte $FF
$F47E: 00           BRK
$F47F: 51 30        EOR ($30),Y
$F481: 31 D1        AND ($D1),Y
$F483: FE 40 31     INC $3140,X
$F486: D3          .byte $D3
$F487: FE 01 FF     INC $FF01,X
$F48A: 20 D4 FF     JSR $FFD4      ; -> $FFD4
$F48D: F8           SED
$F48E: C0 07        CPY #07
$F490: 40           RTI
$F491: D4          .byte $D4
$F492: FF          .byte $FF
$F493: F8           SED
$F494: C7          .byte $C7
$F495: 38           SEC
$F496: 21 20        AND ($20,X)
$F498: D3          .byte $D3
$F499: 04          .byte $04
$F49A: 18           CLC
$F49B: E0 50        CPX #50
$F49D: D3          .byte $D3
$F49E: 3B          .byte $3B
$F49F: E7          .byte $E7
$F4A0: 1F          .byte $1F
$F4A1: 31 A0        AND ($A0),Y
$F4A3: D1 EF        CMP ($EF),Y
$F4A5: E3          .byte $E3
$F4A6: DF          .byte $DF
$F4A7: D2          .byte $D2
$F4A8: BF          .byte $BF
$F4A9: 7F          .byte $7F
$F4AA: 20 54 D1     JSR $D154      ; -> $D154
$F4AD: 03          .byte $03
$F4AE: 20 5D D1     JSR $D15D      ; -> $D15D
$F4B1: FB          .byte $FB
$F4B2: 20 61 D2     JSR $D261      ; -> $D261
$F4B5: 0F          .byte $0F
$F4B6: 07          .byte $07
$F4B7: 61 D5        ADC ($D5,X)
$F4B9: 0F          .byte $0F
$F4BA: 07          .byte $07
$F4BB: F0 E4        BEQ $F4A1
$F4BD: C8           INY
$F4BE: 27          .byte $27
$F4BF: D6 C0        DEC $C0,X
$F4C1: E0 FC        CPX #FC
$F4C3: F3          .byte $F3
$F4C4: E3          .byte $E3
$F4C5: C3          .byte $C3
$F4C6: E2          .byte $E2
$F4C7: 83          .byte $83
$F4C8: D3          .byte $D3
$F4C9: C1 E0        CMP ($E0,X)
$F4CB: FC          .byte $FC
$F4CC: 80          .byte $80
$F4CD: 61 A0        ADC ($A0,X)
$F4CF: D3          .byte $D3
$F4D0: CC F5 C4     CPY $C4F5      ; -> $C4F5
$F4D3: 21 D1        AND ($D1,X)
$F4D5: FE A0 D3     INC $D3A0,X
$F4D8: 4B          .byte $4B
$F4D9: BB          .byte $BB
$F4DA: 3B          .byte $3B
$F4DB: 21 40        AND ($40,X)
$F4DD: D1 01        CMP ($01),Y
$F4DF: 50 DB        BVC $F4BC
$F4E1: 1E 3E DC     ASL $DC3E,X
$F4E4: 1B          .byte $1B
$F4E5: FB          .byte $FB
$F4E6: F9 01 00     SBC $0001,Y
$F4E9: 1E 00 C0     ASL $C000,X
$F4EC: 70 D1        BVS $F4BF
$F4EE: 37          .byte $37
$F4EF: E3          .byte $E3
$F4F0: EF          .byte $EF
$F4F1: E2          .byte $E2
$F4F2: F7          .byte $F7
$F4F3: D3          .byte $D3
$F4F4: FB          .byte $FB
$F4F5: 00           BRK
$F4F6: 7F          .byte $7F
$F4F7: 70 D1        BVS $F4CA
$F4F9: 80          .byte $80
$F4FA: 21 D6        AND ($D6,X)
$F4FC: 80          .byte $80
$F4FD: DF          .byte $DF
$F4FE: E0 FF        CPX #FF
$F500: 03          .byte $03
$F501: F8           SED
$F502: 30 D1        BMI $F4D5
$F504: 3F          .byte $3F
$F505: 20 D2 04     JSR $04D2
$F508: 07          .byte $07
$F509: 21 D5        AND ($D5,X)
$F50B: 00           BRK
$F50C: C0 00        CPY #00
$F50E: FF          .byte $FF
$F50F: EF          .byte $EF
$F510: 40           RTI
$F511: D1 FF        CMP ($FF),Y
$F513: 20 D1 10     JSR $10D1
$F516: 31 30        AND ($30),Y
$F518: D2          .byte $D2
$F519: FC          .byte $FC
$F51A: 7F          .byte $7F
$F51B: 40           RTI
$F51C: D1 FF        CMP ($FF),Y
$F51E: 20 D1 80     JSR $80D1      ; -> $80D1
$F521: E3          .byte $E3
$F522: F5 30        SBC $30,X
$F524: D2          .byte $D2
$F525: 7F          .byte $7F
$F526: FF          .byte $FF
$F527: 40           RTI
$F528: D1 FF        CMP ($FF),Y
$F52A: 30 31        BMI $F55D
$F52C: 30 D2        BMI $F500
$F52E: FF          .byte $FF
$F52F: C7          .byte $C7
$F530: 40           RTI
$F531: D1 FF        CMP ($FF),Y
$F533: 20 D1 38     JSR $38D1
$F536: 33          .byte $33
$F537: 30 D2        BMI $F50B
$F539: C0 FF        CPY #FF
$F53B: 40           RTI
$F53C: D1 FF        CMP ($FF),Y
$F53E: 30 E3        BMI $F523
$F540: BF          .byte $BF
$F541: 30 D1        BMI $F514
$F543: 07          .byte $07
$F544: 50 D1        BVC $F517
$F546: FC          .byte $FC
$F547: 20 D9 FF     JSR $FFD9      ; -> $FFD9
$F54A: FE F1 FE     INC $FEF1,X
$F54D: 00           BRK
$F54E: 03          .byte $03
$F54F: 00           BRK
$F550: FF          .byte $FF
$F551: 01 70        ORA ($70,X)
$F553: D3          .byte $D3
$F554: FA          .byte $FA
$F555: 00           BRK
$F556: 7B          .byte $7B
$F557: 20 D4 E0     JSR $E0D4      ; -> $E0D4
$F55A: 1B          .byte $1B
$F55B: FB          .byte $FB
$F55C: 90 70        BCC $F5CE
$F55E: D4          .byte $D4
$F55F: 6E 00 E0     ROR $E000      ; -> $E000
$F562: 1E 20 23     ASL $2320,X
$F565: D1 53        CMP ($53),Y
$F567: 36 D1        ROL $D1,X
$F569: 00           BRK
$F56A: 36 D1        ROL $D1,X
$F56C: AB          .byte $AB
$F56D: 26 D3        ROL $D3
$F56F: FB          .byte $FB
$F570: 00           BRK
$F571: 1B          .byte $1B
$F572: E2          .byte $E2
$F573: FB          .byte $FB
$F574: 41 D1        EOR ($D1,X)
$F576: 0F          .byte $0F
$F577: 71 D1        ADC ($D1),Y
$F579: 0F          .byte $0F
$F57A: 31 D1        AND ($D1),Y
$F57C: FE 71 D1     INC $D171,X
$F57F: FE 71 20     INC $2071,X
$F582: 61 20        ADC ($20,X)
$F584: 61 20        ADC ($20,X)
$F586: 23          .byte $23
$F587: 41 20        EOR ($20,X)
$F589: 23          .byte $23
$F58A: 41 50        EOR ($50,X)
$F58C: 31 20        AND ($20),Y
$F58E: D1 DF        CMP ($DF),Y
$F590: 20 31 50     JSR $5031
$F593: 31 20        AND ($20),Y
$F595: D1 FF        CMP ($FF),Y
$F597: 20 31 60     JSR $6031
$F59A: D2          .byte $D2
$F59B: E0 FF        CPX #FF
$F59D: 20 D1 FF     JSR $FFD1      ; -> $FFD1
$F5A0: 30 D2        BMI $F574
$F5A2: E0 FF        CPX #FF
$F5A4: 50 D3        BVC $F579
$F5A6: 0F          .byte $0F
$F5A7: 07          .byte $07
$F5A8: FF          .byte $FF
$F5A9: 20 D1 77     JSR $77D1
$F5AC: 20 D3 0F     JSR $0FD3
$F5AF: 07          .byte $07
$F5B0: FF          .byte $FF
$F5B1: 20 22 41     JSR $4122
$F5B4: 20 22 41     JSR $4122
$F5B7: D2          .byte $D2
$F5B8: 03          .byte $03
$F5B9: 07          .byte $07
$F5BA: 61 D2        ADC ($D2,X)
$F5BC: 03          .byte $03
$F5BD: 07          .byte $07
$F5BE: 61 30        ADC ($30,X)
$F5C0: D2          .byte $D2
$F5C1: FF          .byte $FF
$F5C2: 00           BRK
$F5C3: 61 D2        ADC ($D2,X)
$F5C5: 00           BRK
$F5C6: FF          .byte $FF
$F5C7: C0 40        CPY #40
$F5C9: D1 C9        CMP ($C9),Y
$F5CB: E2          .byte $E2
$F5CC: DD C0 D2     CMP $D2C0,X
$F5CF: 00           BRK
$F5D0: B2          .byte $B2
$F5D1: E2          .byte $E2
$F5D2: B7          .byte $B7
$F5D3: C0 D2        CPY #D2
$F5D5: 00           BRK
$F5D6: 6C E2 6D     JMP $6DE2
$F5D9: C0 D2        CPY #D2
$F5DB: 00           BRK
$F5DC: 98           TYA
$F5DD: E2          .byte $E2
$F5DE: D8           CLD
$F5DF: C0 D4        CPY #D4
$F5E1: 00           BRK
$F5E2: 3C          .byte $3C
$F5E3: 66 78        ROR $78
$F5E5: B0 24        BCS $F60B
$F5E7: E3          .byte $E3
$F5E8: CD B0 27     CMP $27B0
$F5EB: D1 F1        CMP ($F1),Y
$F5ED: E2          .byte $E2
$F5EE: 9B          .byte $9B
$F5EF: C0 D2        CPY #D2
$F5F1: 00           BRK
$F5F2: E7          .byte $E7
$F5F3: 2E C0 D2     ROL $D2C0      ; -> $D2C0
$F5F6: 00           BRK
$F5F7: 83          .byte $83
$F5F8: E2          .byte $E2
$F5F9: 06 C0        ASL $C0
$F5FB: D4          .byte $D4
$F5FC: 00           BRK
$F5FD: 8F          .byte $8F
$F5FE: D9 19 C0     CMP $C019,Y
$F601: D2          .byte $D2
$F602: 00           BRK
$F603: 3F          .byte $3F
$F604: 2B          .byte $2B
$F605: C0 D2        CPY #D2
$F607: 00           BRK
$F608: E0 E2        CPX #E2
$F60A: 30 C0        BMI $F5CC
$F60C: D4          .byte $D4
$F60D: 00           BRK
$F60E: 39 6D 61     AND $616D,Y
$F611: C0 D2        CPY #D2
$F613: 00           BRK
$F614: F0 E2        BEQ $F5F8
$F616: 98           TYA
$F617: E2          .byte $E2
$F618: 77          .byte $77
$F619: D1 63        CMP ($63),Y
$F61B: C0 D1        CPY #D1
$F61D: 00           BRK
$F61E: E2          .byte $E2
$F61F: 1D D1 18     ORA $18D1,X
$F622: C0 D1        CPY #D1
$F624: 00           BRK
$F625: E2          .byte $E2
$F626: C7          .byte $C7
$F627: D1 C6        CMP ($C6),Y
$F629: C0 D4        CPY #D4
$F62B: 00           BRK
$F62C: 70 73        BVS $F6A1
$F62E: 33          .byte $33
$F62F: C0 D4        CPY #D4
$F631: 00           BRK
$F632: 1E 66 3C     ASL $3C66,X
$F635: C0 D1        CPY #D1
$F637: 00           BRK
$F638: E2          .byte $E2
$F639: CD D1 7D     CMP $7DD1
$F63C: C0 D1        CPY #D1
$F63E: 00           BRK
$F63F: E2          .byte $E2
$F640: 9B          .byte $9B
$F641: D1 F1        CMP ($F1),Y
$F643: C0 D1        CPY #D1
$F645: 00           BRK
$F646: 2E D1 E6     ROL $E6D1      ; -> $E6D1
$F649: C0 D4        CPY #D4
$F64B: 00           BRK
$F64C: 06 36        ASL $36
$F64E: 33          .byte $33
$F64F: C0 D4        CPY #D4
$F651: 00           BRK
$F652: 19 D9 8F     ORA $8FD9,Y
$F655: C0 D1        CPY #D1
$F657: 00           BRK
$F658: 2B          .byte $2B
$F659: D1 33        CMP ($33),Y
$F65B: C0 D2        CPY #D2
$F65D: 00           BRK
$F65E: 30 2E        BMI $F68E
$F660: C0 D4        CPY #D4
$F662: 00           BRK
$F663: 61 6D        ADC ($6D,X)
$F665: 39 C0 D1     AND $D1C0,Y
$F668: 00           BRK
$F669: E3          .byte $E3
$F66A: 98           TYA
$F66B: C0 10        CPY #10
$F66D: 00           BRK
$F66E: 00           BRK
$F66F: 00           BRK
$F670: 00           BRK
$F671: 00           BRK
$F672: 00           BRK
$F673: 00           BRK
$F674: 00           BRK
$F675: 00           BRK
$F676: 00           BRK
$F677: 00           BRK
$F678: 00           BRK
$F679: A0 20        LDY #20
$F67B: 00           BRK
$F67C: 00           BRK
$F67D: 00           BRK
$F67E: 0A           ASL
$F67F: 0A           ASL
$F680: 0A           ASL
$F681: 0A           ASL
$F682: 0A           ASL
$F683: 0A           ASL
$F684: 0A           ASL
$F685: 0A           ASL
$F686: 00           BRK
$F687: 00           BRK
$F688: 00           BRK
$F689: 00           BRK
$F68A: 00           BRK
$F68B: 00           BRK
$F68C: 00           BRK
$F68D: 00           BRK
$F68E: 05 05        ORA $05
$F690: A5 A5        LDA $A5
$F692: A5 25        LDA $25
$F694: 05 05        ORA $05
$F696: 00           BRK
$F697: 00           BRK
$F698: 00           BRK
$F699: 00           BRK
$F69A: 00           BRK
$F69B: 00           BRK
$F69C: 00           BRK
$F69D: 00           BRK
$F69E: 00           BRK
$F69F: 00           BRK
$F6A0: 00           BRK
$F6A1: 00           BRK
$F6A2: 00           BRK
$F6A3: 00           BRK
$F6A4: 00           BRK
$F6A5: 00           BRK
$F6A6: 80          .byte $80
$F6A7: E0 10        CPX #10
$F6A9: 00           BRK
$F6AA: F0 C0        BEQ $F66C
$F6AC: 60           RTS
$F6AD: 40           RTI
$F6AE: 00           BRK
$F6AF: 09 42        ORA #42
$F6B1: 3A          .byte $3A
$F6B2: 28           PLP
$F6B3: 3D 01 02     AND $0201,X
$F6B6: 03          .byte $03
$F6B7: 04          .byte $04
$F6B8: 05 06        ORA $06
$F6BA: 07          .byte $07
$F6BB: 08           PHP
$F6BC: 0A           ASL
$F6BD: 0B          .byte $0B
$F6BE: C0 C0        CPY #C0
$F6C0: C0 C0        CPY #C0
$F6C2: C0 C0        CPY #C0
$F6C4: C0 C0        CPY #C0
$F6C6: C0 C0        CPY #C0
$F6C8: C0 C0        CPY #C0
$F6CA: C0 C0        CPY #C0
$F6CC: C0 C0        CPY #C0
$F6CE: C0 C0        CPY #C0
$F6D0: C0 90        CPY #90
$F6D2: F4          .byte $F4
$F6D3: 01 C0        ORA ($C0,X)
$F6D5: C0 40        CPY #40
$F6D7: F4          .byte $F4
$F6D8: 05 C0        ORA $C0
$F6DA: 30 C1        BMI $F69D
$F6DC: C1 C1        CMP ($C1,X)
$F6DE: C1 C1        CMP ($C1,X)
$F6E0: C1 C1        CMP ($C1,X)
$F6E2: 21 F3        AND ($F3,X)
$F6E4: 0A           ASL
$F6E5: C1 41        CMP ($41,X)
$F6E7: F4          .byte $F4
$F6E8: 0D 81 F4     ORA $F481      ; -> $F481
$F6EB: 11 C1        ORA ($C1),Y
$F6ED: 21 F0        AND ($F0,X)
$F6EF: 15 D2        ORA $D2,X
$F6F1: 25 26        AND $26
$F6F3: C1 21        CMP ($21,X)
$F6F5: D1 27        CMP ($27),Y
$F6F7: 24 F0        BIT $F0
$F6F9: 29 C1        AND #C1
$F6FB: 61 D1        ADC ($D1,X)
$F6FD: 39 23 F3     AND $F323,Y
$F700: 3B          .byte $3B
$F701: F4          .byte $F4
$F702: 3D 23 D1     AND $D123,X
$F705: 41 C1        EOR ($C1,X)
$F707: C1 C1        CMP ($C1,X)
$F709: 31 C2        AND ($C2),Y
$F70B: C2          .byte $C2
$F70C: 82          .byte $82
$F70D: 80          .byte $80
$F70E: FE 43 C0     INC $C043,X
$F711: 60           RTS
$F712: FE 51 C0     INC $C051,X
$F715: C0 C0        CPY #C0
$F717: C0 C0        CPY #C0
$F719: C0 C0        CPY #C0
$F71B: C0 C0        CPY #C0
$F71D: C0 C0        CPY #C0
$F71F: C0 C0        CPY #C0
$F721: C0 C0        CPY #C0
$F723: C0 C0        CPY #C0
$F725: C0 C0        CPY #C0
$F727: C0 C0        CPY #C0
$F729: C0 C0        CPY #C0
$F72B: C0 C0        CPY #C0
$F72D: C0 C0        CPY #C0
$F72F: E6 00        INC $00
$F731: 00           BRK
$F732: 0F          .byte $0F
$F733: 20 10 22     JSR $2210
$F736: 0F          .byte $0F
$F737: 20 30 22     JSR $2230
$F73A: 0F          .byte $0F
$F73B: 1A          .byte $1A
$F73C: 2A           ROL
$F73D: 22          .byte $22
$F73E: 0F          .byte $0F
$F73F: 09 0A        ORA #0A
$F741: 0B          .byte $0B
$F742: 20 1E B4     JSR $B41E      ; -> $B41E
$F745: 04          .byte $04
$F746: 03          .byte $03
$F747: 07          .byte $07
$F748: 43          .byte $43
$F749: 07          .byte $07
$F74A: F5 07        SBC $07,X
$F74C: FF          .byte $FF
$F74D: 00           BRK
$F74E: 80          .byte $80
$F74F: C0 01        CPY #01
$F751: F0 1F        BEQ $F772
$F753: 7F          .byte $7F
$F754: 03          .byte $03
$F755: 3F          .byte $3F
$F756: 0F          .byte $0F
$F757: 07          .byte $07
$F758: E0 F8        CPX #F8
$F75A: FE 60 C1     INC $C160,X
$F75D: A1 D2        LDA ($D2,X)
$F75F: 01 07        ORA ($07,X)
$F761: 61 D2        ADC ($D2,X)
$F763: 01 03        ORA ($03,X)
$F765: 51 D1        EOR ($D1),Y
$F767: 7F          .byte $7F
$F768: 20 51 D1     JSR $D151      ; -> $D151
$F76B: 7F          .byte $7F
$F76C: 20 51 D3     JSR $D351      ; -> $D351
$F76F: 03          .byte $03
$F770: 8F          .byte $8F
$F771: DF          .byte $DF
$F772: 51 D3        EOR ($D3),Y
$F774: 03          .byte $03
$F775: 87          .byte $87
$F776: CD 41 D1     CMP $D141      ; -> $D141
$F779: 7C          .byte $7C
$F77A: 30 41        BMI $F7BD
$F77C: D1 7C        CMP ($7C),Y
$F77E: 30 61        BMI $F7E1
$F780: 22          .byte $22
$F781: 61 22        ADC ($22,X)
$F783: D2          .byte $D2
$F784: 07          .byte $07
$F785: 0F          .byte $0F
$F786: 26 29        ROL $29
$F788: 27          .byte $27
$F789: D8           CLD
$F78A: 07          .byte $07
$F78B: 0F          .byte $0F
$F78C: 19 13 33     ORA $3313,Y
$F78F: 23          .byte $23
$F790: 63          .byte $63
$F791: 47          .byte $47
$F792: 90 D4        BCC $F768
$F794: FB          .byte $FB
$F795: FF          .byte $FF
$F796: FB          .byte $FB
$F797: DB          .byte $DB
$F798: E2          .byte $E2
$F799: 99 D1 91     STA $91D1,Y
$F79C: 80          .byte $80
$F79D: D4          .byte $D4
$F79E: F1 F3        SBC ($F3),Y
$F7A0: E3          .byte $E3
$F7A1: F7          .byte $F7
$F7A2: 20 D2 FE     JSR $FED2      ; -> $FED2
$F7A5: 7E B0 DA     ROR $DAB0,X
$F7A8: A7          .byte $A7
$F7A9: AD 2D 01     LDA $012D
$F7AC: 03          .byte $03
$F7AD: 80          .byte $80
$F7AE: 81 C3        STA ($C3,X)
$F7B0: C7          .byte $C7
$F7B1: C6 E2        DEC $E2
$F7B3: CD D6 CB     CMP $CBD6      ; -> $CBD6
$F7B6: 80          .byte $80
$F7B7: 81 C3        STA ($C3,X)
$F7B9: C7          .byte $C7
$F7BA: C6 E2        DEC $E2
$F7BC: CD D2 CB     CMP $CBD2      ; -> $CBD2
$F7BF: 00           BRK
$F7C0: 22          .byte $22
$F7C1: D6 00        DEC $00,X
$F7C3: 78           SEI
$F7C4: F0 FC        BEQ $F7C2
$F7C6: 7E 00 22     ROR $2200,X
$F7C9: D5 00        CMP $00,X
$F7CB: 78           SEI
$F7CC: F0 FC        BEQ $F7CA
$F7CE: 7E 51 28     ROR $2851,X
$F7D1: D1 1E        CMP ($1E),Y
$F7D3: 51 28        EOR ($28),Y
$F7D5: D1 1E        CMP ($1E),Y
$F7D7: 31 24        AND ($24),Y
$F7D9: D3          .byte $D3
$F7DA: 81 E1        STA ($E1,X)
$F7DC: F1 31        SBC ($31),Y
$F7DE: 24 D3        BIT $D3
$F7E0: 81 E1        STA ($E1,X)
$F7E2: F1 80        SBC ($80),Y
$F7E4: E2          .byte $E2
$F7E5: C7          .byte $C7
$F7E6: D1 87        CMP ($87),Y
$F7E8: E2          .byte $E2
$F7E9: 86 E2        STX $E2
$F7EB: 84 D1        STY $D1
$F7ED: 87          .byte $87
$F7EE: 50 DB        BVC $F7CB
$F7F0: F0 E0        BEQ $F7D2
$F7F2: C0 90        CPY #90
$F7F4: 80          .byte $80
$F7F5: 00           BRK
$F7F6: 1F          .byte $1F
$F7F7: 3F          .byte $3F
$F7F8: 70 E0        BVS $F7DA
$F7FA: C0 30        CPY #30
$F7FC: DD FE FC     CMP $FCFE,X
$F7FF: 1C          .byte $1C
$F800: 07          .byte $07
$F801: 01 7C        ORA ($7C,X)
$F803: 78           SEI
$F804: 3F          .byte $3F
$F805: FE FC 1C     INC $1CFC,X
$F808: 07          .byte $07
$F809: 01 30        ORA ($30,X)
$F80B: D1 03        CMP ($03),Y
$F80D: 31 D5        AND ($D5),Y
$F80F: 80          .byte $80
$F810: 01 F0        ORA ($F0,X)
$F812: FF          .byte $FF
$F813: 03          .byte $03
$F814: 31 D1        AND ($D1),Y
$F816: 80          .byte $80
$F817: 20 D1 FE     JSR $FED1      ; -> $FED1
$F81A: 20 D6 7F     JSR $7FD6
$F81D: 1F          .byte $1F
$F81E: 0F          .byte $0F
$F81F: DF          .byte $DF
$F820: FF          .byte $FF
$F821: FE 20 D5     INC $D520,X
$F824: 7F          .byte $7F
$F825: 1F          .byte $1F
$F826: 0F          .byte $0F
$F827: F0 80        BEQ $F7A9
$F829: 21 D2        AND ($D2,X)
$F82B: 80          .byte $80
$F82C: C0 35        CPY #35
$F82E: D1 80        CMP ($80),Y
$F830: 21 D9        AND ($D9,X)
$F832: 80          .byte $80
$F833: C0 F0        CPY #F0
$F835: 70 1F        BVS $F856
$F837: 0F          .byte $0F
$F838: 00           BRK
$F839: 1F          .byte $1F
$F83A: 3F          .byte $3F
$F83B: 31 D5        AND ($D5),Y
$F83D: 1F          .byte $1F
$F83E: 0F          .byte $0F
$F83F: 00           BRK
$F840: 1F          .byte $1F
$F841: 3F          .byte $3F
$F842: 31 E2        AND ($E2),Y
$F844: F9 D4 7F     SBC $7FD4,Y
$F847: 9F          .byte $9F
$F848: FF          .byte $FF
$F849: 3F          .byte $3F
$F84A: 26 E2        ROL $E2
$F84C: F9 D4 7F     SBC $7FD4,Y
$F84F: 9F          .byte $9F
$F850: FF          .byte $FF
$F851: 3F          .byte $3F
$F852: 26 80        ROL $80
$F854: E2          .byte $E2
$F855: 87          .byte $87
$F856: D1 01        CMP ($01),Y
$F858: E2          .byte $E2
$F859: 81 E2        STA ($E2,X)
$F85B: C1 D1        CMP ($D1,X)
$F85D: E1 32        SBC ($32,X)
$F85F: 51 32        EOR ($32),Y
$F861: 51 D0        EOR ($D0),Y
$F863: C0 60        CPY #60
$F865: 30 18        BMI $F87F
$F867: 08           PHP
$F868: 0C          .byte $0C
$F869: 06 03        ASL $03
$F86B: C0 60        CPY #60
$F86D: 30 18        BMI $F887
$F86F: 08           PHP
$F870: 0C          .byte $0C
$F871: 06 03        ASL $03
$F873: D2          .byte $D2
$F874: 07          .byte $07
$F875: 03          .byte $03
$F876: 24 41        BIT $41
$F878: D2          .byte $D2
$F879: 06 03        ASL $03
$F87B: 24 41        BIT $41
$F87D: 20 D7 F0     JSR $F0D7      ; -> $F0D7
$F880: FD C0 48     SBC $48C0,X
$F883: 60           RTS
$F884: 70 7F        BVS $F905
$F886: 20 D0 FA     JSR $FAD0      ; -> $FAD0
$F889: FF          .byte $FF
$F88A: 77          .byte $77
$F88B: 7F          .byte $7F
$F88C: 6F          .byte $6F
$F88D: 80          .byte $80
$F88E: E0 F0        CPX #F0
$F890: B8           CLV
$F891: 18           CLC
$F892: 08           PHP
$F893: 3C          .byte $3C
$F894: 38           SEC
$F895: 80          .byte $80
$F896: E0 B0        CPX #B0
$F898: D1 D8        CMP ($D8),Y
$F89A: 2D D2 FC     AND $FCD2      ; -> $FCD2
$F89D: E8           INX
$F89E: 41 D2        EOR ($D2,X)
$F8A0: 01 03        ORA ($03,X)
$F8A2: 2B          .byte $2B
$F8A3: 41 D2        EOR ($D2,X)
$F8A5: 01 03        ORA ($03,X)
$F8A7: E2          .byte $E2
$F8A8: 06 41        ASL $41
$F8AA: D2          .byte $D2
$F8AB: F8           SED
$F8AC: FC          .byte $FC
$F8AD: 20 41 D4     JSR $D441      ; -> $D441
$F8B0: F8           SED
$F8B1: BC 06 03     LDY $0306,X
$F8B4: 29 37        AND #37
$F8B6: 30 29        BMI $F8E1
$F8B8: D3          .byte $D3
$F8B9: 7F          .byte $7F
$F8BA: 7D 61 E3     ADC $E361,X
$F8BD: E1 30        SBC ($30,X)
$F8BF: D2          .byte $D2
$F8C0: ED CD 22     SBC $22CD
$F8C3: D1 E0        CMP ($E0),Y
$F8C5: 30 D2        BMI $F899
$F8C7: F7          .byte $F7
$F8C8: FE 20 D1     INC $D120,X
$F8CB: BF          .byte $BF
$F8CC: 21 32        AND ($32,X)
$F8CE: 23          .byte $23
$F8CF: D1 60        CMP ($60),Y
$F8D1: 21 32        AND ($32,X)
$F8D3: 23          .byte $23
$F8D4: D1 E0        CMP ($E0),Y
$F8D6: 61 24        ADC ($24,X)
$F8D8: 61 24        ADC ($24,X)
$F8DA: D1 03        CMP ($03),Y
$F8DC: 24 31        BIT $31
$F8DE: D3          .byte $D3
$F8DF: 80          .byte $80
$F8E0: C0 03        CPY #03
$F8E2: 24 31        BIT $31
$F8E4: D3          .byte $D3
$F8E5: 80          .byte $80
$F8E6: C0 00        CPY #00
$F8E8: 32          .byte $32
$F8E9: D2          .byte $D2
$F8EA: D0 D8        BNE $F8C4
$F8EC: E2          .byte $E2
$F8ED: 58           CLI
$F8EE: D1 00        CMP ($00),Y
$F8F0: 32          .byte $32
$F8F1: D2          .byte $D2
$F8F2: D0 D8        BNE $F8CC
$F8F4: E2          .byte $E2
$F8F5: 58           CLI
$F8F6: D5 36        CMP $36,X
$F8F8: 3F          .byte $3F
$F8F9: 13          .byte $13
$F8FA: 1B          .byte $1B
$F8FB: 19 E3 18     ORA $18E3,Y
$F8FE: D3          .byte $D3
$F8FF: 3B          .byte $3B
$F900: 33          .byte $33
$F901: 1F          .byte $1F
$F902: F3          .byte $F3
$F903: 1D 26 D4     ORA $D426,X
$F906: 08           PHP
$F907: 18           CLC
$F908: 7C          .byte $7C
$F909: FC          .byte $FC
$F90A: 3E D1 7E     ROL $7ED1,X
$F90D: 2D E2 BC     AND $BCE2      ; -> $BCE2
$F910: D4          .byte $D4
$F911: FE DE 7E     INC $7EDE,X
$F914: EE 3B 28     INC $283B
$F917: 34          .byte $34
$F918: E2          .byte $E2
$F919: 04          .byte $04
$F91A: D1 06        CMP ($06),Y
$F91C: 28           PLP
$F91D: D1 00        CMP ($00),Y
$F91F: 24 80        BIT $80
$F921: D1 03        CMP ($03),Y
$F923: 34          .byte $34
$F924: D5 80        CMP $80,X
$F926: C1 C0        CMP ($C0,X)
$F928: 80          .byte $80
$F929: 00           BRK
$F92A: 22          .byte $22
$F92B: D2          .byte $D2
$F92C: 81 8F        STA ($8F,X)
$F92E: 30 D1        BMI $F901
$F930: 00           BRK
$F931: 22          .byte $22
$F932: D4          .byte $D4
$F933: 81 8F        STA ($8F,X)
$F935: FE F0 21     INC $21F0,X
$F938: D2          .byte $D2
$F939: 0F          .byte $0F
$F93A: 3F          .byte $3F
$F93B: 50 D0        BVC $F90D
$F93D: 00           BRK
$F93E: 07          .byte $07
$F93F: 3F          .byte $3F
$F940: C0 00        CPY #00
$F942: 01 07        ORA ($07,X)
$F944: 1E 00 80     ASL $8000,X
$F947: E0 F0        CPX #F0
$F949: F8           SED
$F94A: FC          .byte $FC
$F94B: FE FF 21     INC $21FF,X
$F94E: D6 E0        DEC $E0,X
$F950: 70 F8        BVS $F94A
$F952: FC          .byte $FC
$F953: 86 03        STX $03
$F955: 80          .byte $80
$F956: D3          .byte $D3
$F957: F9 FB FD     SBC $FDFB,Y
$F95A: 40           RTI
$F95B: D6 FE        DEC $FE,X
$F95D: 80          .byte $80
$F95E: 91 D1        STA ($D1),Y
$F960: E1 F6        SBC ($F6,X)
$F962: 50 D0        BVC $F934
$F964: BF          .byte $BF
$F965: DE F8 FC     DEC $FCF8,X
$F968: 98           TYA
$F969: 00           BRK
$F96A: 60           RTS
$F96B: 30 D8        BMI $F945
$F96D: DC CC C7     CPY $C7CC,X
$F970: C3          .byte $C3
$F971: C1 E0        CMP ($E0,X)
$F973: F0 D1        BEQ $F946
$F975: F8           SED
$F976: E2          .byte $E2
$F977: FC          .byte $FC
$F978: 30 D1        BMI $F94B
$F97A: 01 51        ORA ($51,X)
$F97C: D3          .byte $D3
$F97D: 80          .byte $80
$F97E: E0 01        CPX #01
$F980: 51 D2        EOR ($D2),Y
$F982: 80          .byte $80
$F983: E0 33        CPX #33
$F985: 51 33        EOR ($33),Y
$F987: 51 D1        EOR ($D1),Y
$F989: 58           CLI
$F98A: 4F          .byte $4F
$F98B: 27          .byte $27
$F98C: D2          .byte $D2
$F98D: E0 58        CPX #58
$F98F: 4F          .byte $4F
$F990: 27          .byte $27
$F991: D1 E0        CMP ($E0),Y
$F993: E3          .byte $E3
$F994: 18           CLC
$F995: D5 30        CMP $30,X
$F997: 70 E0        BVS $F979
$F999: C0 80        CPY #80
$F99B: 26 D1        ROL $D1
$F99D: 17          .byte $17
$F99E: 29 30        AND #30
$F9A0: 37          .byte $37
$F9A1: D1 3F        CMP ($3F),Y
$F9A3: E3          .byte $E3
$F9A4: 7E D5 FE     ROR $FED5,X
$F9A7: EE A6 A2     INC $A2A6      ; -> $A2A6
$F9AA: E6 E2        INC $E2
$F9AC: EE 2E 28     INC $282E
$F9AF: 3B          .byte $3B
$F9B0: D5 03        CMP $03,X
$F9B2: 07          .byte $07
$F9B3: 0F          .byte $0F
$F9B4: 03          .byte $03
$F9B5: 02          .byte $02
$F9B6: E3          .byte $E3
$F9B7: 06 D3        ASL $D3
$F9B9: 02          .byte $02
$F9BA: 06 0E        ASL $0E
$F9BC: 80          .byte $80
$F9BD: 31 D3        AND ($D3),Y
$F9BF: 07          .byte $07
$F9C0: 0F          .byte $0F
$F9C1: 18           CLC
$F9C2: 21 80        AND ($80,X)
$F9C4: D1 01        CMP ($01),Y
$F9C6: 21 D3        AND ($D3,X)
$F9C8: C0 F0        CPY #F0
$F9CA: 30 21        BMI $F9ED
$F9CC: 80          .byte $80
$F9CD: D8           CLD
$F9CE: F8           SED
$F9CF: E0 C0        CPX #C0
$F9D1: 41 67        EOR ($67,X)
$F9D3: 7E 38 20     ROR $2038,X
$F9D6: 80          .byte $80
$F9D7: D3          .byte $D3
$F9D8: 03          .byte $03
$F9D9: 01 03        ORA ($03,X)
$F9DB: 20 D3 07     JSR $07D3
$F9DE: 03          .byte $03
$F9DF: 01 30        ORA ($30,X)
$F9E1: 27          .byte $27
$F9E2: 29 D1        AND #D1
$F9E4: 1F          .byte $1F
$F9E5: 2C D6 60     BIT $60D6
$F9E8: 70 7A        BVS $FA64
$F9EA: 3E 3F 1F     ROL $1F3F,X
$F9ED: 80          .byte $80
$F9EE: 41 D4        EOR ($D4,X)
$F9F0: C0 F4        CPY #F4
$F9F2: 7E F8 23     ROR $23F8,X
$F9F5: D3          .byte $D3
$F9F6: E0 E8        CPX #E8
$F9F8: F0 2D        BEQ $FA27
$F9FA: DC FC FF     CPY $FFFC,X
$F9FD: 7F          .byte $7F
$F9FE: 5F          .byte $5F
$F9FF: 77          .byte $77
$FA00: 2F          .byte $2F
$FA01: 37          .byte $37
$FA02: 1F          .byte $1F
$FA03: 0F          .byte $0F
$FA04: F8           SED
$FA05: 3E 07 51     ROL $5107,X
$FA08: D2          .byte $D2
$FA09: 78           SEI
$FA0A: DE 60 24     DEC $2460,X
$FA0D: D2          .byte $D2
$FA0E: FF          .byte $FF
$FA0F: FC          .byte $FC
$FA10: 41 24        EOR ($24,X)
$FA12: 60           RTS
$FA13: DA          .byte $DA
$FA14: C1 83        CMP ($83,X)
$FA16: FE FF 0F     INC $0FFF,X
$FA19: 1F          .byte $1F
$FA1A: 3F          .byte $3F
$FA1B: 7F          .byte $7F
$FA1C: C1 83        CMP ($83,X)
$FA1E: 20 D8 F9     JSR $F9D8      ; -> $F9D8
$FA21: F8           SED
$FA22: F0 E0        BEQ $FA04
$FA24: 81 09        STA ($09,X)
$FA26: 17          .byte $17
$FA27: 8F          .byte $8F
$FA28: 50 D5        BVC $F9FF
$FA2A: F7          .byte $F7
$FA2B: E3          .byte $E3
$FA2C: 76 DC        ROR $DC,X
$FA2E: 70 21        BVS $FA51
$FA30: E2          .byte $E2
$FA31: FC          .byte $FC
$FA32: D2          .byte $D2
$FA33: F8           SED
$FA34: F9 40 DA     SBC $DA40,Y
$FA37: FC          .byte $FC
$FA38: 9C          .byte $9C
$FA39: 18           CLC
$FA3A: 19 17 3C     ORA $3C17,Y
$FA3D: 78           SEI
$FA3E: F0 1F        BEQ $FA5F
$FA40: 3F          .byte $3F
$FA41: 60           RTS
$FA42: D4          .byte $D4
$FA43: 1C          .byte $1C
$FA44: 38           SEC
$FA45: E0 C0        CPX #C0
$FA47: 41 80        EOR ($80,X)
$FA49: 71 D1        ADC ($D1),Y
$FA4B: 0E 80 81     ASL $8180      ; -> $8180
$FA4E: 80          .byte $80
$FA4F: 61 D2        ADC ($D2,X)
$FA51: 01 07        ORA ($07,X)
$FA53: 20 2E D4     JSR $D42E      ; -> $D42E
$FA56: FC          .byte $FC
$FA57: F8           SED
$FA58: F0 E0        BEQ $FA3A
$FA5A: 28           PLP
$FA5B: E2          .byte $E2
$FA5C: 06 D4        ASL $D4
$FA5E: 1C          .byte $1C
$FA5F: 38           SEC
$FA60: F0 C0        BEQ $FA22
$FA62: 71 D1        ADC ($D1),Y
$FA64: 1E 71 D3     ASL $D371,X
$FA67: 1E 1F 0F     ASL $0F1F,X
$FA6A: 2B          .byte $2B
$FA6B: D2          .byte $D2
$FA6C: 03          .byte $03
$FA6D: 01 21        ORA ($21,X)
$FA6F: D2          .byte $D2
$FA70: 1F          .byte $1F
$FA71: 0F          .byte $0F
$FA72: 2B          .byte $2B
$FA73: D2          .byte $D2
$FA74: 03          .byte $03
$FA75: 01 21        ORA ($21,X)
$FA77: 60           RTS
$FA78: DB          .byte $DB
$FA79: 7F          .byte $7F
$FA7A: 3F          .byte $3F
$FA7B: F0 D0        BEQ $FA4D
$FA7D: C0 80        CPY #80
$FA7F: 90 DB        BCC $FA5C
$FA81: 7F          .byte $7F
$FA82: 3F          .byte $3F
$FA83: FE 70 D3     INC $D370,X
$FA86: 07          .byte $07
$FA87: 03          .byte $03
$FA88: 01 21        ORA ($21,X)
$FA8A: D6 24        DEC $24,X
$FA8C: F8           SED
$FA8D: E8           INX
$FA8E: 00           BRK
$FA8F: C0 F8        CPY #F8
$FA91: 60           RTS
$FA92: D3          .byte $D3
$FA93: BF          .byte $BF
$FA94: FF          .byte $FF
$FA95: 7F          .byte $7F
$FA96: 41 D3        EOR ($D3,X)
$FA98: 01 07        ORA ($07,X)
$FA9A: 7F          .byte $7F
$FA9B: 70 D2        BVS $FA6F
$FA9D: BE F0 41     LDX $41F0,Y
$FAA0: 80          .byte $80
$FAA1: D3          .byte $D3
$FAA2: C0 80        CPY #80
$FAA4: 01 28        ORA ($28,X)
$FAA6: D3          .byte $D3
$FAA7: 07          .byte $07
$FAA8: 0D 1A 80     ORA $801A      ; -> $801A
$FAAB: D6 81        DEC $81,X
$FAAD: 87          .byte $87
$FAAE: 9F          .byte $9F
$FAAF: FF          .byte $FF
$FAB0: E0 80        CPX #80
$FAB2: 21 80        AND ($80,X)
$FAB4: D2          .byte $D2
$FAB5: C0 00        CPY #00
$FAB7: 22          .byte $22
$FAB8: D4          .byte $D4
$FAB9: C0 60        CPY #60
$FABB: 33          .byte $33
$FABC: 1F          .byte $1F
$FABD: 40           RTI
$FABE: D4          .byte $D4
$FABF: FE F8 E0     INC $E0F8,X
$FAC2: 80          .byte $80
$FAC3: 21 DA        AND ($DA,X)
$FAC5: 03          .byte $03
$FAC6: 0F          .byte $0F
$FAC7: 1E 78 E0     ASL $E078,X
$FACA: 80          .byte $80
$FACB: FF          .byte $FF
$FACC: F0 E0        BEQ $FAAE
$FACE: 80          .byte $80
$FACF: 41 D4        EOR ($D4,X)
$FAD1: 3F          .byte $3F
$FAD2: F0 E0        BEQ $FAB4
$FAD4: 80          .byte $80
$FAD5: 41 D2        EOR ($D2,X)
$FAD7: FF          .byte $FF
$FAD8: 3F          .byte $3F
$FAD9: 61 D2        ADC ($D2,X)
$FADB: FF          .byte $FF
$FADC: 3F          .byte $3F
$FADD: 61 D2        ADC ($D2,X)
$FADF: FF          .byte $FF
$FAE0: F8           SED
$FAE1: 61 D2        ADC ($D2,X)
$FAE3: FF          .byte $FF
$FAE4: F8           SED
$FAE5: 61 D1        ADC ($D1,X)
$FAE7: 3F          .byte $3F
$FAE8: 77          .byte $77
$FAE9: D2          .byte $D2
$FAEA: 33          .byte $33
$FAEB: 61 2F        ADC ($2F,X)
$FAED: E3          .byte $E3
$FAEE: 40           RTI
$FAEF: D4          .byte $D4
$FAF0: 60           RTS
$FAF1: 80          .byte $80
$FAF2: C0 DF        CPY #DF
$FAF4: 50 D5        BVC $FACB
$FAF6: 80          .byte $80
$FAF7: C0 DF        CPY #DF
$FAF9: 7B          .byte $7B
$FAFA: 20 51 D2     JSR $D251      ; -> $D251
$FAFD: E0 F0        CPX #F0
$FAFF: 40           RTI
$FB00: 21 DA        AND ($DA,X)
$FB02: E0 F0        CPX #F0
$FB04: 1F          .byte $1F
$FB05: 07          .byte $07
$FB06: 00           BRK
$FB07: 70 1F        BVS $FB28
$FB09: 07          .byte $07
$FB0A: 01 3F        ORA ($3F,X)
$FB0C: 40           RTI
$FB0D: D6 1F        DEC $1F,X
$FB0F: 07          .byte $07
$FB10: 01 3F        ORA ($3F,X)
$FB12: FE E0 21     INC $21E0,X
$FB15: 80          .byte $80
$FB16: D2          .byte $D2
$FB17: 80          .byte $80
$FB18: C0 20        CPY #20
$FB1A: 41 80        EOR ($80,X)
$FB1C: D4          .byte $D4
$FB1D: 02          .byte $02
$FB1E: 0F          .byte $0F
$FB1F: FF          .byte $FF
$FB20: F2          .byte $F2
$FB21: 41 80        EOR ($80,X)
$FB23: D1 24        CMP ($24),Y
$FB25: 71 D2        ADC ($D2),Y
$FB27: FC          .byte $FC
$FB28: FE 60 D4     INC $D460,X
$FB2B: 0C          .byte $0C
$FB2C: 0E 07 03     ASL $0307
$FB2F: 24 61        BIT $61
$FB31: 22          .byte $22
$FB32: 23          .byte $23
$FB33: 41 22        EOR ($22,X)
$FB35: 23          .byte $23
$FB36: D5 7F        CMP $7F,X
$FB38: 3F          .byte $3F
$FB39: 1F          .byte $1F
$FB3A: 0F          .byte $0F
$FB3B: 01 28        ORA ($28,X)
$FB3D: D6 07        DEC $07,X
$FB3F: 60           RTS
$FB40: 30 1F        BMI $FB61
$FB42: 07          .byte $07
$FB43: 01 28        ORA ($28,X)
$FB45: D1 06        CMP ($06),Y
$FB47: 80          .byte $80
$FB48: D3          .byte $D3
$FB49: 00           BRK
$FB4A: 01 83        ORA ($83,X)
$FB4C: E2          .byte $E2
$FB4D: 82          .byte $82
$FB4E: D1 02        CMP ($02),Y
$FB50: 21 80        AND ($80,X)
$FB52: D2          .byte $D2
$FB53: E0 80        CPX #80
$FB55: 51 D1        EOR ($D1),Y
$FB57: 01 60        ORA ($60,X)
$FB59: D2          .byte $D2
$FB5A: FE F0 41     INC $41F0,X
$FB5D: D4          .byte $D4
$FB5E: 03          .byte $03
$FB5F: 1F          .byte $1F
$FB60: FE F0 50     INC $50F0,X
$FB63: D1 9F        CMP ($9F),Y
$FB65: 29 21        AND #21
$FB67: D6 07        DEC $07,X
$FB69: 3F          .byte $3F
$FB6A: FC          .byte $FC
$FB6B: 9C          .byte $9C
$FB6C: 3C          .byte $3C
$FB6D: 30 80        BMI $FAEF
$FB6F: D4          .byte $D4
$FB70: 00           BRK
$FB71: E0 F8        CPX #F8
$FB73: F0 41        BEQ $FBB6
$FB75: 2C 35 3D     BIT $3D35
$FB78: E2          .byte $E2
$FB79: 20 E3 30     JSR $30E3
$FB7C: E3          .byte $E3
$FB7D: 18           CLC
$FB7E: D1 0F        CMP ($0F),Y
$FB80: 26 29        ROL $29
$FB82: 27          .byte $27
$FB83: D9 FF 0C     CMP $0CFF,Y
$FB86: 1C          .byte $1C
$FB87: 18           CLC
$FB88: 38           SEC
$FB89: 30 63        BMI $FBEE
$FB8B: 67          .byte $67
$FB8C: CC 80 21     CPY $2180
$FB8F: D6 40        DEC $40,X
$FB91: E0 F0        CPX #F0
$FB93: BE FE E0     LDX $E0FE,Y
$FB96: 70 D2        BVS $FB6A
$FB98: FE 00 44     INC $4400,X
$FB9B: 28           PLP
$FB9C: D1 06        CMP ($06),Y
$FB9E: 52          .byte $52
$FB9F: 31 52        AND ($52),Y
$FBA1: 31 37        AND ($37),Y
$FBA3: 50 D8        BVC $FB7D
$FBA5: 78           SEI
$FBA6: 70 76        BVS $FC1E
$FBA8: FD FF FD     SBC $FDFF,X
$FBAB: FF          .byte $FF
$FBAC: FB          .byte $FB
$FBAD: 80          .byte $80
$FBAE: 51 D3        EOR ($D3),Y
$FBB0: C0 40        CPY #40
$FBB2: 00           BRK
$FBB3: 8D E2 18     STA $18E2
$FBB6: E2          .byte $E2
$FBB7: 08           PHP
$FBB8: E4 18        CPX $18
$FBBA: 30 57        BMI $FC13
$FBBC: D4          .byte $D4
$FBBD: F9 FB F7     SBC $F7FB,Y
$FBC0: 62          .byte $62
$FBC1: E2          .byte $E2
$FBC2: 43          .byte $43
$FBC3: E2          .byte $E2
$FBC4: 41 80        EOR ($80,X)
$FBC6: D1 80        CMP ($80),Y
$FBC8: 51 D3        EOR ($D3),Y
$FBCA: 81 C7        STA ($C7,X)
$FBCC: FE E2 FC     INC $FCE2,X
$FBCF: D6 F8        DEC $F8,X
$FBD1: F0 E0        BEQ $FBB3
$FBD3: C0 80        CPY #80
$FBD5: 06 E2        ASL $E2
$FBD7: 0C          .byte $0C
$FBD8: D5 18        CMP $18,X
$FBDA: 30 60        BMI $FC3C
$FBDC: C0 80        CPY #80
$FBDE: 40           RTI
$FBDF: 27          .byte $27
$FBE0: 29 E2        AND #E2
$FBE2: E8           INX
$FBE3: D4          .byte $D4
$FBE4: E0 F0        CPX #F0
$FBE6: 72          .byte $72
$FBE7: 7F          .byte $7F
$FBE8: 29 80        AND #80
$FBEA: 41 D2        EOR ($D2,X)
$FBEC: 80          .byte $80
$FBED: F0 23        BEQ $FC12
$FBEF: 80          .byte $80
$FBF0: 51 D3        EOR ($D3),Y
$FBF2: 01 03        ORA ($03,X)
$FBF4: 07          .byte $07
$FBF5: 35 D1        AND $D1,X
$FBF7: E0 23        CPX #23
$FBF9: D2          .byte $D2
$FBFA: 80          .byte $80
$FBFB: 00           BRK
$FBFC: E2          .byte $E2
$FBFD: 30 D2        BMI $FBD1
$FBFF: 20 60 23     JSR $2360
$FC02: D2          .byte $D2
$FC03: 80          .byte $80
$FC04: 00           BRK
$FC05: 27          .byte $27
$FC06: D1 1F        CMP ($1F),Y
$FC08: 51 D3        EOR ($D3),Y
$FC0A: 61 7F        ADC ($7F,X)
$FC0C: 1F          .byte $1F
$FC0D: 51 D3        EOR ($D3),Y
$FC0F: FE C0 80     INC $80C0,X
$FC12: 51 D2        EOR ($D2),Y
$FC14: FE C0 61     INC $61C0,X
$FC17: 26 D1        ROL $D1
$FC19: 0F          .byte $0F
$FC1A: 3B          .byte $3B
$FC1B: 2A           ROL
$FC1C: 26 D1        ROL $D1
$FC1E: 0F          .byte $0F
$FC1F: 3B          .byte $3B
$FC20: 2A           ROL
$FC21: 80          .byte $80
$FC22: 22          .byte $22
$FC23: D2          .byte $D2
$FC24: A0 E0        LDY #E0
$FC26: 2D 25 80     AND $8025      ; -> $8025
$FC29: 31 D1        AND ($D1),Y
$FC2B: 18           CLC
$FC2C: E2          .byte $E2
$FC2D: 1C          .byte $1C
$FC2E: 26 80        ROL $80
$FC30: 51 D1        EOR ($D1),Y
$FC32: 01 A0        ORA ($A0,X)
$FC34: 31 D2        AND ($D2),Y
$FC36: 07          .byte $07
$FC37: 0F          .byte $0F
$FC38: 30 D3        BMI $FC0D
$FC3A: FE F8 F0     INC $F0F8,X
$FC3D: 33          .byte $33
$FC3E: 22          .byte $22
$FC3F: D3          .byte $D3
$FC40: 0C          .byte $0C
$FC41: 38           SEC
$FC42: F0 33        BEQ $FC77
$FC44: 22          .byte $22
$FC45: 2A           ROL
$FC46: 46 29        LSR $29
$FC48: 2A           ROL
$FC49: 46 D2        LSR $D2
$FC4B: 38           SEC
$FC4C: 30 80        BMI $FBCE
$FC4E: 55 3F        EOR $3F,X
$FC50: 85 D1        STA $D1
$FC52: 10 E6        BPL $FC3A
$FC54: 30 D1        BMI $FC27
$FC56: 70 2B        BVS $FC83
$FC58: 2A           ROL
$FC59: 36 D1        ROL $D1,X
$FC5B: 3F          .byte $3F
$FC5C: 2B          .byte $2B
$FC5D: D2          .byte $D2
$FC5E: 0E 0C E3     ASL $E30C      ; -> $E30C
$FC61: 18           CLC
$FC62: D1 30        CMP ($30),Y
$FC64: 40           RTI
$FC65: 3E D2 FC     ROL $FCD2,X
$FC68: C3          .byte $C3
$FC69: 38           SEC
$FC6A: E3          .byte $E3
$FC6B: 06 D2        ASL $D2
$FC6D: 0C          .byte $0C
$FC6E: 80          .byte $80
$FC6F: 71 D1        ADC ($D1),Y
$FC71: 80          .byte $80
$FC72: 71 29        ADC ($29),Y
$FC74: 47          .byte $47
$FC75: 20 D8 30     JSR $30D8
$FC78: 38           SEC
$FC79: 78           SEI
$FC7A: 7C          .byte $7C
$FC7B: 7E 7F EC     ROR $EC7F,X
$FC7E: E8           INX
$FC7F: 80          .byte $80
$FC80: 4F          .byte $4F
$FC81: 43          .byte $43
$FC82: 25 5C        AND $5C
$FC84: D1 E1        CMP ($E1),Y
$FC86: E2          .byte $E2
$FC87: 30 5F        BMI $FCE8
$FC89: D1 61        CMP ($61),Y
$FC8B: 29 27        AND #27
$FC8D: 40           RTI
$FC8E: D2          .byte $D2
$FC8F: 30 20        BMI $FCB1
$FC91: 2F          .byte $2F
$FC92: 23          .byte $23
$FC93: 22          .byte $22
$FC94: E2          .byte $E2
$FC95: FC          .byte $FC
$FC96: 3D 35 D2     AND $D235,X
$FC99: 0C          .byte $0C
$FC9A: 1C          .byte $1C
$FC9B: E3          .byte $E3
$FC9C: 18           CLC
$FC9D: E3          .byte $E3
$FC9E: 30 71        BMI $FD11
$FCA0: D1 01        CMP ($01),Y
$FCA2: 71 D1        ADC ($D1),Y
$FCA4: 01 41        ORA ($41,X)
$FCA6: D2          .byte $D2
$FCA7: 0F          .byte $0F
$FCA8: 3F          .byte $3F
$FCA9: 20 41 D4     JSR $D441      ; -> $D441
$FCAC: 0F          .byte $0F
$FCAD: 3E FE F8     ROL $F8FE,X
$FCB0: 31 D1        AND ($D1),Y
$FCB2: FE 40 31     INC $3140,X
$FCB5: D6 FE        DEC $FE,X
$FCB7: FF          .byte $FF
$FCB8: 3F          .byte $3F
$FCB9: 0F          .byte $0F
$FCBA: 1F          .byte $1F
$FCBB: 00           BRK
$FCBC: 34          .byte $34
$FCBD: D1 E3        CMP ($E3),Y
$FCBF: 30 D1        BMI $FC92
$FCC1: 00           BRK
$FCC2: 34          .byte $34
$FCC3: D1 E3        CMP ($E3),Y
$FCC5: 20 D1 9F     JSR $9FD1      ; -> $9FD1
$FCC8: 80          .byte $80
$FCC9: 23          .byte $23
$FCCA: D2          .byte $D2
$FCCB: C1 F1        CMP ($F1,X)
$FCCD: E3          .byte $E3
$FCCE: F9 D1 11     SBC $11D1,Y
$FCD1: 80          .byte $80
$FCD2: 82          .byte $82
$FCD3: D1 E1        CMP ($E1),Y
$FCD5: E2          .byte $E2
$FCD6: E3          .byte $E3
$FCD7: E2          .byte $E2
$FCD8: E7          .byte $E7
$FCD9: E2          .byte $E2
$FCDA: CF          .byte $CF
$FCDB: D2          .byte $D2
$FCDC: DF          .byte $DF
$FCDD: 61 E2        ADC ($E2,X)
$FCDF: 63          .byte $63
$FCE0: E2          .byte $E2
$FCE1: 66 E2        ROR $E2
$FCE3: 4E D1 5C     LSR $5CD1
$FCE6: 80          .byte $80
$FCE7: D2          .byte $D2
$FCE8: 00           BRK
$FCE9: 80          .byte $80
$FCEA: 21 34        AND ($34,X)
$FCEC: D1 07        CMP ($07),Y
$FCEE: 2C 33 D3     BIT $D333      ; -> $D333
$FCF1: 80          .byte $80
$FCF2: 87          .byte $87
$FCF3: FF          .byte $FF
$FCF4: 2F          .byte $2F
$FCF5: 33          .byte $33
$FCF6: D3          .byte $D3
$FCF7: 80          .byte $80
$FCF8: 87          .byte $87
$FCF9: FE 51 D1     INC $D151,X
$FCFC: 3F          .byte $3F
$FCFD: 20 51 D2     JSR $D251      ; -> $D251
$FD00: 3F          .byte $3F
$FD01: FC          .byte $FC
$FD02: 61 30        ADC ($30,X)
$FD04: 51 D2        EOR ($D2),Y
$FD06: FF          .byte $FF
$FD07: 0F          .byte $0F
$FD08: 61 D3        ADC ($D3,X)
$FD0A: 80          .byte $80
$FD0B: F0 F8        BEQ $FD05
$FD0D: 51 D5        EOR ($D5),Y
$FD0F: 80          .byte $80
$FD10: F0 F8        BEQ $FD0A
$FD12: 03          .byte $03
$FD13: 07          .byte $07
$FD14: 4A           LSR
$FD15: 26 D2        ROL $D2
$FD17: 03          .byte $03
$FD18: 07          .byte $07
$FD19: 4A           LSR
$FD1A: 26 80        ROL $80
$FD1C: E2          .byte $E2
$FD1D: FC          .byte $FC
$FD1E: D6 C0        DEC $C0,X
$FD20: F8           SED
$FD21: F0 C1        BEQ $FCE4
$FD23: FF          .byte $FF
$FD24: FE 80 D8     INC $D880,X
$FD27: 01 0E        ORA ($0E,X)
$FD29: 07          .byte $07
$FD2A: 02          .byte $02
$FD2B: 0F          .byte $0F
$FD2C: FF          .byte $FF
$FD2D: C0 00        CPY #00
$FD2F: 80          .byte $80
$FD30: D2          .byte $D2
$FD31: 92          .byte $92
$FD32: 10 21        BPL $FD55
$FD34: D4          .byte $D4
$FD35: E0 FF        CPX #FF
$FD37: 0F          .byte $0F
$FD38: 00           BRK
$FD39: 80          .byte $80
$FD3A: 48           PHA
$FD3B: D4          .byte $D4
$FD3C: 07          .byte $07
$FD3D: 1E FF 7D     ASL $7DFF,X
$FD40: 80          .byte $80
$FD41: D3          .byte $D3
$FD42: 78           SEI
$FD43: F0 E0        BEQ $FD25
$FD45: 33          .byte $33
$FD46: D2          .byte $D2
$FD47: 60           RTS
$FD48: 70 80        BVS $FCCA
$FD4A: D3          .byte $D3
$FD4B: 01 07        ORA ($07,X)
$FD4D: 0E 51 80     ASL $8051      ; -> $8051
$FD50: D2          .byte $D2
$FD51: F0 80        BEQ $FCD3
$FD53: 61 80        ADC ($80,X)
$FD55: 71 D3        ADC ($D3),Y
$FD57: 01 FC        ORA ($FC,X)
$FD59: FE 60 D8     INC $D860,X
$FD5C: 1C          .byte $1C
$FD5D: 06 07        ASL $07
$FD5F: 03          .byte $03
$FD60: 09 0D        ORA #0D
$FD62: 04          .byte $04
$FD63: 86 31        STX $31
$FD65: 22          .byte $22
$FD66: 33          .byte $33
$FD67: 31 22        AND ($22),Y
$FD69: 33          .byte $33
$FD6A: 5A          .byte $5A
$FD6B: 26 D1        ROL $D1
$FD6D: 3F          .byte $3F
$FD6E: 4A           LSR
$FD6F: D4          .byte $D4
$FD70: 0E 1C 18     ASL $181C
$FD73: 30 80        BMI $FCF5
$FD75: D3          .byte $D3
$FD76: F0 C0        BEQ $FD38
$FD78: 80          .byte $80
$FD79: 41 D1        EOR ($D1,X)
$FD7B: C0 80        CPY #80
$FD7D: D2          .byte $D2
$FD7E: 1E 02 61     ASL $6102,X
$FD81: 80          .byte $80
$FD82: D3          .byte $D3
$FD83: 3C          .byte $3C
$FD84: 0E 07 24     ASL $2407
$FD87: 31 80        AND ($80),Y
$FD89: 31 D3        AND ($D3),Y
$FD8B: C0 FF        CPY #FF
$FD8D: 7F          .byte $7F
$FD8E: 29 80        AND #80
$FD90: 41 D4        EOR ($D4,X)
$FD92: C0 E0        CPY #E0
$FD94: F0 FC        BEQ $FD92
$FD96: 80          .byte $80
$FD97: 41 E2        EOR ($E2,X)
$FD99: 06 D2        ASL $D2
$FD9B: 1F          .byte $1F
$FD9C: 3F          .byte $3F
$FD9D: 80          .byte $80
$FD9E: D2          .byte $D2
$FD9F: C2          .byte $C2
$FDA0: E3          .byte $E3
$FDA1: E2          .byte $E2
$FDA2: 63          .byte $63
$FDA3: D4          .byte $D4
$FDA4: 23          .byte $23
$FDA5: 63          .byte $63
$FDA6: 67          .byte $67
$FDA7: 6F          .byte $6F
$FDA8: 53          .byte $53
$FDA9: 22          .byte $22
$FDAA: D2          .byte $D2
$FDAB: F8           SED
$FDAC: 40           RTI
$FDAD: 43          .byte $43
$FDAE: 22          .byte $22
$FDAF: D1 F8        CMP ($F8),Y
$FDB1: 59 26 D1     EOR $D126,Y
$FDB4: 0F          .byte $0F
$FDB5: E2          .byte $E2
$FDB6: 31 E2        AND ($E2),Y
$FDB8: 33          .byte $33
$FDB9: D4          .byte $D4
$FDBA: 3E 1E 1F     ROL $1F1E,X
$FDBD: 0F          .byte $0F
$FDBE: 80          .byte $80
$FDBF: D2          .byte $D2
$FDC0: 80          .byte $80
$FDC1: 00           BRK
$FDC2: 24 48        BIT $48
$FDC4: 80          .byte $80
$FDC5: D1 40        CMP ($40),Y
$FDC7: 22          .byte $22
$FDC8: 51 80        EOR ($80),Y
$FDCA: 41 E2        EOR ($E2,X)
$FDCC: 10 D2        BPL $FDA0
$FDCE: 38           SEC
$FDCF: 3C          .byte $3C
$FDD0: 60           RTS
$FDD1: 2E 31 D5     ROL $D531      ; -> $D531
$FDD4: 01 03        ORA ($03,X)
$FDD6: 07          .byte $07
$FDD7: 0E 1E 50     ASL $501E
$FDDA: 71 D1        ADC ($D1),Y
$FDDC: FF          .byte $FF
$FDDD: 31 50        AND ($50),Y
$FDDF: 61 D2        ADC ($D2,X)
$FDE1: 7F          .byte $7F
$FDE2: FF          .byte $FF
$FDE3: 31 D5        AND ($D5),Y
$FDE5: F0 FE        BEQ $FDE5
$FDE7: FF          .byte $FF
$FDE8: FE 80 31     INC $3180,X
$FDEB: D5 30        CMP $30,X
$FDED: 3E 7F FE     ROL $FE7F,X
$FDF0: 80          .byte $80
$FDF1: 31 D2        AND ($D2),Y
$FDF3: 0F          .byte $0F
$FDF4: 01 61        ORA ($61,X)
$FDF6: D2          .byte $D2
$FDF7: 0F          .byte $0F
$FDF8: 01 61        ORA ($61,X)
$FDFA: D2          .byte $D2
$FDFB: FF          .byte $FF
$FDFC: C0 61        CPY #61
$FDFE: D2          .byte $D2
$FDFF: FF          .byte $FF
$FE00: C0 61        CPY #61
$FE02: 20 D1 7F     JSR $7FD1
$FE05: 51 D3        EOR ($D3),Y
$FE07: C0 FD        CPY #FD
$FE09: 7F          .byte $7F
$FE0A: 51 20        EOR ($20),Y
$FE0C: D1 FE        CMP ($FE),Y
$FE0E: 51 20        EOR ($20),Y
$FE10: D1 FE        CMP ($FE),Y
$FE12: 51 D2        EOR ($D2),Y
$FE14: F8           SED
$FE15: E0 61        CPX #61
$FE17: D2          .byte $D2
$FE18: F8           SED
$FE19: E0 61        CPX #61
$FE1B: D2          .byte $D2
$FE1C: 1F          .byte $1F
$FE1D: 7F          .byte $7F
$FE1E: 20 41 D2     JSR $D241      ; -> $D241
$FE21: 1F          .byte $1F
$FE22: 7F          .byte $7F
$FE23: 20 41 40     JSR $4041
$FE26: 41 D4        EOR ($D4,X)
$FE28: 01 81        ORA ($81,X)
$FE2A: C1 FB        CMP ($FB,X)
$FE2C: 41 40        EOR ($40,X)
$FE2E: 41 22        EOR ($22,X)
$FE30: D2          .byte $D2
$FE31: C0 FD        CPY #FD
$FE33: 41 20        EOR ($20,X)
$FE35: 2C 41 29     BIT $2941
$FE38: D2          .byte $D2
$FE39: 60           RTS
$FE3A: E0 41        CPX #41
$FE3C: D2          .byte $D2
$FE3D: FC          .byte $FC
$FE3E: F0 61        BEQ $FEA1
$FE40: D2          .byte $D2
$FE41: FC          .byte $FC
$FE42: F0 61        BEQ $FEA5
$FE44: 00           BRK
$FE45: 00           BRK
$FE46: 00           BRK
$FE47: 00           BRK
$FE48: 00           BRK
$FE49: 00           BRK
$FE4A: 00           BRK
$FE4B: 00           BRK
$FE4C: 00           BRK
$FE4D: 00           BRK
$FE4E: 00           BRK
$FE4F: 00           BRK
$FE50: 00           BRK
$FE51: 00           BRK
$FE52: 00           BRK
$FE53: 00           BRK
$FE54: 00           BRK
$FE55: 00           BRK
$FE56: 00           BRK
$FE57: 00           BRK
$FE58: 00           BRK
$FE59: 00           BRK
$FE5A: 00           BRK
$FE5B: 00           BRK
$FE5C: 00           BRK
$FE5D: 00           BRK
$FE5E: 00           BRK
$FE5F: 00           BRK
$FE60: 00           BRK
$FE61: 00           BRK
$FE62: 00           BRK
$FE63: 00           BRK
$FE64: 00           BRK
$FE65: 00           BRK
$FE66: 00           BRK
$FE67: 00           BRK
$FE68: 00           BRK
$FE69: 00           BRK
$FE6A: 00           BRK
$FE6B: 00           BRK
$FE6C: 00           BRK
$FE6D: 00           BRK
$FE6E: 00           BRK
$FE6F: 00           BRK
$FE70: 00           BRK
$FE71: 00           BRK
$FE72: 00           BRK
$FE73: 00           BRK
$FE74: 00           BRK
$FE75: 00           BRK
$FE76: 00           BRK
$FE77: 00           BRK
$FE78: 00           BRK
$FE79: 00           BRK
$FE7A: 00           BRK
$FE7B: 00           BRK
$FE7C: 00           BRK
$FE7D: 80          .byte $80
$FE7E: E0 10        CPX #10
$FE80: 00           BRK
$FE81: F0 C0        BEQ $FE43
$FE83: 60           RTS
$FE84: 40           RTI
$FE85: 00           BRK
$FE86: 42          .byte $42
$FE87: 01 02        ORA ($02,X)
$FE89: 03          .byte $03
$FE8A: 04          .byte $04
$FE8B: 05 06        ORA $06
$FE8D: 07          .byte $07
$FE8E: 08           PHP
$FE8F: 09 0A        ORA #0A
$FE91: 0B          .byte $0B
$FE92: 0C          .byte $0C
$FE93: 0D 0E C0     ORA $C00E      ; -> $C00E
$FE96: C0 C0        CPY #C0
$FE98: C0 C0        CPY #C0
$FE9A: C0 C0        CPY #C0
$FE9C: C0 C0        CPY #C0
$FE9E: C0 C0        CPY #C0
$FEA0: C0 C0        CPY #C0
$FEA2: C0 30        CPY #30
$FEA4: F5 01        SBC $01,X
$FEA6: C0 C0        CPY #C0
$FEA8: 30 F6        BMI $FEA0
$FEAA: 06 C0        ASL $C0
$FEAC: C0 F8        CPY #F8
$FEAE: 0C          .byte $0C
$FEAF: C0 C0        CPY #C0
$FEB1: F4          .byte $F4
$FEB2: 14          .byte $14
$FEB3: D1 00        CMP ($00),Y
$FEB5: F6 18        INC $18,X
$FEB7: C0 A0        CPY #A0
$FEB9: FD 1E C0     SBC $C01E,X
$FEBC: 70 FD        BVS $FEBB
$FEBE: 2B          .byte $2B
$FEBF: C0 70        CPY #70
$FEC1: FD 38 C0     SBC $C038,X
$FEC4: 50 D2        BVC $FE98
$FEC6: 45 00        EOR $00
$FEC8: FC          .byte $FC
$FEC9: 46 C0        LSR $C0
$FECB: 60           RTS
$FECC: F6 52        INC $52,X
$FECE: D5 42        CMP $42,X
$FED0: 58           CLI
$FED1: 42          .byte $42
$FED2: 59 5A C0     EOR $C05A,Y
$FED5: 90 F6        BCC $FECD
$FED7: 5B          .byte $5B
$FED8: 41 D1        EOR ($D1,X)
$FEDA: 61 C0        ADC ($C0,X)
$FEDC: 90 F6        BCC $FED4
$FEDE: 62          .byte $62
$FEDF: 41 D1        EOR ($D1,X)
$FEE1: 68           PLA
$FEE2: C0 90        CPY #90
$FEE4: F3          .byte $F3
$FEE5: 69 D3        ADC #D3
$FEE7: 00           BRK
$FEE8: 6C 6D 31     JMP $316D
$FEEB: D2          .byte $D2
$FEEC: 6E 6F C0     ROR $C06F      ; -> $C06F
$FEEF: 90 D2        BCC $FEC3
$FEF1: 70 71        BVS $FF64
$FEF3: 20 F6 72     JSR $72F6
$FEF6: C0 C0        CPY #C0
$FEF8: 20 F6 78     JSR $78F6
$FEFB: C0 C0        CPY #C0
$FEFD: 20 F5 7E     JSR $7EF5
$FF00: C0 B0        CPY #B0
$FF02: FC          .byte $FC
$FF03: 83          .byte $83
$FF04: C0 80        CPY #80
$FF06: F5 8F        SBC $8F,X
$FF08: D1 42        CMP ($42),Y
$FF0A: F3          .byte $F3
$FF0B: 94 D1        STY $D1,X
$FF0D: 42          .byte $42
$FF0E: F3          .byte $F3
$FF0F: 97          .byte $97
$FF10: C0 70        CPY #70
$FF12: D2          .byte $D2
$FF13: 9A           TXS
$FF14: 9B          .byte $9B
$FF15: 21 D2        AND ($D2,X)
$FF17: 9C          .byte $9C
$FF18: 42          .byte $42
$FF19: F4          .byte $F4
$FF1A: 9D D3 42     STA $42D3,X
$FF1D: A1 A2        LDA ($A2,X)
$FF1F: C0 70        CPY #70
$FF21: FD A3 C0     SBC $C0A3,X
$FF24: 70 F5        BVS $FF1B
$FF26: B0 C0        BCS $FEE8
$FF28: C0 C0        CPY #C0
$FF2A: C0 C0        CPY #C0
$FF2C: C0 C0        CPY #C0
$FF2E: C0 C0        CPY #C0
$FF30: C0 C0        CPY #C0
$FF32: C0 C0        CPY #C0
$FF34: C0 B0        CPY #B0
$FF36: 00           BRK
$FF37: 30 17        BMI $FF50
$FF39: 28           PLP
$FF3A: 0F          .byte $0F
$FF3B: 30 03        BMI $FF40
$FF3D: 04          .byte $04
$FF3E: 05 30        ORA $30
$FF40: 06 07        ASL $07
$FF42: 08           PHP
$FF43: 30 09        BMI $FF4E
$FF45: 0A           ASL
$FF46: 0B          .byte $0B
$FF47: 00           BRK
$FF48: 00           BRK
$FF49: 00           BRK
$FF4A: 00           BRK
$FF4B: 00           BRK
$FF4C: 00           BRK
$FF4D: 00           BRK
$FF4E: 00           BRK
$FF4F: 00           BRK
$FF50: 00           BRK
$FF51: 00           BRK
$FF52: 00           BRK
$FF53: 00           BRK
$FF54: 00           BRK
$FF55: 00           BRK
$FF56: 00           BRK
$FF57: 00           BRK
$FF58: 00           BRK
$FF59: 00           BRK
$FF5A: 00           BRK
$FF5B: 00           BRK
$FF5C: 00           BRK
$FF5D: 00           BRK
$FF5E: 00           BRK
$FF5F: 00           BRK
$FF60: 00           BRK
$FF61: 00           BRK
$FF62: 00           BRK
$FF63: 00           BRK
$FF64: 00           BRK
$FF65: 00           BRK
$FF66: 00           BRK
$FF67: 00           BRK
$FF68: 00           BRK
$FF69: 00           BRK
$FF6A: 00           BRK
$FF6B: 00           BRK
$FF6C: 00           BRK
$FF6D: 00           BRK
$FF6E: 00           BRK
$FF6F: 00           BRK
$FF70: 00           BRK
$FF71: 00           BRK
$FF72: 00           BRK
$FF73: 00           BRK
$FF74: 00           BRK
$FF75: 00           BRK
$FF76: 00           BRK
$FF77: 00           BRK
$FF78: 00           BRK
$FF79: 00           BRK
$FF7A: 00           BRK
$FF7B: 00           BRK
$FF7C: 00           BRK
$FF7D: 00           BRK
$FF7E: 00           BRK
$FF7F: 00           BRK
$FF80: 00           BRK
$FF81: 00           BRK
$FF82: 00           BRK
$FF83: 00           BRK
$FF84: 00           BRK
$FF85: 00           BRK
$FF86: 00           BRK
$FF87: 00           BRK
$FF88: 00           BRK
$FF89: 00           BRK
$FF8A: 00           BRK
$FF8B: 00           BRK
$FF8C: 00           BRK
$FF8D: 00           BRK
$FF8E: 00           BRK
$FF8F: 00           BRK
$FF90: 00           BRK
$FF91: 00           BRK
$FF92: 00           BRK
$FF93: 00           BRK
$FF94: 00           BRK
$FF95: 00           BRK
$FF96: 00           BRK
$FF97: 00           BRK
$FF98: 00           BRK
$FF99: 00           BRK
$FF9A: 00           BRK
$FF9B: 00           BRK
$FF9C: 00           BRK
$FF9D: 00           BRK
$FF9E: 00           BRK
$FF9F: 00           BRK
$FFA0: 00           BRK
$FFA1: 00           BRK
$FFA2: 00           BRK
$FFA3: 00           BRK
$FFA4: 00           BRK
$FFA5: 00           BRK
$FFA6: 00           BRK
$FFA7: 00           BRK
$FFA8: 00           BRK
$FFA9: 00           BRK
$FFAA: 00           BRK
$FFAB: 00           BRK
$FFAC: 00           BRK
$FFAD: 00           BRK
$FFAE: 00           BRK
$FFAF: 00           BRK
$FFB0: 00           BRK
$FFB1: 00           BRK
$FFB2: 00           BRK
$FFB3: 00           BRK
$FFB4: 00           BRK
$FFB5: 00           BRK
$FFB6: 00           BRK
$FFB7: 00           BRK
$FFB8: 00           BRK
$FFB9: 00           BRK
$FFBA: 00           BRK
$FFBB: 00           BRK
$FFBC: 00           BRK
$FFBD: 00           BRK
$FFBE: 00           BRK
$FFBF: 00           BRK
$FFC0: 00           BRK
$FFC1: 00           BRK
$FFC2: 00           BRK
$FFC3: 00           BRK
$FFC4: 00           BRK
$FFC5: 00           BRK
$FFC6: 00           BRK
$FFC7: 00           BRK
$FFC8: 00           BRK
$FFC9: 00           BRK
$FFCA: 00           BRK
$FFCB: 00           BRK
$FFCC: 00           BRK
$FFCD: 00           BRK
$FFCE: 00           BRK
$FFCF: 00           BRK
$FFD0: 00           BRK
$FFD1: 00           BRK
$FFD2: 00           BRK
$FFD3: 00           BRK
$FFD4: 00           BRK
$FFD5: 00           BRK
$FFD6: 00           BRK
$FFD7: 00           BRK
$FFD8: 00           BRK
$FFD9: 00           BRK
$FFDA: 00           BRK
$FFDB: 00           BRK
$FFDC: 00           BRK
$FFDD: 00           BRK
$FFDE: 00           BRK
$FFDF: 00           BRK
$FFE0: 00           BRK
$FFE1: 00           BRK
$FFE2: 00           BRK
$FFE3: 00           BRK
$FFE4: 00           BRK
$FFE5: 00           BRK
$FFE6: 00           BRK
$FFE7: 00           BRK
$FFE8: 00           BRK
$FFE9: 00           BRK
$FFEA: 00           BRK
$FFEB: 00           BRK
$FFEC: 00           BRK
$FFED: 00           BRK
$FFEE: 00           BRK
$FFEF: 00           BRK
$FFF0: 00           BRK
$FFF1: 00           BRK
$FFF2: 00           BRK
$FFF3: 00           BRK
$FFF4: 00           BRK
$FFF5: 00           BRK
$FFF6: 00           BRK
$FFF7: 00           BRK
$FFF8: 00           BRK
$FFF9: 00           BRK
$FFFA: 00           BRK
$FFFB: 06 00        ASL $00
$FFFD: 80          .byte $80
$FFFE: A0 00        LDY #00
$10000: ??            .byte (no data)
$10001: ??            .byte (no data)
$10002: ??            .byte (no data)
$10003: ??            .byte (no data)
$10004: ??            .byte (no data)
$10005: ??            .byte (no data)
$10006: ??            .byte (no data)
$10007: ??            .byte (no data)
$10008: ??            .byte (no data)
$10009: ??            .byte (no data)
$1000A: ??            .byte (no data)
$1000B: ??            .byte (no data)
$1000C: ??            .byte (no data)
$1000D: ??            .byte (no data)
$1000E: ??            .byte (no data)
$1000F: ??            .byte (no data)
$10010: ??            .byte (no data)
$10011: ??            .byte (no data)
$10012: ??            .byte (no data)
$10013: ??            .byte (no data)
$10014: ??            .byte (no data)
$10015: ??            .byte (no data)
$10016: ??            .byte (no data)
$10017: ??            .byte (no data)
$10018: ??            .byte (no data)
$10019: ??            .byte (no data)
$1001A: ??            .byte (no data)
$1001B: ??            .byte (no data)
$1001C: ??            .byte (no data)
$1001D: ??            .byte (no data)
$1001E: ??            .byte (no data)
$1001F: ??            .byte (no data)
$10020: ??            .byte (no data)
$10021: ??            .byte (no data)
$10022: ??            .byte (no data)
$10023: ??            .byte (no data)
$10024: ??            .byte (no data)
$10025: ??            .byte (no data)
$10026: ??            .byte (no data)
$10027: ??            .byte (no data)
$10028: ??            .byte (no data)
$10029: ??            .byte (no data)
$1002A: ??            .byte (no data)
$1002B: ??            .byte (no data)
$1002C: ??            .byte (no data)
$1002D: ??            .byte (no data)
$1002E: ??            .byte (no data)
$1002F: ??            .byte (no data)
$10030: ??            .byte (no data)
$10031: ??            .byte (no data)
$10032: ??            .byte (no data)
$10033: ??            .byte (no data)
$10034: ??            .byte (no data)
$10035: ??            .byte (no data)
$10036: ??            .byte (no data)
$10037: ??            .byte (no data)
$10038: ??            .byte (no data)
$10039: ??            .byte (no data)
$1003A: ??            .byte (no data)
$1003B: ??            .byte (no data)
$1003C: ??            .byte (no data)
$1003D: ??            .byte (no data)
$1003E: ??            .byte (no data)
$1003F: ??            .byte (no data)
$10040: ??            .byte (no data)
$10041: ??            .byte (no data)
$10042: ??            .byte (no data)
$10043: ??            .byte (no data)
$10044: ??            .byte (no data)
$10045: ??            .byte (no data)
$10046: ??            .byte (no data)
$10047: ??            .byte (no data)
$10048: ??            .byte (no data)
$10049: ??            .byte (no data)
$1004A: ??            .byte (no data)
$1004B: ??            .byte (no data)
$1004C: ??            .byte (no data)
$1004D: ??            .byte (no data)
$1004E: ??            .byte (no data)
$1004F: ??            .byte (no data)
$10050: ??            .byte (no data)
$10051: ??            .byte (no data)
$10052: ??            .byte (no data)
$10053: ??            .byte (no data)
$10054: ??            .byte (no data)
$10055: ??            .byte (no data)
$10056: ??            .byte (no data)
$10057: ??            .byte (no data)
$10058: ??            .byte (no data)
$10059: ??            .byte (no data)
$1005A: ??            .byte (no data)
$1005B: ??            .byte (no data)
$1005C: ??            .byte (no data)
$1005D: ??            .byte (no data)
$1005E: ??            .byte (no data)
$1005F: ??            .byte (no data)
$10060: ??            .byte (no data)
$10061: ??            .byte (no data)
$10062: ??            .byte (no data)
$10063: ??            .byte (no data)
$10064: ??            .byte (no data)
$10065: ??            .byte (no data)
$10066: ??            .byte (no data)
$10067: ??            .byte (no data)
$10068: ??            .byte (no data)
$10069: ??            .byte (no data)
$1006A: ??            .byte (no data)
$1006B: ??            .byte (no data)
$1006C: ??            .byte (no data)
$1006D: ??            .byte (no data)
$1006E: ??            .byte (no data)
$1006F: ??            .byte (no data)
$10070: ??            .byte (no data)
$10071: ??            .byte (no data)
$10072: ??            .byte (no data)
$10073: ??            .byte (no data)
$10074: ??            .byte (no data)
$10075: ??            .byte (no data)
$10076: ??            .byte (no data)
$10077: ??            .byte (no data)
$10078: ??            .byte (no data)
$10079: ??            .byte (no data)
$1007A: ??            .byte (no data)
$1007B: ??            .byte (no data)
$1007C: ??            .byte (no data)
$1007D: ??            .byte (no data)
$1007E: ??            .byte (no data)
$1007F: ??            .byte (no data)
$10080: ??            .byte (no data)
$10081: ??            .byte (no data)
$10082: ??            .byte (no data)
$10083: ??            .byte (no data)
$10084: ??            .byte (no data)
$10085: ??            .byte (no data)
$10086: ??            .byte (no data)
$10087: ??            .byte (no data)
$10088: ??            .byte (no data)
$10089: ??            .byte (no data)
$1008A: ??            .byte (no data)
$1008B: ??            .byte (no data)
$1008C: ??            .byte (no data)
$1008D: ??            .byte (no data)
$1008E: ??            .byte (no data)
$1008F: ??            .byte (no data)
$10090: ??            .byte (no data)
$10091: ??            .byte (no data)
$10092: ??            .byte (no data)
$10093: ??            .byte (no data)
$10094: ??            .byte (no data)
$10095: ??            .byte (no data)
$10096: ??            .byte (no data)
$10097: ??            .byte (no data)
$10098: ??            .byte (no data)
$10099: ??            .byte (no data)
$1009A: ??            .byte (no data)
$1009B: ??            .byte (no data)
$1009C: ??            .byte (no data)
$1009D: ??            .byte (no data)
$1009E: ??            .byte (no data)
$1009F: ??            .byte (no data)
$100A0: ??            .byte (no data)
$100A1: ??            .byte (no data)
$100A2: ??            .byte (no data)
$100A3: ??            .byte (no data)
$100A4: ??            .byte (no data)
$100A5: ??            .byte (no data)
$100A6: ??            .byte (no data)
$100A7: ??            .byte (no data)
$100A8: ??            .byte (no data)
$100A9: ??            .byte (no data)
$100AA: ??            .byte (no data)
$100AB: ??            .byte (no data)
$100AC: ??            .byte (no data)
$100AD: ??            .byte (no data)
$100AE: ??            .byte (no data)
$100AF: ??            .byte (no data)
$100B0: ??            .byte (no data)
$100B1: ??            .byte (no data)
$100B2: ??            .byte (no data)
$100B3: ??            .byte (no data)
$100B4: ??            .byte (no data)
$100B5: ??            .byte (no data)
$100B6: ??            .byte (no data)
$100B7: ??            .byte (no data)
$100B8: ??            .byte (no data)
$100B9: ??            .byte (no data)
$100BA: ??            .byte (no data)
$100BB: ??            .byte (no data)
$100BC: ??            .byte (no data)
$100BD: ??            .byte (no data)
$100BE: ??            .byte (no data)
$100BF: ??            .byte (no data)
$100C0: ??            .byte (no data)
$100C1: ??            .byte (no data)
$100C2: ??            .byte (no data)
$100C3: ??            .byte (no data)
$100C4: ??            .byte (no data)
$100C5: ??            .byte (no data)
$100C6: ??            .byte (no data)
$100C7: ??            .byte (no data)
$100C8: ??            .byte (no data)
$100C9: ??            .byte (no data)
$100CA: ??            .byte (no data)
$100CB: ??            .byte (no data)
$100CC: ??            .byte (no data)
$100CD: ??            .byte (no data)
$100CE: ??            .byte (no data)
$100CF: ??            .byte (no data)
$100D0: ??            .byte (no data)
$100D1: ??            .byte (no data)
$100D2: ??            .byte (no data)
$100D3: ??            .byte (no data)
$100D4: ??            .byte (no data)
$100D5: ??            .byte (no data)
$100D6: ??            .byte (no data)
$100D7: ??            .byte (no data)
$100D8: ??            .byte (no data)
$100D9: ??            .byte (no data)
$100DA: ??            .byte (no data)
$100DB: ??            .byte (no data)
$100DC: ??            .byte (no data)
$100DD: ??            .byte (no data)
$100DE: ??            .byte (no data)
$100DF: ??            .byte (no data)
$100E0: ??            .byte (no data)
$100E1: ??            .byte (no data)
$100E2: ??            .byte (no data)
$100E3: ??            .byte (no data)
$100E4: ??            .byte (no data)
$100E5: ??            .byte (no data)
$100E6: ??            .byte (no data)
$100E7: ??            .byte (no data)
$100E8: ??            .byte (no data)
$100E9: ??            .byte (no data)
$100EA: ??            .byte (no data)
$100EB: ??            .byte (no data)
$100EC: ??            .byte (no data)
$100ED: ??            .byte (no data)
$100EE: ??            .byte (no data)
$100EF: ??            .byte (no data)
$100F0: ??            .byte (no data)
$100F1: ??            .byte (no data)
$100F2: ??            .byte (no data)
$100F3: ??            .byte (no data)
$100F4: ??            .byte (no data)
$100F5: ??            .byte (no data)
$100F6: ??            .byte (no data)
$100F7: ??            .byte (no data)
$100F8: ??            .byte (no data)
$100F9: ??            .byte (no data)
$100FA: ??            .byte (no data)
$100FB: ??            .byte (no data)
$100FC: ??            .byte (no data)
$100FD: ??            .byte (no data)
$100FE: ??            .byte (no data)
$100FF: ??            .byte (no data)
$10100: ??            .byte (no data)
$10101: ??            .byte (no data)
$10102: ??            .byte (no data)
$10103: ??            .byte (no data)
$10104: ??            .byte (no data)
$10105: ??            .byte (no data)
$10106: ??            .byte (no data)
$10107: ??            .byte (no data)
$10108: ??            .byte (no data)
$10109: ??            .byte (no data)
$1010A: ??            .byte (no data)
$1010B: ??            .byte (no data)
$1010C: ??            .byte (no data)
$1010D: ??            .byte (no data)
$1010E: ??            .byte (no data)
$1010F: ??            .byte (no data)
$10110: ??            .byte (no data)
$10111: ??            .byte (no data)
$10112: ??            .byte (no data)
$10113: ??            .byte (no data)
$10114: ??            .byte (no data)
$10115: ??            .byte (no data)
$10116: ??            .byte (no data)
$10117: ??            .byte (no data)
$10118: ??            .byte (no data)
$10119: ??            .byte (no data)
$1011A: ??            .byte (no data)
$1011B: ??            .byte (no data)
$1011C: ??            .byte (no data)
$1011D: ??            .byte (no data)
$1011E: ??            .byte (no data)
$1011F: ??            .byte (no data)
$10120: ??            .byte (no data)
$10121: ??            .byte (no data)
$10122: ??            .byte (no data)
$10123: ??            .byte (no data)
$10124: ??            .byte (no data)
$10125: ??            .byte (no data)
$10126: ??            .byte (no data)
$10127: ??            .byte (no data)
$10128: ??            .byte (no data)
$10129: ??            .byte (no data)
$1012A: ??            .byte (no data)
$1012B: ??            .byte (no data)
$1012C: ??            .byte (no data)
$1012D: ??            .byte (no data)
$1012E: ??            .byte (no data)
$1012F: ??            .byte (no data)
$10130: ??            .byte (no data)
$10131: ??            .byte (no data)
$10132: ??            .byte (no data)
$10133: ??            .byte (no data)
$10134: ??            .byte (no data)
$10135: ??            .byte (no data)
$10136: ??            .byte (no data)
$10137: ??            .byte (no data)
$10138: ??            .byte (no data)
$10139: ??            .byte (no data)
$1013A: ??            .byte (no data)
$1013B: ??            .byte (no data)
$1013C: ??            .byte (no data)
$1013D: ??            .byte (no data)
$1013E: ??            .byte (no data)
$1013F: ??            .byte (no data)
$10140: ??            .byte (no data)
$10141: ??            .byte (no data)
$10142: ??            .byte (no data)
$10143: ??            .byte (no data)
$10144: ??            .byte (no data)
$10145: ??            .byte (no data)
$10146: ??            .byte (no data)
$10147: ??            .byte (no data)
$10148: ??            .byte (no data)
$10149: ??            .byte (no data)
$1014A: ??            .byte (no data)
$1014B: ??            .byte (no data)
$1014C: ??            .byte (no data)
$1014D: ??            .byte (no data)
$1014E: ??            .byte (no data)
$1014F: ??            .byte (no data)
$10150: ??            .byte (no data)
$10151: ??            .byte (no data)
$10152: ??            .byte (no data)
$10153: ??            .byte (no data)
$10154: ??            .byte (no data)
$10155: ??            .byte (no data)
$10156: ??            .byte (no data)
$10157: ??            .byte (no data)
$10158: ??            .byte (no data)
$10159: ??            .byte (no data)
$1015A: ??            .byte (no data)
$1015B: ??            .byte (no data)
$1015C: ??            .byte (no data)
$1015D: ??            .byte (no data)
$1015E: ??            .byte (no data)
$1015F: ??            .byte (no data)
$10160: ??            .byte (no data)
$10161: ??            .byte (no data)
$10162: ??            .byte (no data)
$10163: ??            .byte (no data)
$10164: ??            .byte (no data)
$10165: ??            .byte (no data)
$10166: ??            .byte (no data)
$10167: ??            .byte (no data)
$10168: ??            .byte (no data)
$10169: ??            .byte (no data)
$1016A: ??            .byte (no data)
$1016B: ??            .byte (no data)
$1016C: ??            .byte (no data)
$1016D: ??            .byte (no data)
$1016E: ??            .byte (no data)
$1016F: ??            .byte (no data)
$10170: ??            .byte (no data)
$10171: ??            .byte (no data)
$10172: ??            .byte (no data)
$10173: ??            .byte (no data)
$10174: ??            .byte (no data)
$10175: ??            .byte (no data)
$10176: ??            .byte (no data)
$10177: ??            .byte (no data)
$10178: ??            .byte (no data)
$10179: ??            .byte (no data)
$1017A: ??            .byte (no data)
$1017B: ??            .byte (no data)
$1017C: ??            .byte (no data)
$1017D: ??            .byte (no data)
$1017E: ??            .byte (no data)
$1017F: ??            .byte (no data)
$10180: ??            .byte (no data)
$10181: ??            .byte (no data)
$10182: ??            .byte (no data)
$10183: ??            .byte (no data)
$10184: ??            .byte (no data)
$10185: ??            .byte (no data)
$10186: ??            .byte (no data)
$10187: ??            .byte (no data)
$10188: ??            .byte (no data)
$10189: ??            .byte (no data)
$1018A: ??            .byte (no data)
$1018B: ??            .byte (no data)
$1018C: ??            .byte (no data)
$1018D: ??            .byte (no data)
$1018E: ??            .byte (no data)
$1018F: ??            .byte (no data)
$10190: ??            .byte (no data)
$10191: ??            .byte (no data)
$10192: ??            .byte (no data)
$10193: ??            .byte (no data)
$10194: ??            .byte (no data)
$10195: ??            .byte (no data)
$10196: ??            .byte (no data)
$10197: ??            .byte (no data)
$10198: ??            .byte (no data)
$10199: ??            .byte (no data)
$1019A: ??            .byte (no data)
$1019B: ??            .byte (no data)
$1019C: ??            .byte (no data)
$1019D: ??            .byte (no data)
$1019E: ??            .byte (no data)
$1019F: ??            .byte (no data)
$101A0: ??            .byte (no data)
$101A1: ??            .byte (no data)
$101A2: ??            .byte (no data)
$101A3: ??            .byte (no data)
$101A4: ??            .byte (no data)
$101A5: ??            .byte (no data)
$101A6: ??            .byte (no data)
$101A7: ??            .byte (no data)
$101A8: ??            .byte (no data)
$101A9: ??            .byte (no data)
$101AA: ??            .byte (no data)
$101AB: ??            .byte (no data)
$101AC: ??            .byte (no data)
$101AD: ??            .byte (no data)
$101AE: ??            .byte (no data)
$101AF: ??            .byte (no data)
$101B0: ??            .byte (no data)
$101B1: ??            .byte (no data)
$101B2: ??            .byte (no data)
$101B3: ??            .byte (no data)
$101B4: ??            .byte (no data)
$101B5: ??            .byte (no data)
$101B6: ??            .byte (no data)
$101B7: ??            .byte (no data)
$101B8: ??            .byte (no data)
$101B9: ??            .byte (no data)
$101BA: ??            .byte (no data)
$101BB: ??            .byte (no data)
$101BC: ??            .byte (no data)
$101BD: ??            .byte (no data)
$101BE: ??            .byte (no data)
$101BF: ??            .byte (no data)
$101C0: ??            .byte (no data)
$101C1: ??            .byte (no data)
$101C2: ??            .byte (no data)
$101C3: ??            .byte (no data)
$101C4: ??            .byte (no data)
$101C5: ??            .byte (no data)
$101C6: ??            .byte (no data)
$101C7: ??            .byte (no data)
$101C8: ??            .byte (no data)
$101C9: ??            .byte (no data)
$101CA: ??            .byte (no data)
$101CB: ??            .byte (no data)
$101CC: ??            .byte (no data)
$101CD: ??            .byte (no data)
$101CE: ??            .byte (no data)
$101CF: ??            .byte (no data)
$101D0: ??            .byte (no data)
$101D1: ??            .byte (no data)
$101D2: ??            .byte (no data)
$101D3: ??            .byte (no data)
$101D4: ??            .byte (no data)
$101D5: ??            .byte (no data)
$101D6: ??            .byte (no data)
$101D7: ??            .byte (no data)
$101D8: ??            .byte (no data)
$101D9: ??            .byte (no data)
$101DA: ??            .byte (no data)
$101DB: ??            .byte (no data)
$101DC: ??            .byte (no data)
$101DD: ??            .byte (no data)
$101DE: ??            .byte (no data)
$101DF: ??            .byte (no data)
$101E0: ??            .byte (no data)
$101E1: ??            .byte (no data)
$101E2: ??            .byte (no data)
$101E3: ??            .byte (no data)
$101E4: ??            .byte (no data)
$101E5: ??            .byte (no data)
$101E6: ??            .byte (no data)
$101E7: ??            .byte (no data)
$101E8: ??            .byte (no data)
$101E9: ??            .byte (no data)
$101EA: ??            .byte (no data)
$101EB: ??            .byte (no data)
$101EC: ??            .byte (no data)
$101ED: ??            .byte (no data)
$101EE: ??            .byte (no data)
$101EF: ??            .byte (no data)
$101F0: ??            .byte (no data)
$101F1: ??            .byte (no data)
$101F2: ??            .byte (no data)
$101F3: ??            .byte (no data)
$101F4: ??            .byte (no data)
$101F5: ??            .byte (no data)
$101F6: ??            .byte (no data)
$101F7: ??            .byte (no data)
$101F8: ??            .byte (no data)
$101F9: ??            .byte (no data)
$101FA: ??            .byte (no data)
$101FB: ??            .byte (no data)
$101FC: ??            .byte (no data)
$101FD: ??            .byte (no data)
$101FE: ??            .byte (no data)
$101FF: ??            .byte (no data)
$10200: ??            .byte (no data)
$10201: ??            .byte (no data)
$10202: ??            .byte (no data)
$10203: ??            .byte (no data)
$10204: ??            .byte (no data)
$10205: ??            .byte (no data)
$10206: ??            .byte (no data)
$10207: ??            .byte (no data)
$10208: ??            .byte (no data)
$10209: ??            .byte (no data)
$1020A: ??            .byte (no data)
$1020B: ??            .byte (no data)
$1020C: ??            .byte (no data)
$1020D: ??            .byte (no data)
$1020E: ??            .byte (no data)
$1020F: ??            .byte (no data)
$10210: ??            .byte (no data)
$10211: ??            .byte (no data)
$10212: ??            .byte (no data)
$10213: ??            .byte (no data)
$10214: ??            .byte (no data)
$10215: ??            .byte (no data)
$10216: ??            .byte (no data)
$10217: ??            .byte (no data)
$10218: ??            .byte (no data)
$10219: ??            .byte (no data)
$1021A: ??            .byte (no data)
$1021B: ??            .byte (no data)
$1021C: ??            .byte (no data)
$1021D: ??            .byte (no data)
$1021E: ??            .byte (no data)
$1021F: ??            .byte (no data)
$10220: ??            .byte (no data)
$10221: ??            .byte (no data)
$10222: ??            .byte (no data)
$10223: ??            .byte (no data)
$10224: ??            .byte (no data)
$10225: ??            .byte (no data)
$10226: ??            .byte (no data)
$10227: ??            .byte (no data)
$10228: ??            .byte (no data)
$10229: ??            .byte (no data)
$1022A: ??            .byte (no data)
$1022B: ??            .byte (no data)
$1022C: ??            .byte (no data)
$1022D: ??            .byte (no data)
$1022E: ??            .byte (no data)
$1022F: ??            .byte (no data)
$10230: ??            .byte (no data)
$10231: ??            .byte (no data)
$10232: ??            .byte (no data)
$10233: ??            .byte (no data)
$10234: ??            .byte (no data)
$10235: ??            .byte (no data)
$10236: ??            .byte (no data)
$10237: ??            .byte (no data)
$10238: ??            .byte (no data)
$10239: ??            .byte (no data)
$1023A: ??            .byte (no data)
$1023B: ??            .byte (no data)
$1023C: ??            .byte (no data)
$1023D: ??            .byte (no data)
$1023E: ??            .byte (no data)
$1023F: ??            .byte (no data)
$10240: ??            .byte (no data)
$10241: ??            .byte (no data)
$10242: ??            .byte (no data)
$10243: ??            .byte (no data)
$10244: ??            .byte (no data)
$10245: ??            .byte (no data)
$10246: ??            .byte (no data)
$10247: ??            .byte (no data)
$10248: ??            .byte (no data)
$10249: ??            .byte (no data)
$1024A: ??            .byte (no data)
$1024B: ??            .byte (no data)
$1024C: ??            .byte (no data)
$1024D: ??            .byte (no data)
$1024E: ??            .byte (no data)
$1024F: ??            .byte (no data)
$10250: ??            .byte (no data)
$10251: ??            .byte (no data)
$10252: ??            .byte (no data)
$10253: ??            .byte (no data)
$10254: ??            .byte (no data)
$10255: ??            .byte (no data)
$10256: ??            .byte (no data)
$10257: ??            .byte (no data)
$10258: ??            .byte (no data)
$10259: ??            .byte (no data)
$1025A: ??            .byte (no data)
$1025B: ??            .byte (no data)
$1025C: ??            .byte (no data)
$1025D: ??            .byte (no data)
$1025E: ??            .byte (no data)
$1025F: ??            .byte (no data)
$10260: ??            .byte (no data)
$10261: ??            .byte (no data)
$10262: ??            .byte (no data)
$10263: ??            .byte (no data)
$10264: ??            .byte (no data)
$10265: ??            .byte (no data)
$10266: ??            .byte (no data)
$10267: ??            .byte (no data)
$10268: ??            .byte (no data)
$10269: ??            .byte (no data)
$1026A: ??            .byte (no data)
$1026B: ??            .byte (no data)
$1026C: ??            .byte (no data)
$1026D: ??            .byte (no data)
$1026E: ??            .byte (no data)
$1026F: ??            .byte (no data)
$10270: ??            .byte (no data)
$10271: ??            .byte (no data)
$10272: ??            .byte (no data)
$10273: ??            .byte (no data)
$10274: ??            .byte (no data)
$10275: ??            .byte (no data)
$10276: ??            .byte (no data)
$10277: ??            .byte (no data)
$10278: ??            .byte (no data)
$10279: ??            .byte (no data)
$1027A: ??            .byte (no data)
$1027B: ??            .byte (no data)
$1027C: ??            .byte (no data)
$1027D: ??            .byte (no data)
$1027E: ??            .byte (no data)
$1027F: ??            .byte (no data)
$10280: ??            .byte (no data)
$10281: ??            .byte (no data)
$10282: ??            .byte (no data)
$10283: ??            .byte (no data)
$10284: ??            .byte (no data)
$10285: ??            .byte (no data)
$10286: ??            .byte (no data)
$10287: ??            .byte (no data)
$10288: ??            .byte (no data)
$10289: ??            .byte (no data)
$1028A: ??            .byte (no data)
$1028B: ??            .byte (no data)
$1028C: ??            .byte (no data)
$1028D: ??            .byte (no data)
$1028E: ??            .byte (no data)
$1028F: ??            .byte (no data)
$10290: ??            .byte (no data)
$10291: ??            .byte (no data)
$10292: ??            .byte (no data)
$10293: ??            .byte (no data)
$10294: ??            .byte (no data)
$10295: ??            .byte (no data)
$10296: ??            .byte (no data)
$10297: ??            .byte (no data)
$10298: ??            .byte (no data)
$10299: ??            .byte (no data)
$1029A: ??            .byte (no data)
$1029B: ??            .byte (no data)
$1029C: ??            .byte (no data)
$1029D: ??            .byte (no data)
$1029E: ??            .byte (no data)
$1029F: ??            .byte (no data)
$102A0: ??            .byte (no data)
$102A1: ??            .byte (no data)
$102A2: ??            .byte (no data)
$102A3: ??            .byte (no data)
$102A4: ??            .byte (no data)
$102A5: ??            .byte (no data)
$102A6: ??            .byte (no data)
$102A7: ??            .byte (no data)
$102A8: ??            .byte (no data)
$102A9: ??            .byte (no data)
$102AA: ??            .byte (no data)
$102AB: ??            .byte (no data)
$102AC: ??            .byte (no data)
$102AD: ??            .byte (no data)
$102AE: ??            .byte (no data)
$102AF: ??            .byte (no data)
$102B0: ??            .byte (no data)
$102B1: ??            .byte (no data)
$102B2: ??            .byte (no data)
$102B3: ??            .byte (no data)
$102B4: ??            .byte (no data)
$102B5: ??            .byte (no data)
$102B6: ??            .byte (no data)
$102B7: ??            .byte (no data)
$102B8: ??            .byte (no data)
$102B9: ??            .byte (no data)
$102BA: ??            .byte (no data)
$102BB: ??            .byte (no data)
$102BC: ??            .byte (no data)
$102BD: ??            .byte (no data)
$102BE: ??            .byte (no data)
$102BF: ??            .byte (no data)
$102C0: ??            .byte (no data)
$102C1: ??            .byte (no data)
$102C2: ??            .byte (no data)
$102C3: ??            .byte (no data)
$102C4: ??            .byte (no data)
$102C5: ??            .byte (no data)
$102C6: ??            .byte (no data)
$102C7: ??            .byte (no data)
$102C8: ??            .byte (no data)
$102C9: ??            .byte (no data)
$102CA: ??            .byte (no data)
$102CB: ??            .byte (no data)
$102CC: ??            .byte (no data)
$102CD: ??            .byte (no data)
$102CE: ??            .byte (no data)
$102CF: ??            .byte (no data)
$102D0: ??            .byte (no data)
$102D1: ??            .byte (no data)
$102D2: ??            .byte (no data)
$102D3: ??            .byte (no data)
$102D4: ??            .byte (no data)
$102D5: ??            .byte (no data)
$102D6: ??            .byte (no data)
$102D7: ??            .byte (no data)
$102D8: ??            .byte (no data)
$102D9: ??            .byte (no data)
$102DA: ??            .byte (no data)
$102DB: ??            .byte (no data)
$102DC: ??            .byte (no data)
$102DD: ??            .byte (no data)
$102DE: ??            .byte (no data)
$102DF: ??            .byte (no data)
$102E0: ??            .byte (no data)
$102E1: ??            .byte (no data)
$102E2: ??            .byte (no data)
$102E3: ??            .byte (no data)
$102E4: ??            .byte (no data)
$102E5: ??            .byte (no data)
$102E6: ??            .byte (no data)
$102E7: ??            .byte (no data)
$102E8: ??            .byte (no data)
$102E9: ??            .byte (no data)
$102EA: ??            .byte (no data)
$102EB: ??            .byte (no data)
$102EC: ??            .byte (no data)
$102ED: ??            .byte (no data)
$102EE: ??            .byte (no data)
$102EF: ??            .byte (no data)
$102F0: ??            .byte (no data)
$102F1: ??            .byte (no data)
$102F2: ??            .byte (no data)
$102F3: ??            .byte (no data)
$102F4: ??            .byte (no data)
$102F5: ??            .byte (no data)
$102F6: ??            .byte (no data)
$102F7: ??            .byte (no data)
$102F8: ??            .byte (no data)
$102F9: ??            .byte (no data)
$102FA: ??            .byte (no data)
$102FB: ??            .byte (no data)
$102FC: ??            .byte (no data)
$102FD: ??            .byte (no data)
$102FE: ??            .byte (no data)
$102FF: ??            .byte (no data)
$10300: ??            .byte (no data)
$10301: ??            .byte (no data)
$10302: ??            .byte (no data)
$10303: ??            .byte (no data)
$10304: ??            .byte (no data)
$10305: ??            .byte (no data)
$10306: ??            .byte (no data)
$10307: ??            .byte (no data)
$10308: ??            .byte (no data)
$10309: ??            .byte (no data)
$1030A: ??            .byte (no data)
$1030B: ??            .byte (no data)
$1030C: ??            .byte (no data)
$1030D: ??            .byte (no data)
$1030E: ??            .byte (no data)
$1030F: ??            .byte (no data)
$10310: ??            .byte (no data)
$10311: ??            .byte (no data)
$10312: ??            .byte (no data)
$10313: ??            .byte (no data)
$10314: ??            .byte (no data)
$10315: ??            .byte (no data)
$10316: ??            .byte (no data)
$10317: ??            .byte (no data)
$10318: ??            .byte (no data)
$10319: ??            .byte (no data)
$1031A: ??            .byte (no data)
$1031B: ??            .byte (no data)
$1031C: ??            .byte (no data)
$1031D: ??            .byte (no data)
$1031E: ??            .byte (no data)
$1031F: ??            .byte (no data)
$10320: ??            .byte (no data)
$10321: ??            .byte (no data)
$10322: ??            .byte (no data)
$10323: ??            .byte (no data)
$10324: ??            .byte (no data)
$10325: ??            .byte (no data)
$10326: ??            .byte (no data)
$10327: ??            .byte (no data)
$10328: ??            .byte (no data)
$10329: ??            .byte (no data)
$1032A: ??            .byte (no data)
$1032B: ??            .byte (no data)
$1032C: ??            .byte (no data)
$1032D: ??            .byte (no data)
$1032E: ??            .byte (no data)
$1032F: ??            .byte (no data)
$10330: ??            .byte (no data)
$10331: ??            .byte (no data)
$10332: ??            .byte (no data)
$10333: ??            .byte (no data)
$10334: ??            .byte (no data)
$10335: ??            .byte (no data)
$10336: ??            .byte (no data)
$10337: ??            .byte (no data)
$10338: ??            .byte (no data)
$10339: ??            .byte (no data)
$1033A: ??            .byte (no data)
$1033B: ??            .byte (no data)
$1033C: ??            .byte (no data)
$1033D: ??            .byte (no data)
$1033E: ??            .byte (no data)
$1033F: ??            .byte (no data)
$10340: ??            .byte (no data)
$10341: ??            .byte (no data)
$10342: ??            .byte (no data)
$10343: ??            .byte (no data)
$10344: ??            .byte (no data)
$10345: ??            .byte (no data)
$10346: ??            .byte (no data)
$10347: ??            .byte (no data)
$10348: ??            .byte (no data)
$10349: ??            .byte (no data)
$1034A: ??            .byte (no data)
$1034B: ??            .byte (no data)
$1034C: ??            .byte (no data)
$1034D: ??            .byte (no data)
$1034E: ??            .byte (no data)
$1034F: ??            .byte (no data)
$10350: ??            .byte (no data)
$10351: ??            .byte (no data)
$10352: ??            .byte (no data)
$10353: ??            .byte (no data)
$10354: ??            .byte (no data)
$10355: ??            .byte (no data)
$10356: ??            .byte (no data)
$10357: ??            .byte (no data)
$10358: ??            .byte (no data)
$10359: ??            .byte (no data)
$1035A: ??            .byte (no data)
$1035B: ??            .byte (no data)
$1035C: ??            .byte (no data)
$1035D: ??            .byte (no data)
$1035E: ??            .byte (no data)
$1035F: ??            .byte (no data)
$10360: ??            .byte (no data)
$10361: ??            .byte (no data)
$10362: ??            .byte (no data)
$10363: ??            .byte (no data)
$10364: ??            .byte (no data)
$10365: ??            .byte (no data)
$10366: ??            .byte (no data)
$10367: ??            .byte (no data)
$10368: ??            .byte (no data)
$10369: ??            .byte (no data)
$1036A: ??            .byte (no data)
$1036B: ??            .byte (no data)
$1036C: ??            .byte (no data)
$1036D: ??            .byte (no data)
$1036E: ??            .byte (no data)
$1036F: ??            .byte (no data)
$10370: ??            .byte (no data)
$10371: ??            .byte (no data)
$10372: ??            .byte (no data)
$10373: ??            .byte (no data)
$10374: ??            .byte (no data)
$10375: ??            .byte (no data)
$10376: ??            .byte (no data)
$10377: ??            .byte (no data)
$10378: ??            .byte (no data)
$10379: ??            .byte (no data)
$1037A: ??            .byte (no data)
$1037B: ??            .byte (no data)
$1037C: ??            .byte (no data)
$1037D: ??            .byte (no data)
$1037E: ??            .byte (no data)
$1037F: ??            .byte (no data)
$10380: ??            .byte (no data)
$10381: ??            .byte (no data)
$10382: ??            .byte (no data)
$10383: ??            .byte (no data)
$10384: ??            .byte (no data)
$10385: ??            .byte (no data)
$10386: ??            .byte (no data)
$10387: ??            .byte (no data)
$10388: ??            .byte (no data)
$10389: ??            .byte (no data)
$1038A: ??            .byte (no data)
$1038B: ??            .byte (no data)
$1038C: ??            .byte (no data)
$1038D: ??            .byte (no data)
$1038E: ??            .byte (no data)
$1038F: ??            .byte (no data)
$10390: ??            .byte (no data)
$10391: ??            .byte (no data)
$10392: ??            .byte (no data)
$10393: ??            .byte (no data)
$10394: ??            .byte (no data)
$10395: ??            .byte (no data)
$10396: ??            .byte (no data)
$10397: ??            .byte (no data)
$10398: ??            .byte (no data)
$10399: ??            .byte (no data)
$1039A: ??            .byte (no data)
$1039B: ??            .byte (no data)
$1039C: ??            .byte (no data)
$1039D: ??            .byte (no data)
$1039E: ??            .byte (no data)
$1039F: ??            .byte (no data)
$103A0: ??            .byte (no data)
$103A1: ??            .byte (no data)
$103A2: ??            .byte (no data)
$103A3: ??            .byte (no data)
$103A4: ??            .byte (no data)
$103A5: ??            .byte (no data)
$103A6: ??            .byte (no data)
$103A7: ??            .byte (no data)
$103A8: ??            .byte (no data)
$103A9: ??            .byte (no data)
$103AA: ??            .byte (no data)
$103AB: ??            .byte (no data)
$103AC: ??            .byte (no data)
$103AD: ??            .byte (no data)
$103AE: ??            .byte (no data)
$103AF: ??            .byte (no data)
$103B0: ??            .byte (no data)
$103B1: ??            .byte (no data)
$103B2: ??            .byte (no data)
$103B3: ??            .byte (no data)
$103B4: ??            .byte (no data)
$103B5: ??            .byte (no data)
$103B6: ??            .byte (no data)
$103B7: ??            .byte (no data)
$103B8: ??            .byte (no data)
$103B9: ??            .byte (no data)
$103BA: ??            .byte (no data)
$103BB: ??            .byte (no data)
$103BC: ??            .byte (no data)
$103BD: ??            .byte (no data)
$103BE: ??            .byte (no data)
$103BF: ??            .byte (no data)
$103C0: ??            .byte (no data)
$103C1: ??            .byte (no data)
$103C2: ??            .byte (no data)
$103C3: ??            .byte (no data)
$103C4: ??            .byte (no data)
$103C5: ??            .byte (no data)
$103C6: ??            .byte (no data)
$103C7: ??            .byte (no data)
$103C8: ??            .byte (no data)
$103C9: ??            .byte (no data)
$103CA: ??            .byte (no data)
$103CB: ??            .byte (no data)
$103CC: ??            .byte (no data)
$103CD: ??            .byte (no data)
$103CE: ??            .byte (no data)
$103CF: ??            .byte (no data)
$103D0: ??            .byte (no data)
$103D1: ??            .byte (no data)
$103D2: ??            .byte (no data)
$103D3: ??            .byte (no data)
$103D4: ??            .byte (no data)
$103D5: ??            .byte (no data)
$103D6: ??            .byte (no data)
$103D7: ??            .byte (no data)
$103D8: ??            .byte (no data)
$103D9: ??            .byte (no data)
$103DA: ??            .byte (no data)
$103DB: ??            .byte (no data)
$103DC: ??            .byte (no data)
$103DD: ??            .byte (no data)
$103DE: ??            .byte (no data)
$103DF: ??            .byte (no data)
$103E0: ??            .byte (no data)
$103E1: ??            .byte (no data)
$103E2: ??            .byte (no data)
$103E3: ??            .byte (no data)
$103E4: ??            .byte (no data)
$103E5: ??            .byte (no data)
$103E6: ??            .byte (no data)
$103E7: ??            .byte (no data)
$103E8: ??            .byte (no data)
$103E9: ??            .byte (no data)
$103EA: ??            .byte (no data)
$103EB: ??            .byte (no data)
$103EC: ??            .byte (no data)
$103ED: ??            .byte (no data)
$103EE: ??            .byte (no data)
$103EF: ??            .byte (no data)
$103F0: ??            .byte (no data)
$103F1: ??            .byte (no data)
$103F2: ??            .byte (no data)
$103F3: ??            .byte (no data)
$103F4: ??            .byte (no data)
$103F5: ??            .byte (no data)
$103F6: ??            .byte (no data)
$103F7: ??            .byte (no data)
$103F8: ??            .byte (no data)
$103F9: ??            .byte (no data)
$103FA: ??            .byte (no data)
$103FB: ??            .byte (no data)
$103FC: ??            .byte (no data)
$103FD: ??            .byte (no data)
$103FE: ??            .byte (no data)
$103FF: ??            .byte (no data)
$10400: ??            .byte (no data)
$10401: ??            .byte (no data)
$10402: ??            .byte (no data)
$10403: ??            .byte (no data)
$10404: ??            .byte (no data)
$10405: ??            .byte (no data)
$10406: ??            .byte (no data)
$10407: ??            .byte (no data)
$10408: ??            .byte (no data)
$10409: ??            .byte (no data)
$1040A: ??            .byte (no data)
$1040B: ??            .byte (no data)
$1040C: ??            .byte (no data)
$1040D: ??            .byte (no data)
$1040E: ??            .byte (no data)
$1040F: ??            .byte (no data)
$10410: ??            .byte (no data)
$10411: ??            .byte (no data)
$10412: ??            .byte (no data)
$10413: ??            .byte (no data)
$10414: ??            .byte (no data)
$10415: ??            .byte (no data)
$10416: ??            .byte (no data)
$10417: ??            .byte (no data)
$10418: ??            .byte (no data)
$10419: ??            .byte (no data)
$1041A: ??            .byte (no data)
$1041B: ??            .byte (no data)
$1041C: ??            .byte (no data)
$1041D: ??            .byte (no data)
$1041E: ??            .byte (no data)
$1041F: ??            .byte (no data)
$10420: ??            .byte (no data)
$10421: ??            .byte (no data)
$10422: ??            .byte (no data)
$10423: ??            .byte (no data)
$10424: ??            .byte (no data)
$10425: ??            .byte (no data)
$10426: ??            .byte (no data)
$10427: ??            .byte (no data)
$10428: ??            .byte (no data)
$10429: ??            .byte (no data)
$1042A: ??            .byte (no data)
$1042B: ??            .byte (no data)
$1042C: ??            .byte (no data)
$1042D: ??            .byte (no data)
$1042E: ??            .byte (no data)
$1042F: ??            .byte (no data)
$10430: ??            .byte (no data)
$10431: ??            .byte (no data)
$10432: ??            .byte (no data)
$10433: ??            .byte (no data)
$10434: ??            .byte (no data)
$10435: ??            .byte (no data)
$10436: ??            .byte (no data)
$10437: ??            .byte (no data)
$10438: ??            .byte (no data)
$10439: ??            .byte (no data)
$1043A: ??            .byte (no data)
$1043B: ??            .byte (no data)
$1043C: ??            .byte (no data)
$1043D: ??            .byte (no data)
$1043E: ??            .byte (no data)
$1043F: ??            .byte (no data)
$10440: ??            .byte (no data)
$10441: ??            .byte (no data)
$10442: ??            .byte (no data)
$10443: ??            .byte (no data)
$10444: ??            .byte (no data)
$10445: ??            .byte (no data)
$10446: ??            .byte (no data)
$10447: ??            .byte (no data)
$10448: ??            .byte (no data)
$10449: ??            .byte (no data)
$1044A: ??            .byte (no data)
$1044B: ??            .byte (no data)
$1044C: ??            .byte (no data)
$1044D: ??            .byte (no data)
$1044E: ??            .byte (no data)
$1044F: ??            .byte (no data)
$10450: ??            .byte (no data)
$10451: ??            .byte (no data)
$10452: ??            .byte (no data)
$10453: ??            .byte (no data)
$10454: ??            .byte (no data)
$10455: ??            .byte (no data)
$10456: ??            .byte (no data)
$10457: ??            .byte (no data)
$10458: ??            .byte (no data)
$10459: ??            .byte (no data)
$1045A: ??            .byte (no data)
$1045B: ??            .byte (no data)
$1045C: ??            .byte (no data)
$1045D: ??            .byte (no data)
$1045E: ??            .byte (no data)
$1045F: ??            .byte (no data)
$10460: ??            .byte (no data)
$10461: ??            .byte (no data)
$10462: ??            .byte (no data)
$10463: ??            .byte (no data)
$10464: ??            .byte (no data)
$10465: ??            .byte (no data)
$10466: ??            .byte (no data)
$10467: ??            .byte (no data)
$10468: ??            .byte (no data)
$10469: ??            .byte (no data)
$1046A: ??            .byte (no data)
$1046B: ??            .byte (no data)
$1046C: ??            .byte (no data)
$1046D: ??            .byte (no data)
$1046E: ??            .byte (no data)
$1046F: ??            .byte (no data)
$10470: ??            .byte (no data)
$10471: ??            .byte (no data)
$10472: ??            .byte (no data)
$10473: ??            .byte (no data)
$10474: ??            .byte (no data)
$10475: ??            .byte (no data)
$10476: ??            .byte (no data)
$10477: ??            .byte (no data)
$10478: ??            .byte (no data)
$10479: ??            .byte (no data)
$1047A: ??            .byte (no data)
$1047B: ??            .byte (no data)
$1047C: ??            .byte (no data)
$1047D: ??            .byte (no data)
$1047E: ??            .byte (no data)
$1047F: ??            .byte (no data)
$10480: ??            .byte (no data)
$10481: ??            .byte (no data)
$10482: ??            .byte (no data)
$10483: ??            .byte (no data)
$10484: ??            .byte (no data)
$10485: ??            .byte (no data)
$10486: ??            .byte (no data)
$10487: ??            .byte (no data)
$10488: ??            .byte (no data)
$10489: ??            .byte (no data)
$1048A: ??            .byte (no data)
$1048B: ??            .byte (no data)
$1048C: ??            .byte (no data)
$1048D: ??            .byte (no data)
$1048E: ??            .byte (no data)
$1048F: ??            .byte (no data)
$10490: ??            .byte (no data)
$10491: ??            .byte (no data)
$10492: ??            .byte (no data)
$10493: ??            .byte (no data)
$10494: ??            .byte (no data)
$10495: ??            .byte (no data)
$10496: ??            .byte (no data)
$10497: ??            .byte (no data)
$10498: ??            .byte (no data)
$10499: ??            .byte (no data)
$1049A: ??            .byte (no data)
$1049B: ??            .byte (no data)
$1049C: ??            .byte (no data)
$1049D: ??            .byte (no data)
$1049E: ??            .byte (no data)
$1049F: ??            .byte (no data)
$104A0: ??            .byte (no data)
$104A1: ??            .byte (no data)
$104A2: ??            .byte (no data)
$104A3: ??            .byte (no data)
$104A4: ??            .byte (no data)
$104A5: ??            .byte (no data)
$104A6: ??            .byte (no data)
$104A7: ??            .byte (no data)
$104A8: ??            .byte (no data)
$104A9: ??            .byte (no data)
$104AA: ??            .byte (no data)
$104AB: ??            .byte (no data)
$104AC: ??            .byte (no data)
$104AD: ??            .byte (no data)
$104AE: ??            .byte (no data)
$104AF: ??            .byte (no data)
$104B0: ??            .byte (no data)
$104B1: ??            .byte (no data)
$104B2: ??            .byte (no data)
$104B3: ??            .byte (no data)
$104B4: ??            .byte (no data)
$104B5: ??            .byte (no data)
$104B6: ??            .byte (no data)
$104B7: ??            .byte (no data)
$104B8: ??            .byte (no data)
$104B9: ??            .byte (no data)
$104BA: ??            .byte (no data)
$104BB: ??            .byte (no data)
$104BC: ??            .byte (no data)
$104BD: ??            .byte (no data)
$104BE: ??            .byte (no data)
$104BF: ??            .byte (no data)
$104C0: ??            .byte (no data)
$104C1: ??            .byte (no data)
$104C2: ??            .byte (no data)
$104C3: ??            .byte (no data)
$104C4: ??            .byte (no data)
$104C5: ??            .byte (no data)
$104C6: ??            .byte (no data)
$104C7: ??            .byte (no data)
$104C8: ??            .byte (no data)
$104C9: ??            .byte (no data)
$104CA: ??            .byte (no data)
$104CB: ??            .byte (no data)
$104CC: ??            .byte (no data)
$104CD: ??            .byte (no data)
$104CE: ??            .byte (no data)
$104CF: ??            .byte (no data)
$104D0: ??            .byte (no data)
$104D1: ??            .byte (no data)
$104D2: ??            .byte (no data)
$104D3: ??            .byte (no data)
$104D4: ??            .byte (no data)
$104D5: ??            .byte (no data)
$104D6: ??            .byte (no data)
$104D7: ??            .byte (no data)
$104D8: ??            .byte (no data)
$104D9: ??            .byte (no data)
$104DA: ??            .byte (no data)
$104DB: ??            .byte (no data)
$104DC: ??            .byte (no data)
$104DD: ??            .byte (no data)
$104DE: ??            .byte (no data)
$104DF: ??            .byte (no data)
$104E0: ??            .byte (no data)
$104E1: ??            .byte (no data)
$104E2: ??            .byte (no data)
$104E3: ??            .byte (no data)
$104E4: ??            .byte (no data)
$104E5: ??            .byte (no data)
$104E6: ??            .byte (no data)
$104E7: ??            .byte (no data)
$104E8: ??            .byte (no data)
$104E9: ??            .byte (no data)
$104EA: ??            .byte (no data)
$104EB: ??            .byte (no data)
$104EC: ??            .byte (no data)
$104ED: ??            .byte (no data)
$104EE: ??            .byte (no data)
$104EF: ??            .byte (no data)
$104F0: ??            .byte (no data)
$104F1: ??            .byte (no data)
$104F2: ??            .byte (no data)
$104F3: ??            .byte (no data)
$104F4: ??            .byte (no data)
$104F5: ??            .byte (no data)
$104F6: ??            .byte (no data)
$104F7: ??            .byte (no data)
$104F8: ??            .byte (no data)
$104F9: ??            .byte (no data)
$104FA: ??            .byte (no data)
$104FB: ??            .byte (no data)
$104FC: ??            .byte (no data)
$104FD: ??            .byte (no data)
$104FE: ??            .byte (no data)
$104FF: ??            .byte (no data)
$10500: ??            .byte (no data)
$10501: ??            .byte (no data)
$10502: ??            .byte (no data)
$10503: ??            .byte (no data)
$10504: ??            .byte (no data)
$10505: ??            .byte (no data)
$10506: ??            .byte (no data)
$10507: ??            .byte (no data)
$10508: ??            .byte (no data)
$10509: ??            .byte (no data)
$1050A: ??            .byte (no data)
$1050B: ??            .byte (no data)
$1050C: ??            .byte (no data)
$1050D: ??            .byte (no data)
$1050E: ??            .byte (no data)
$1050F: ??            .byte (no data)
$10510: ??            .byte (no data)
$10511: ??            .byte (no data)
$10512: ??            .byte (no data)
$10513: ??            .byte (no data)
$10514: ??            .byte (no data)
$10515: ??            .byte (no data)
$10516: ??            .byte (no data)
$10517: ??            .byte (no data)
$10518: ??            .byte (no data)
$10519: ??            .byte (no data)
$1051A: ??            .byte (no data)
$1051B: ??            .byte (no data)
$1051C: ??            .byte (no data)
$1051D: ??            .byte (no data)
$1051E: ??            .byte (no data)
$1051F: ??            .byte (no data)
$10520: ??            .byte (no data)
$10521: ??            .byte (no data)
$10522: ??            .byte (no data)
$10523: ??            .byte (no data)
$10524: ??            .byte (no data)
$10525: ??            .byte (no data)
$10526: ??            .byte (no data)
$10527: ??            .byte (no data)
$10528: ??            .byte (no data)
$10529: ??            .byte (no data)
$1052A: ??            .byte (no data)
$1052B: ??            .byte (no data)
$1052C: ??            .byte (no data)
$1052D: ??            .byte (no data)
$1052E: ??            .byte (no data)
$1052F: ??            .byte (no data)
$10530: ??            .byte (no data)
$10531: ??            .byte (no data)
$10532: ??            .byte (no data)
$10533: ??            .byte (no data)
$10534: ??            .byte (no data)
$10535: ??            .byte (no data)
$10536: ??            .byte (no data)
$10537: ??            .byte (no data)
$10538: ??            .byte (no data)
$10539: ??            .byte (no data)
$1053A: ??            .byte (no data)
$1053B: ??            .byte (no data)
$1053C: ??            .byte (no data)
$1053D: ??            .byte (no data)
$1053E: ??            .byte (no data)
$1053F: ??            .byte (no data)
$10540: ??            .byte (no data)
$10541: ??            .byte (no data)
$10542: ??            .byte (no data)
$10543: ??            .byte (no data)
$10544: ??            .byte (no data)
$10545: ??            .byte (no data)
$10546: ??            .byte (no data)
$10547: ??            .byte (no data)
$10548: ??            .byte (no data)
$10549: ??            .byte (no data)
$1054A: ??            .byte (no data)
$1054B: ??            .byte (no data)
$1054C: ??            .byte (no data)
$1054D: ??            .byte (no data)
$1054E: ??            .byte (no data)
$1054F: ??            .byte (no data)
$10550: ??            .byte (no data)
$10551: ??            .byte (no data)
$10552: ??            .byte (no data)
$10553: ??            .byte (no data)
$10554: ??            .byte (no data)
$10555: ??            .byte (no data)
$10556: ??            .byte (no data)
$10557: ??            .byte (no data)
$10558: ??            .byte (no data)
$10559: ??            .byte (no data)
$1055A: ??            .byte (no data)
$1055B: ??            .byte (no data)
$1055C: ??            .byte (no data)
$1055D: ??            .byte (no data)
$1055E: ??            .byte (no data)
$1055F: ??            .byte (no data)
$10560: ??            .byte (no data)
$10561: ??            .byte (no data)
$10562: ??            .byte (no data)
$10563: ??            .byte (no data)
$10564: ??            .byte (no data)
$10565: ??            .byte (no data)
$10566: ??            .byte (no data)
$10567: ??            .byte (no data)
$10568: ??            .byte (no data)
$10569: ??            .byte (no data)
$1056A: ??            .byte (no data)
$1056B: ??            .byte (no data)
$1056C: ??            .byte (no data)
$1056D: ??            .byte (no data)
$1056E: ??            .byte (no data)
$1056F: ??            .byte (no data)
$10570: ??            .byte (no data)
$10571: ??            .byte (no data)
$10572: ??            .byte (no data)
$10573: ??            .byte (no data)
$10574: ??            .byte (no data)
$10575: ??            .byte (no data)
$10576: ??            .byte (no data)
$10577: ??            .byte (no data)
$10578: ??            .byte (no data)
$10579: ??            .byte (no data)
$1057A: ??            .byte (no data)
$1057B: ??            .byte (no data)
$1057C: ??            .byte (no data)
$1057D: ??            .byte (no data)
$1057E: ??            .byte (no data)
$1057F: ??            .byte (no data)
$10580: ??            .byte (no data)
$10581: ??            .byte (no data)
$10582: ??            .byte (no data)
$10583: ??            .byte (no data)
$10584: ??            .byte (no data)
$10585: ??            .byte (no data)
$10586: ??            .byte (no data)
$10587: ??            .byte (no data)
$10588: ??            .byte (no data)
$10589: ??            .byte (no data)
$1058A: ??            .byte (no data)
$1058B: ??            .byte (no data)
$1058C: ??            .byte (no data)
$1058D: ??            .byte (no data)
$1058E: ??            .byte (no data)
$1058F: ??            .byte (no data)
$10590: ??            .byte (no data)
$10591: ??            .byte (no data)
$10592: ??            .byte (no data)
$10593: ??            .byte (no data)
$10594: ??            .byte (no data)
$10595: ??            .byte (no data)
$10596: ??            .byte (no data)
$10597: ??            .byte (no data)
$10598: ??            .byte (no data)
$10599: ??            .byte (no data)
$1059A: ??            .byte (no data)
$1059B: ??            .byte (no data)
$1059C: ??            .byte (no data)
$1059D: ??            .byte (no data)
$1059E: ??            .byte (no data)
$1059F: ??            .byte (no data)
$105A0: ??            .byte (no data)
$105A1: ??            .byte (no data)
$105A2: ??            .byte (no data)
$105A3: ??            .byte (no data)
$105A4: ??            .byte (no data)
$105A5: ??            .byte (no data)
$105A6: ??            .byte (no data)
$105A7: ??            .byte (no data)
$105A8: ??            .byte (no data)
$105A9: ??            .byte (no data)
$105AA: ??            .byte (no data)
$105AB: ??            .byte (no data)
$105AC: ??            .byte (no data)
$105AD: ??            .byte (no data)
$105AE: ??            .byte (no data)
$105AF: ??            .byte (no data)
$105B0: ??            .byte (no data)
$105B1: ??            .byte (no data)
$105B2: ??            .byte (no data)
$105B3: ??            .byte (no data)
$105B4: ??            .byte (no data)
$105B5: ??            .byte (no data)
$105B6: ??            .byte (no data)
$105B7: ??            .byte (no data)
$105B8: ??            .byte (no data)
$105B9: ??            .byte (no data)
$105BA: ??            .byte (no data)
$105BB: ??            .byte (no data)
$105BC: ??            .byte (no data)
$105BD: ??            .byte (no data)
$105BE: ??            .byte (no data)
$105BF: ??            .byte (no data)
$105C0: ??            .byte (no data)
$105C1: ??            .byte (no data)
$105C2: ??            .byte (no data)
$105C3: ??            .byte (no data)
$105C4: ??            .byte (no data)
$105C5: ??            .byte (no data)
$105C6: ??            .byte (no data)
$105C7: ??            .byte (no data)
$105C8: ??            .byte (no data)
$105C9: ??            .byte (no data)
$105CA: ??            .byte (no data)
$105CB: ??            .byte (no data)
$105CC: ??            .byte (no data)
$105CD: ??            .byte (no data)
$105CE: ??            .byte (no data)
$105CF: ??            .byte (no data)
$105D0: ??            .byte (no data)
$105D1: ??            .byte (no data)
$105D2: ??            .byte (no data)
$105D3: ??            .byte (no data)
$105D4: ??            .byte (no data)
$105D5: ??            .byte (no data)
$105D6: ??            .byte (no data)
$105D7: ??            .byte (no data)
$105D8: ??            .byte (no data)
$105D9: ??            .byte (no data)
$105DA: ??            .byte (no data)
$105DB: ??            .byte (no data)
$105DC: ??            .byte (no data)
$105DD: ??            .byte (no data)
$105DE: ??            .byte (no data)
$105DF: ??            .byte (no data)
$105E0: ??            .byte (no data)
$105E1: ??            .byte (no data)
$105E2: ??            .byte (no data)
$105E3: ??            .byte (no data)
$105E4: ??            .byte (no data)
$105E5: ??            .byte (no data)
$105E6: ??            .byte (no data)
$105E7: ??            .byte (no data)
$105E8: ??            .byte (no data)
$105E9: ??            .byte (no data)
$105EA: ??            .byte (no data)
$105EB: ??            .byte (no data)
$105EC: ??            .byte (no data)
$105ED: ??            .byte (no data)
$105EE: ??            .byte (no data)
$105EF: ??            .byte (no data)
$105F0: ??            .byte (no data)
$105F1: ??            .byte (no data)
$105F2: ??            .byte (no data)
$105F3: ??            .byte (no data)
$105F4: ??            .byte (no data)
$105F5: ??            .byte (no data)
$105F6: ??            .byte (no data)
$105F7: ??            .byte (no data)
$105F8: ??            .byte (no data)
$105F9: ??            .byte (no data)
$105FA: ??            .byte (no data)
$105FB: ??            .byte (no data)
$105FC: ??            .byte (no data)
$105FD: ??            .byte (no data)
$105FE: ??            .byte (no data)
$105FF: ??            .byte (no data)
$10600: ??            .byte (no data)
$10601: ??            .byte (no data)
$10602: ??            .byte (no data)
$10603: ??            .byte (no data)
$10604: ??            .byte (no data)
$10605: ??            .byte (no data)
$10606: ??            .byte (no data)
$10607: ??            .byte (no data)
$10608: ??            .byte (no data)
$10609: ??            .byte (no data)
$1060A: ??            .byte (no data)
$1060B: ??            .byte (no data)
$1060C: ??            .byte (no data)
$1060D: ??            .byte (no data)
$1060E: ??            .byte (no data)
$1060F: ??            .byte (no data)
$10610: ??            .byte (no data)
$10611: ??            .byte (no data)
$10612: ??            .byte (no data)
$10613: ??            .byte (no data)
$10614: ??            .byte (no data)
$10615: ??            .byte (no data)
$10616: ??            .byte (no data)
$10617: ??            .byte (no data)
$10618: ??            .byte (no data)
$10619: ??            .byte (no data)
$1061A: ??            .byte (no data)
$1061B: ??            .byte (no data)
$1061C: ??            .byte (no data)
$1061D: ??            .byte (no data)
$1061E: ??            .byte (no data)
$1061F: ??            .byte (no data)
$10620: ??            .byte (no data)
$10621: ??            .byte (no data)
$10622: ??            .byte (no data)
$10623: ??            .byte (no data)
$10624: ??            .byte (no data)
$10625: ??            .byte (no data)
$10626: ??            .byte (no data)
$10627: ??            .byte (no data)
$10628: ??            .byte (no data)
$10629: ??            .byte (no data)
$1062A: ??            .byte (no data)
$1062B: ??            .byte (no data)
$1062C: ??            .byte (no data)
$1062D: ??            .byte (no data)
$1062E: ??            .byte (no data)
$1062F: ??            .byte (no data)
$10630: ??            .byte (no data)
$10631: ??            .byte (no data)
$10632: ??            .byte (no data)
$10633: ??            .byte (no data)
$10634: ??            .byte (no data)
$10635: ??            .byte (no data)
$10636: ??            .byte (no data)
$10637: ??            .byte (no data)
$10638: ??            .byte (no data)
$10639: ??            .byte (no data)
$1063A: ??            .byte (no data)
$1063B: ??            .byte (no data)
$1063C: ??            .byte (no data)
$1063D: ??            .byte (no data)
$1063E: ??            .byte (no data)
$1063F: ??            .byte (no data)
$10640: ??            .byte (no data)
$10641: ??            .byte (no data)
$10642: ??            .byte (no data)
$10643: ??            .byte (no data)
$10644: ??            .byte (no data)
$10645: ??            .byte (no data)
$10646: ??            .byte (no data)
$10647: ??            .byte (no data)
$10648: ??            .byte (no data)
$10649: ??            .byte (no data)
$1064A: ??            .byte (no data)
$1064B: ??            .byte (no data)
$1064C: ??            .byte (no data)
$1064D: ??            .byte (no data)
$1064E: ??            .byte (no data)
$1064F: ??            .byte (no data)
$10650: ??            .byte (no data)
$10651: ??            .byte (no data)
$10652: ??            .byte (no data)
$10653: ??            .byte (no data)
$10654: ??            .byte (no data)
$10655: ??            .byte (no data)
$10656: ??            .byte (no data)
$10657: ??            .byte (no data)
$10658: ??            .byte (no data)
$10659: ??            .byte (no data)
$1065A: ??            .byte (no data)
$1065B: ??            .byte (no data)
$1065C: ??            .byte (no data)
$1065D: ??            .byte (no data)
$1065E: ??            .byte (no data)
$1065F: ??            .byte (no data)
$10660: ??            .byte (no data)
$10661: ??            .byte (no data)
$10662: ??            .byte (no data)
$10663: ??            .byte (no data)
$10664: ??            .byte (no data)
$10665: ??            .byte (no data)
$10666: ??            .byte (no data)
$10667: ??            .byte (no data)
$10668: ??            .byte (no data)
$10669: ??            .byte (no data)
$1066A: ??            .byte (no data)
$1066B: ??            .byte (no data)
$1066C: ??            .byte (no data)
$1066D: ??            .byte (no data)
$1066E: ??            .byte (no data)
$1066F: ??            .byte (no data)
$10670: ??            .byte (no data)
$10671: ??            .byte (no data)
$10672: ??            .byte (no data)
$10673: ??            .byte (no data)
$10674: ??            .byte (no data)
$10675: ??            .byte (no data)
$10676: ??            .byte (no data)
$10677: ??            .byte (no data)
$10678: ??            .byte (no data)
$10679: ??            .byte (no data)
$1067A: ??            .byte (no data)
$1067B: ??            .byte (no data)
$1067C: ??            .byte (no data)
$1067D: ??            .byte (no data)
$1067E: ??            .byte (no data)
$1067F: ??            .byte (no data)
$10680: ??            .byte (no data)
$10681: ??            .byte (no data)
$10682: ??            .byte (no data)
$10683: ??            .byte (no data)
$10684: ??            .byte (no data)
$10685: ??            .byte (no data)
$10686: ??            .byte (no data)
$10687: ??            .byte (no data)
$10688: ??            .byte (no data)
$10689: ??            .byte (no data)
$1068A: ??            .byte (no data)
$1068B: ??            .byte (no data)
$1068C: ??            .byte (no data)
$1068D: ??            .byte (no data)
$1068E: ??            .byte (no data)
$1068F: ??            .byte (no data)
$10690: ??            .byte (no data)
$10691: ??            .byte (no data)
$10692: ??            .byte (no data)
$10693: ??            .byte (no data)
$10694: ??            .byte (no data)
$10695: ??            .byte (no data)
$10696: ??            .byte (no data)
$10697: ??            .byte (no data)
$10698: ??            .byte (no data)
$10699: ??            .byte (no data)
$1069A: ??            .byte (no data)
$1069B: ??            .byte (no data)
$1069C: ??            .byte (no data)
$1069D: ??            .byte (no data)
$1069E: ??            .byte (no data)
$1069F: ??            .byte (no data)
$106A0: ??            .byte (no data)
$106A1: ??            .byte (no data)
$106A2: ??            .byte (no data)
$106A3: ??            .byte (no data)
$106A4: ??            .byte (no data)
$106A5: ??            .byte (no data)
$106A6: ??            .byte (no data)
$106A7: ??            .byte (no data)
$106A8: ??            .byte (no data)
$106A9: ??            .byte (no data)
$106AA: ??            .byte (no data)
$106AB: ??            .byte (no data)
$106AC: ??            .byte (no data)
$106AD: ??            .byte (no data)
$106AE: ??            .byte (no data)
$106AF: ??            .byte (no data)
$106B0: ??            .byte (no data)
$106B1: ??            .byte (no data)
$106B2: ??            .byte (no data)
$106B3: ??            .byte (no data)
$106B4: ??            .byte (no data)
$106B5: ??            .byte (no data)
$106B6: ??            .byte (no data)
$106B7: ??            .byte (no data)
$106B8: ??            .byte (no data)
$106B9: ??            .byte (no data)
$106BA: ??            .byte (no data)
$106BB: ??            .byte (no data)
$106BC: ??            .byte (no data)
$106BD: ??            .byte (no data)
$106BE: ??            .byte (no data)
$106BF: ??            .byte (no data)
$106C0: ??            .byte (no data)
$106C1: ??            .byte (no data)
$106C2: ??            .byte (no data)
$106C3: ??            .byte (no data)
$106C4: ??            .byte (no data)
$106C5: ??            .byte (no data)
$106C6: ??            .byte (no data)
$106C7: ??            .byte (no data)
$106C8: ??            .byte (no data)
$106C9: ??            .byte (no data)
$106CA: ??            .byte (no data)
$106CB: ??            .byte (no data)
$106CC: ??            .byte (no data)
$106CD: ??            .byte (no data)
$106CE: ??            .byte (no data)
$106CF: ??            .byte (no data)
$106D0: ??            .byte (no data)
$106D1: ??            .byte (no data)
$106D2: ??            .byte (no data)
$106D3: ??            .byte (no data)
$106D4: ??            .byte (no data)
$106D5: ??            .byte (no data)
$106D6: ??            .byte (no data)
$106D7: ??            .byte (no data)
$106D8: ??            .byte (no data)
$106D9: ??            .byte (no data)
$106DA: ??            .byte (no data)
$106DB: ??            .byte (no data)
$106DC: ??            .byte (no data)
$106DD: ??            .byte (no data)
$106DE: ??            .byte (no data)
$106DF: ??            .byte (no data)
$106E0: ??            .byte (no data)
$106E1: ??            .byte (no data)
$106E2: ??            .byte (no data)
$106E3: ??            .byte (no data)
$106E4: ??            .byte (no data)
$106E5: ??            .byte (no data)
$106E6: ??            .byte (no data)
$106E7: ??            .byte (no data)
$106E8: ??            .byte (no data)
$106E9: ??            .byte (no data)
$106EA: ??            .byte (no data)
$106EB: ??            .byte (no data)
$106EC: ??            .byte (no data)
$106ED: ??            .byte (no data)
$106EE: ??            .byte (no data)
$106EF: ??            .byte (no data)
$106F0: ??            .byte (no data)
$106F1: ??            .byte (no data)
$106F2: ??            .byte (no data)
$106F3: ??            .byte (no data)
$106F4: ??            .byte (no data)
$106F5: ??            .byte (no data)
$106F6: ??            .byte (no data)
$106F7: ??            .byte (no data)
$106F8: ??            .byte (no data)
$106F9: ??            .byte (no data)
$106FA: ??            .byte (no data)
$106FB: ??            .byte (no data)
$106FC: ??            .byte (no data)
$106FD: ??            .byte (no data)
$106FE: ??            .byte (no data)
$106FF: ??            .byte (no data)
$10700: ??            .byte (no data)
$10701: ??            .byte (no data)
$10702: ??            .byte (no data)
$10703: ??            .byte (no data)
$10704: ??            .byte (no data)
$10705: ??            .byte (no data)
$10706: ??            .byte (no data)
$10707: ??            .byte (no data)
$10708: ??            .byte (no data)
$10709: ??            .byte (no data)
$1070A: ??            .byte (no data)
$1070B: ??            .byte (no data)
$1070C: ??            .byte (no data)
$1070D: ??            .byte (no data)
$1070E: ??            .byte (no data)
$1070F: ??            .byte (no data)
$10710: ??            .byte (no data)
$10711: ??            .byte (no data)
$10712: ??            .byte (no data)
$10713: ??            .byte (no data)
$10714: ??            .byte (no data)
$10715: ??            .byte (no data)
$10716: ??            .byte (no data)
$10717: ??            .byte (no data)
$10718: ??            .byte (no data)
$10719: ??            .byte (no data)
$1071A: ??            .byte (no data)
$1071B: ??            .byte (no data)
$1071C: ??            .byte (no data)
$1071D: ??            .byte (no data)
$1071E: ??            .byte (no data)
$1071F: ??            .byte (no data)
$10720: ??            .byte (no data)
$10721: ??            .byte (no data)
$10722: ??            .byte (no data)
$10723: ??            .byte (no data)
$10724: ??            .byte (no data)
$10725: ??            .byte (no data)
$10726: ??            .byte (no data)
$10727: ??            .byte (no data)
$10728: ??            .byte (no data)
$10729: ??            .byte (no data)
$1072A: ??            .byte (no data)
$1072B: ??            .byte (no data)
$1072C: ??            .byte (no data)
$1072D: ??            .byte (no data)
$1072E: ??            .byte (no data)
$1072F: ??            .byte (no data)
$10730: ??            .byte (no data)
$10731: ??            .byte (no data)
$10732: ??            .byte (no data)
$10733: ??            .byte (no data)
$10734: ??            .byte (no data)
$10735: ??            .byte (no data)
$10736: ??            .byte (no data)
$10737: ??            .byte (no data)
$10738: ??            .byte (no data)
$10739: ??            .byte (no data)
$1073A: ??            .byte (no data)
$1073B: ??            .byte (no data)
$1073C: ??            .byte (no data)
$1073D: ??            .byte (no data)
$1073E: ??            .byte (no data)
$1073F: ??            .byte (no data)
$10740: ??            .byte (no data)
$10741: ??            .byte (no data)
$10742: ??            .byte (no data)
$10743: ??            .byte (no data)
$10744: ??            .byte (no data)
$10745: ??            .byte (no data)
$10746: ??            .byte (no data)
$10747: ??            .byte (no data)
$10748: ??            .byte (no data)
$10749: ??            .byte (no data)
$1074A: ??            .byte (no data)
$1074B: ??            .byte (no data)
$1074C: ??            .byte (no data)
$1074D: ??            .byte (no data)
$1074E: ??            .byte (no data)
$1074F: ??            .byte (no data)
$10750: ??            .byte (no data)
$10751: ??            .byte (no data)
$10752: ??            .byte (no data)
$10753: ??            .byte (no data)
$10754: ??            .byte (no data)
$10755: ??            .byte (no data)
$10756: ??            .byte (no data)
$10757: ??            .byte (no data)
$10758: ??            .byte (no data)
$10759: ??            .byte (no data)
$1075A: ??            .byte (no data)
$1075B: ??            .byte (no data)
$1075C: ??            .byte (no data)
$1075D: ??            .byte (no data)
$1075E: ??            .byte (no data)
$1075F: ??            .byte (no data)
$10760: ??            .byte (no data)
$10761: ??            .byte (no data)
$10762: ??            .byte (no data)
$10763: ??            .byte (no data)
$10764: ??            .byte (no data)
$10765: ??            .byte (no data)
$10766: ??            .byte (no data)
$10767: ??            .byte (no data)
$10768: ??            .byte (no data)
$10769: ??            .byte (no data)
$1076A: ??            .byte (no data)
$1076B: ??            .byte (no data)
$1076C: ??            .byte (no data)
$1076D: ??            .byte (no data)
$1076E: ??            .byte (no data)
$1076F: ??            .byte (no data)
$10770: ??            .byte (no data)
$10771: ??            .byte (no data)
$10772: ??            .byte (no data)
$10773: ??            .byte (no data)
$10774: ??            .byte (no data)
$10775: ??            .byte (no data)
$10776: ??            .byte (no data)
$10777: ??            .byte (no data)
$10778: ??            .byte (no data)
$10779: ??            .byte (no data)
$1077A: ??            .byte (no data)
$1077B: ??            .byte (no data)
$1077C: ??            .byte (no data)
$1077D: ??            .byte (no data)
$1077E: ??            .byte (no data)
$1077F: ??            .byte (no data)
$10780: ??            .byte (no data)
$10781: ??            .byte (no data)
$10782: ??            .byte (no data)
$10783: ??            .byte (no data)
$10784: ??            .byte (no data)
$10785: ??            .byte (no data)
$10786: ??            .byte (no data)
$10787: ??            .byte (no data)
$10788: ??            .byte (no data)
$10789: ??            .byte (no data)
$1078A: ??            .byte (no data)
$1078B: ??            .byte (no data)
$1078C: ??            .byte (no data)
$1078D: ??            .byte (no data)
$1078E: ??            .byte (no data)
$1078F: ??            .byte (no data)
$10790: ??            .byte (no data)
$10791: ??            .byte (no data)
$10792: ??            .byte (no data)
$10793: ??            .byte (no data)
$10794: ??            .byte (no data)
$10795: ??            .byte (no data)
$10796: ??            .byte (no data)
$10797: ??            .byte (no data)
$10798: ??            .byte (no data)
$10799: ??            .byte (no data)
$1079A: ??            .byte (no data)
$1079B: ??            .byte (no data)
$1079C: ??            .byte (no data)
$1079D: ??            .byte (no data)
$1079E: ??            .byte (no data)
$1079F: ??            .byte (no data)
$107A0: ??            .byte (no data)
$107A1: ??            .byte (no data)
$107A2: ??            .byte (no data)
$107A3: ??            .byte (no data)
$107A4: ??            .byte (no data)
$107A5: ??            .byte (no data)
$107A6: ??            .byte (no data)
$107A7: ??            .byte (no data)
$107A8: ??            .byte (no data)
$107A9: ??            .byte (no data)
$107AA: ??            .byte (no data)
$107AB: ??            .byte (no data)
$107AC: ??            .byte (no data)
$107AD: ??            .byte (no data)
$107AE: ??            .byte (no data)
$107AF: ??            .byte (no data)
$107B0: ??            .byte (no data)
$107B1: ??            .byte (no data)
$107B2: ??            .byte (no data)
$107B3: ??            .byte (no data)
$107B4: ??            .byte (no data)
$107B5: ??            .byte (no data)
$107B6: ??            .byte (no data)
$107B7: ??            .byte (no data)
$107B8: ??            .byte (no data)
$107B9: ??            .byte (no data)
$107BA: ??            .byte (no data)
$107BB: ??            .byte (no data)
$107BC: ??            .byte (no data)
$107BD: ??            .byte (no data)
$107BE: ??            .byte (no data)
$107BF: ??            .byte (no data)
$107C0: ??            .byte (no data)
$107C1: ??            .byte (no data)
$107C2: ??            .byte (no data)
$107C3: ??            .byte (no data)
$107C4: ??            .byte (no data)
$107C5: ??            .byte (no data)
$107C6: ??            .byte (no data)
$107C7: ??            .byte (no data)
$107C8: ??            .byte (no data)
$107C9: ??            .byte (no data)
$107CA: ??            .byte (no data)
$107CB: ??            .byte (no data)
$107CC: ??            .byte (no data)
$107CD: ??            .byte (no data)
$107CE: ??            .byte (no data)
$107CF: ??            .byte (no data)
$107D0: ??            .byte (no data)
$107D1: ??            .byte (no data)
$107D2: ??            .byte (no data)
$107D3: ??            .byte (no data)
$107D4: ??            .byte (no data)
$107D5: ??            .byte (no data)
$107D6: ??            .byte (no data)
$107D7: ??            .byte (no data)
$107D8: ??            .byte (no data)
$107D9: ??            .byte (no data)
$107DA: ??            .byte (no data)
$107DB: ??            .byte (no data)
$107DC: ??            .byte (no data)
$107DD: ??            .byte (no data)
$107DE: ??            .byte (no data)
$107DF: ??            .byte (no data)
$107E0: ??            .byte (no data)
$107E1: ??            .byte (no data)
$107E2: ??            .byte (no data)
$107E3: ??            .byte (no data)
$107E4: ??            .byte (no data)
$107E5: ??            .byte (no data)
$107E6: ??            .byte (no data)
$107E7: ??            .byte (no data)
$107E8: ??            .byte (no data)
$107E9: ??            .byte (no data)
$107EA: ??            .byte (no data)
$107EB: ??            .byte (no data)
$107EC: ??            .byte (no data)
$107ED: ??            .byte (no data)
$107EE: ??            .byte (no data)
$107EF: ??            .byte (no data)
$107F0: ??            .byte (no data)
$107F1: ??            .byte (no data)
$107F2: ??            .byte (no data)
$107F3: ??            .byte (no data)
$107F4: ??            .byte (no data)
$107F5: ??            .byte (no data)
$107F6: ??            .byte (no data)
$107F7: ??            .byte (no data)
$107F8: ??            .byte (no data)
$107F9: ??            .byte (no data)
$107FA: ??            .byte (no data)
$107FB: ??            .byte (no data)
$107FC: ??            .byte (no data)
$107FD: ??            .byte (no data)
$107FE: ??            .byte (no data)
$107FF: ??            .byte (no data)
$10800: ??            .byte (no data)
$10801: ??            .byte (no data)
$10802: ??            .byte (no data)
$10803: ??            .byte (no data)
$10804: ??            .byte (no data)
$10805: ??            .byte (no data)
$10806: ??            .byte (no data)
$10807: ??            .byte (no data)
$10808: ??            .byte (no data)
$10809: ??            .byte (no data)
$1080A: ??            .byte (no data)
$1080B: ??            .byte (no data)
$1080C: ??            .byte (no data)
$1080D: ??            .byte (no data)
$1080E: ??            .byte (no data)
$1080F: ??            .byte (no data)
$10810: ??            .byte (no data)
$10811: ??            .byte (no data)
$10812: ??            .byte (no data)
$10813: ??            .byte (no data)
$10814: ??            .byte (no data)
$10815: ??            .byte (no data)
$10816: ??            .byte (no data)
$10817: ??            .byte (no data)
$10818: ??            .byte (no data)
$10819: ??            .byte (no data)
$1081A: ??            .byte (no data)
$1081B: ??            .byte (no data)
$1081C: ??            .byte (no data)
$1081D: ??            .byte (no data)
$1081E: ??            .byte (no data)
$1081F: ??            .byte (no data)
$10820: ??            .byte (no data)
$10821: ??            .byte (no data)
$10822: ??            .byte (no data)
$10823: ??            .byte (no data)
$10824: ??            .byte (no data)
$10825: ??            .byte (no data)
$10826: ??            .byte (no data)
$10827: ??            .byte (no data)
$10828: ??            .byte (no data)
$10829: ??            .byte (no data)
$1082A: ??            .byte (no data)
$1082B: ??            .byte (no data)
$1082C: ??            .byte (no data)
$1082D: ??            .byte (no data)
$1082E: ??            .byte (no data)
$1082F: ??            .byte (no data)
$10830: ??            .byte (no data)
$10831: ??            .byte (no data)
$10832: ??            .byte (no data)
$10833: ??            .byte (no data)
$10834: ??            .byte (no data)
$10835: ??            .byte (no data)
$10836: ??            .byte (no data)
$10837: ??            .byte (no data)
$10838: ??            .byte (no data)
$10839: ??            .byte (no data)
$1083A: ??            .byte (no data)
$1083B: ??            .byte (no data)
$1083C: ??            .byte (no data)
$1083D: ??            .byte (no data)
$1083E: ??            .byte (no data)
$1083F: ??            .byte (no data)
$10840: ??            .byte (no data)
$10841: ??            .byte (no data)
$10842: ??            .byte (no data)
$10843: ??            .byte (no data)
$10844: ??            .byte (no data)
$10845: ??            .byte (no data)
$10846: ??            .byte (no data)
$10847: ??            .byte (no data)
$10848: ??            .byte (no data)
$10849: ??            .byte (no data)
$1084A: ??            .byte (no data)
$1084B: ??            .byte (no data)
$1084C: ??            .byte (no data)
$1084D: ??            .byte (no data)
$1084E: ??            .byte (no data)
$1084F: ??            .byte (no data)
$10850: ??            .byte (no data)
$10851: ??            .byte (no data)
$10852: ??            .byte (no data)
$10853: ??            .byte (no data)
$10854: ??            .byte (no data)
$10855: ??            .byte (no data)
$10856: ??            .byte (no data)
$10857: ??            .byte (no data)
$10858: ??            .byte (no data)
$10859: ??            .byte (no data)
$1085A: ??            .byte (no data)
$1085B: ??            .byte (no data)
$1085C: ??            .byte (no data)
$1085D: ??            .byte (no data)
$1085E: ??            .byte (no data)
$1085F: ??            .byte (no data)
$10860: ??            .byte (no data)
$10861: ??            .byte (no data)
$10862: ??            .byte (no data)
$10863: ??            .byte (no data)
$10864: ??            .byte (no data)
$10865: ??            .byte (no data)
$10866: ??            .byte (no data)
$10867: ??            .byte (no data)
$10868: ??            .byte (no data)
$10869: ??            .byte (no data)
$1086A: ??            .byte (no data)
$1086B: ??            .byte (no data)
$1086C: ??            .byte (no data)
$1086D: ??            .byte (no data)
$1086E: ??            .byte (no data)
$1086F: ??            .byte (no data)
$10870: ??            .byte (no data)
$10871: ??            .byte (no data)
$10872: ??            .byte (no data)
$10873: ??            .byte (no data)
$10874: ??            .byte (no data)
$10875: ??            .byte (no data)
$10876: ??            .byte (no data)
$10877: ??            .byte (no data)
$10878: ??            .byte (no data)
$10879: ??            .byte (no data)
$1087A: ??            .byte (no data)
$1087B: ??            .byte (no data)
$1087C: ??            .byte (no data)
$1087D: ??            .byte (no data)
$1087E: ??            .byte (no data)
$1087F: ??            .byte (no data)
$10880: ??            .byte (no data)
$10881: ??            .byte (no data)
$10882: ??            .byte (no data)
$10883: ??            .byte (no data)
$10884: ??            .byte (no data)
$10885: ??            .byte (no data)
$10886: ??            .byte (no data)
$10887: ??            .byte (no data)
$10888: ??            .byte (no data)
$10889: ??            .byte (no data)
$1088A: ??            .byte (no data)
$1088B: ??            .byte (no data)
$1088C: ??            .byte (no data)
$1088D: ??            .byte (no data)
$1088E: ??            .byte (no data)
$1088F: ??            .byte (no data)
$10890: ??            .byte (no data)
$10891: ??            .byte (no data)
$10892: ??            .byte (no data)
$10893: ??            .byte (no data)
$10894: ??            .byte (no data)
$10895: ??            .byte (no data)
$10896: ??            .byte (no data)
$10897: ??            .byte (no data)
$10898: ??            .byte (no data)
$10899: ??            .byte (no data)
$1089A: ??            .byte (no data)
$1089B: ??            .byte (no data)
$1089C: ??            .byte (no data)
$1089D: ??            .byte (no data)
$1089E: ??            .byte (no data)
$1089F: ??            .byte (no data)
$108A0: ??            .byte (no data)
$108A1: ??            .byte (no data)
$108A2: ??            .byte (no data)
$108A3: ??            .byte (no data)
$108A4: ??            .byte (no data)
$108A5: ??            .byte (no data)
$108A6: ??            .byte (no data)
$108A7: ??            .byte (no data)
$108A8: ??            .byte (no data)
$108A9: ??            .byte (no data)
$108AA: ??            .byte (no data)
$108AB: ??            .byte (no data)
$108AC: ??            .byte (no data)
$108AD: ??            .byte (no data)
$108AE: ??            .byte (no data)
$108AF: ??            .byte (no data)
$108B0: ??            .byte (no data)
$108B1: ??            .byte (no data)
$108B2: ??            .byte (no data)
$108B3: ??            .byte (no data)
$108B4: ??            .byte (no data)
$108B5: ??            .byte (no data)
$108B6: ??            .byte (no data)
$108B7: ??            .byte (no data)
$108B8: ??            .byte (no data)
$108B9: ??            .byte (no data)
$108BA: ??            .byte (no data)
$108BB: ??            .byte (no data)
$108BC: ??            .byte (no data)
$108BD: ??            .byte (no data)
$108BE: ??            .byte (no data)
$108BF: ??            .byte (no data)
$108C0: ??            .byte (no data)
$108C1: ??            .byte (no data)
$108C2: ??            .byte (no data)
$108C3: ??            .byte (no data)
$108C4: ??            .byte (no data)
$108C5: ??            .byte (no data)
$108C6: ??            .byte (no data)
$108C7: ??            .byte (no data)
$108C8: ??            .byte (no data)
$108C9: ??            .byte (no data)
$108CA: ??            .byte (no data)
$108CB: ??            .byte (no data)
$108CC: ??            .byte (no data)
$108CD: ??            .byte (no data)
$108CE: ??            .byte (no data)
$108CF: ??            .byte (no data)
$108D0: ??            .byte (no data)
$108D1: ??            .byte (no data)
$108D2: ??            .byte (no data)
$108D3: ??            .byte (no data)
$108D4: ??            .byte (no data)
$108D5: ??            .byte (no data)
$108D6: ??            .byte (no data)
$108D7: ??            .byte (no data)
$108D8: ??            .byte (no data)
$108D9: ??            .byte (no data)
$108DA: ??            .byte (no data)
$108DB: ??            .byte (no data)
$108DC: ??            .byte (no data)
$108DD: ??            .byte (no data)
$108DE: ??            .byte (no data)
$108DF: ??            .byte (no data)
$108E0: ??            .byte (no data)
$108E1: ??            .byte (no data)
$108E2: ??            .byte (no data)
$108E3: ??            .byte (no data)
$108E4: ??            .byte (no data)
$108E5: ??            .byte (no data)
$108E6: ??            .byte (no data)
$108E7: ??            .byte (no data)
$108E8: ??            .byte (no data)
$108E9: ??            .byte (no data)
$108EA: ??            .byte (no data)
$108EB: ??            .byte (no data)
$108EC: ??            .byte (no data)
$108ED: ??            .byte (no data)
$108EE: ??            .byte (no data)
$108EF: ??            .byte (no data)
$108F0: ??            .byte (no data)
$108F1: ??            .byte (no data)
$108F2: ??            .byte (no data)
$108F3: ??            .byte (no data)
$108F4: ??            .byte (no data)
$108F5: ??            .byte (no data)
$108F6: ??            .byte (no data)
$108F7: ??            .byte (no data)
$108F8: ??            .byte (no data)
$108F9: ??            .byte (no data)
$108FA: ??            .byte (no data)
$108FB: ??            .byte (no data)
$108FC: ??            .byte (no data)
$108FD: ??            .byte (no data)
$108FE: ??            .byte (no data)
$108FF: ??            .byte (no data)
$10900: ??            .byte (no data)
$10901: ??            .byte (no data)
$10902: ??            .byte (no data)
$10903: ??            .byte (no data)
$10904: ??            .byte (no data)
$10905: ??            .byte (no data)
$10906: ??            .byte (no data)
$10907: ??            .byte (no data)
$10908: ??            .byte (no data)
$10909: ??            .byte (no data)
$1090A: ??            .byte (no data)
$1090B: ??            .byte (no data)
$1090C: ??            .byte (no data)
$1090D: ??            .byte (no data)
$1090E: ??            .byte (no data)
$1090F: ??            .byte (no data)
$10910: ??            .byte (no data)
$10911: ??            .byte (no data)
$10912: ??            .byte (no data)
$10913: ??            .byte (no data)
$10914: ??            .byte (no data)
$10915: ??            .byte (no data)
$10916: ??            .byte (no data)
$10917: ??            .byte (no data)
$10918: ??            .byte (no data)
$10919: ??            .byte (no data)
$1091A: ??            .byte (no data)
$1091B: ??            .byte (no data)
$1091C: ??            .byte (no data)
$1091D: ??            .byte (no data)
$1091E: ??            .byte (no data)
$1091F: ??            .byte (no data)
$10920: ??            .byte (no data)
$10921: ??            .byte (no data)
$10922: ??            .byte (no data)
$10923: ??            .byte (no data)
$10924: ??            .byte (no data)
$10925: ??            .byte (no data)
$10926: ??            .byte (no data)
$10927: ??            .byte (no data)
$10928: ??            .byte (no data)
$10929: ??            .byte (no data)
$1092A: ??            .byte (no data)
$1092B: ??            .byte (no data)
$1092C: ??            .byte (no data)
$1092D: ??            .byte (no data)
$1092E: ??            .byte (no data)
$1092F: ??            .byte (no data)
$10930: ??            .byte (no data)
$10931: ??            .byte (no data)
$10932: ??            .byte (no data)
$10933: ??            .byte (no data)
$10934: ??            .byte (no data)
$10935: ??            .byte (no data)
$10936: ??            .byte (no data)
$10937: ??            .byte (no data)
$10938: ??            .byte (no data)
$10939: ??            .byte (no data)
$1093A: ??            .byte (no data)
$1093B: ??            .byte (no data)
$1093C: ??            .byte (no data)
$1093D: ??            .byte (no data)
$1093E: ??            .byte (no data)
$1093F: ??            .byte (no data)
$10940: ??            .byte (no data)
$10941: ??            .byte (no data)
$10942: ??            .byte (no data)
$10943: ??            .byte (no data)
$10944: ??            .byte (no data)
$10945: ??            .byte (no data)
$10946: ??            .byte (no data)
$10947: ??            .byte (no data)
$10948: ??            .byte (no data)
$10949: ??            .byte (no data)
$1094A: ??            .byte (no data)
$1094B: ??            .byte (no data)
$1094C: ??            .byte (no data)
$1094D: ??            .byte (no data)
$1094E: ??            .byte (no data)
$1094F: ??            .byte (no data)
$10950: ??            .byte (no data)
$10951: ??            .byte (no data)
$10952: ??            .byte (no data)
$10953: ??            .byte (no data)
$10954: ??            .byte (no data)
$10955: ??            .byte (no data)
$10956: ??            .byte (no data)
$10957: ??            .byte (no data)
$10958: ??            .byte (no data)
$10959: ??            .byte (no data)
$1095A: ??            .byte (no data)
$1095B: ??            .byte (no data)
$1095C: ??            .byte (no data)
$1095D: ??            .byte (no data)
$1095E: ??            .byte (no data)
$1095F: ??            .byte (no data)
$10960: ??            .byte (no data)
$10961: ??            .byte (no data)
$10962: ??            .byte (no data)
$10963: ??            .byte (no data)
$10964: ??            .byte (no data)
$10965: ??            .byte (no data)
$10966: ??            .byte (no data)
$10967: ??            .byte (no data)
$10968: ??            .byte (no data)
$10969: ??            .byte (no data)
$1096A: ??            .byte (no data)
$1096B: ??            .byte (no data)
$1096C: ??            .byte (no data)
$1096D: ??            .byte (no data)
$1096E: ??            .byte (no data)
$1096F: ??            .byte (no data)
$10970: ??            .byte (no data)
$10971: ??            .byte (no data)
$10972: ??            .byte (no data)
$10973: ??            .byte (no data)
$10974: ??            .byte (no data)
$10975: ??            .byte (no data)
$10976: ??            .byte (no data)
$10977: ??            .byte (no data)
$10978: ??            .byte (no data)
$10979: ??            .byte (no data)
$1097A: ??            .byte (no data)
$1097B: ??            .byte (no data)
$1097C: ??            .byte (no data)
$1097D: ??            .byte (no data)
$1097E: ??            .byte (no data)
$1097F: ??            .byte (no data)
$10980: ??            .byte (no data)
$10981: ??            .byte (no data)
$10982: ??            .byte (no data)
$10983: ??            .byte (no data)
$10984: ??            .byte (no data)
$10985: ??            .byte (no data)
$10986: ??            .byte (no data)
$10987: ??            .byte (no data)
$10988: ??            .byte (no data)
$10989: ??            .byte (no data)
$1098A: ??            .byte (no data)
$1098B: ??            .byte (no data)
$1098C: ??            .byte (no data)
$1098D: ??            .byte (no data)
$1098E: ??            .byte (no data)
$1098F: ??            .byte (no data)
$10990: ??            .byte (no data)
$10991: ??            .byte (no data)
$10992: ??            .byte (no data)
$10993: ??            .byte (no data)
$10994: ??            .byte (no data)
$10995: ??            .byte (no data)
$10996: ??            .byte (no data)
$10997: ??            .byte (no data)
$10998: ??            .byte (no data)
$10999: ??            .byte (no data)
$1099A: ??            .byte (no data)
$1099B: ??            .byte (no data)
$1099C: ??            .byte (no data)
$1099D: ??            .byte (no data)
$1099E: ??            .byte (no data)
$1099F: ??            .byte (no data)
$109A0: ??            .byte (no data)
$109A1: ??            .byte (no data)
$109A2: ??            .byte (no data)
$109A3: ??            .byte (no data)
$109A4: ??            .byte (no data)
$109A5: ??            .byte (no data)
$109A6: ??            .byte (no data)
$109A7: ??            .byte (no data)
$109A8: ??            .byte (no data)
$109A9: ??            .byte (no data)
$109AA: ??            .byte (no data)
$109AB: ??            .byte (no data)
$109AC: ??            .byte (no data)
$109AD: ??            .byte (no data)
$109AE: ??            .byte (no data)
$109AF: ??            .byte (no data)
$109B0: ??            .byte (no data)
$109B1: ??            .byte (no data)
$109B2: ??            .byte (no data)
$109B3: ??            .byte (no data)
$109B4: ??            .byte (no data)
$109B5: ??            .byte (no data)
$109B6: ??            .byte (no data)
$109B7: ??            .byte (no data)
$109B8: ??            .byte (no data)
$109B9: ??            .byte (no data)
$109BA: ??            .byte (no data)
$109BB: ??            .byte (no data)
$109BC: ??            .byte (no data)
$109BD: ??            .byte (no data)
$109BE: ??            .byte (no data)
$109BF: ??            .byte (no data)
$109C0: ??            .byte (no data)
$109C1: ??            .byte (no data)
$109C2: ??            .byte (no data)
$109C3: ??            .byte (no data)
$109C4: ??            .byte (no data)
$109C5: ??            .byte (no data)
$109C6: ??            .byte (no data)
$109C7: ??            .byte (no data)
$109C8: ??            .byte (no data)
$109C9: ??            .byte (no data)
$109CA: ??            .byte (no data)
$109CB: ??            .byte (no data)
$109CC: ??            .byte (no data)
$109CD: ??            .byte (no data)
$109CE: ??            .byte (no data)
$109CF: ??            .byte (no data)
$109D0: ??            .byte (no data)
$109D1: ??            .byte (no data)
$109D2: ??            .byte (no data)
$109D3: ??            .byte (no data)
$109D4: ??            .byte (no data)
$109D5: ??            .byte (no data)
$109D6: ??            .byte (no data)
$109D7: ??            .byte (no data)
$109D8: ??            .byte (no data)
$109D9: ??            .byte (no data)
$109DA: ??            .byte (no data)
$109DB: ??            .byte (no data)
$109DC: ??            .byte (no data)
$109DD: ??            .byte (no data)
$109DE: ??            .byte (no data)
$109DF: ??            .byte (no data)
$109E0: ??            .byte (no data)
$109E1: ??            .byte (no data)
$109E2: ??            .byte (no data)
$109E3: ??            .byte (no data)
$109E4: ??            .byte (no data)
$109E5: ??            .byte (no data)
$109E6: ??            .byte (no data)
$109E7: ??            .byte (no data)
$109E8: ??            .byte (no data)
$109E9: ??            .byte (no data)
$109EA: ??            .byte (no data)
$109EB: ??            .byte (no data)
$109EC: ??            .byte (no data)
$109ED: ??            .byte (no data)
$109EE: ??            .byte (no data)
$109EF: ??            .byte (no data)
$109F0: ??            .byte (no data)
$109F1: ??            .byte (no data)
$109F2: ??            .byte (no data)
$109F3: ??            .byte (no data)
$109F4: ??            .byte (no data)
$109F5: ??            .byte (no data)
$109F6: ??            .byte (no data)
$109F7: ??            .byte (no data)
$109F8: ??            .byte (no data)
$109F9: ??            .byte (no data)
$109FA: ??            .byte (no data)
$109FB: ??            .byte (no data)
$109FC: ??            .byte (no data)
$109FD: ??            .byte (no data)
$109FE: ??            .byte (no data)
$109FF: ??            .byte (no data)
$10A00: ??            .byte (no data)
$10A01: ??            .byte (no data)
$10A02: ??            .byte (no data)
$10A03: ??            .byte (no data)
$10A04: ??            .byte (no data)
$10A05: ??            .byte (no data)
$10A06: ??            .byte (no data)
$10A07: ??            .byte (no data)
$10A08: ??            .byte (no data)
$10A09: ??            .byte (no data)
$10A0A: ??            .byte (no data)
$10A0B: ??            .byte (no data)
$10A0C: ??            .byte (no data)
$10A0D: ??            .byte (no data)
$10A0E: ??            .byte (no data)
$10A0F: ??            .byte (no data)
$10A10: ??            .byte (no data)
$10A11: ??            .byte (no data)
$10A12: ??            .byte (no data)
$10A13: ??            .byte (no data)
$10A14: ??            .byte (no data)
$10A15: ??            .byte (no data)
$10A16: ??            .byte (no data)
$10A17: ??            .byte (no data)
$10A18: ??            .byte (no data)
$10A19: ??            .byte (no data)
$10A1A: ??            .byte (no data)
$10A1B: ??            .byte (no data)
$10A1C: ??            .byte (no data)
$10A1D: ??            .byte (no data)
$10A1E: ??            .byte (no data)
$10A1F: ??            .byte (no data)
$10A20: ??            .byte (no data)
$10A21: ??            .byte (no data)
$10A22: ??            .byte (no data)
$10A23: ??            .byte (no data)
$10A24: ??            .byte (no data)
$10A25: ??            .byte (no data)
$10A26: ??            .byte (no data)
$10A27: ??            .byte (no data)
$10A28: ??            .byte (no data)
$10A29: ??            .byte (no data)
$10A2A: ??            .byte (no data)
$10A2B: ??            .byte (no data)
$10A2C: ??            .byte (no data)
$10A2D: ??            .byte (no data)
$10A2E: ??            .byte (no data)
$10A2F: ??            .byte (no data)
$10A30: ??            .byte (no data)
$10A31: ??            .byte (no data)
$10A32: ??            .byte (no data)
$10A33: ??            .byte (no data)
$10A34: ??            .byte (no data)
$10A35: ??            .byte (no data)
$10A36: ??            .byte (no data)
$10A37: ??            .byte (no data)
$10A38: ??            .byte (no data)
$10A39: ??            .byte (no data)
$10A3A: ??            .byte (no data)
$10A3B: ??            .byte (no data)
$10A3C: ??            .byte (no data)
$10A3D: ??            .byte (no data)
$10A3E: ??            .byte (no data)
$10A3F: ??            .byte (no data)
$10A40: ??            .byte (no data)
$10A41: ??            .byte (no data)
$10A42: ??            .byte (no data)
$10A43: ??            .byte (no data)
$10A44: ??            .byte (no data)
$10A45: ??            .byte (no data)
$10A46: ??            .byte (no data)
$10A47: ??            .byte (no data)
$10A48: ??            .byte (no data)
$10A49: ??            .byte (no data)
$10A4A: ??            .byte (no data)
$10A4B: ??            .byte (no data)
$10A4C: ??            .byte (no data)
$10A4D: ??            .byte (no data)
$10A4E: ??            .byte (no data)
$10A4F: ??            .byte (no data)
$10A50: ??            .byte (no data)
$10A51: ??            .byte (no data)
$10A52: ??            .byte (no data)
$10A53: ??            .byte (no data)
$10A54: ??            .byte (no data)
$10A55: ??            .byte (no data)
$10A56: ??            .byte (no data)
$10A57: ??            .byte (no data)
$10A58: ??            .byte (no data)
$10A59: ??            .byte (no data)
$10A5A: ??            .byte (no data)
$10A5B: ??            .byte (no data)
$10A5C: ??            .byte (no data)
$10A5D: ??            .byte (no data)
$10A5E: ??            .byte (no data)
$10A5F: ??            .byte (no data)
$10A60: ??            .byte (no data)
$10A61: ??            .byte (no data)
$10A62: ??            .byte (no data)
$10A63: ??            .byte (no data)
$10A64: ??            .byte (no data)
$10A65: ??            .byte (no data)
$10A66: ??            .byte (no data)
$10A67: ??            .byte (no data)
$10A68: ??            .byte (no data)
$10A69: ??            .byte (no data)
$10A6A: ??            .byte (no data)
$10A6B: ??            .byte (no data)
$10A6C: ??            .byte (no data)
$10A6D: ??            .byte (no data)
$10A6E: ??            .byte (no data)
$10A6F: ??            .byte (no data)
$10A70: ??            .byte (no data)
$10A71: ??            .byte (no data)
$10A72: ??            .byte (no data)
$10A73: ??            .byte (no data)
$10A74: ??            .byte (no data)
$10A75: ??            .byte (no data)
$10A76: ??            .byte (no data)
$10A77: ??            .byte (no data)
$10A78: ??            .byte (no data)
$10A79: ??            .byte (no data)
$10A7A: ??            .byte (no data)
$10A7B: ??            .byte (no data)
$10A7C: ??            .byte (no data)
$10A7D: ??            .byte (no data)
$10A7E: ??            .byte (no data)
$10A7F: ??            .byte (no data)
$10A80: ??            .byte (no data)
$10A81: ??            .byte (no data)
$10A82: ??            .byte (no data)
$10A83: ??            .byte (no data)
$10A84: ??            .byte (no data)
$10A85: ??            .byte (no data)
$10A86: ??            .byte (no data)
$10A87: ??            .byte (no data)
$10A88: ??            .byte (no data)
$10A89: ??            .byte (no data)
$10A8A: ??            .byte (no data)
$10A8B: ??            .byte (no data)
$10A8C: ??            .byte (no data)
$10A8D: ??            .byte (no data)
$10A8E: ??            .byte (no data)
$10A8F: ??            .byte (no data)
$10A90: ??            .byte (no data)
$10A91: ??            .byte (no data)
$10A92: ??            .byte (no data)
$10A93: ??            .byte (no data)
$10A94: ??            .byte (no data)
$10A95: ??            .byte (no data)
$10A96: ??            .byte (no data)
$10A97: ??            .byte (no data)
$10A98: ??            .byte (no data)
$10A99: ??            .byte (no data)
$10A9A: ??            .byte (no data)
$10A9B: ??            .byte (no data)
$10A9C: ??            .byte (no data)
$10A9D: ??            .byte (no data)
$10A9E: ??            .byte (no data)
$10A9F: ??            .byte (no data)
$10AA0: ??            .byte (no data)
$10AA1: ??            .byte (no data)
$10AA2: ??            .byte (no data)
$10AA3: ??            .byte (no data)
$10AA4: ??            .byte (no data)
$10AA5: ??            .byte (no data)
$10AA6: ??            .byte (no data)
$10AA7: ??            .byte (no data)
$10AA8: ??            .byte (no data)
$10AA9: ??            .byte (no data)
$10AAA: ??            .byte (no data)
$10AAB: ??            .byte (no data)
$10AAC: ??            .byte (no data)
$10AAD: ??            .byte (no data)
$10AAE: ??            .byte (no data)
$10AAF: ??            .byte (no data)
$10AB0: ??            .byte (no data)
$10AB1: ??            .byte (no data)
$10AB2: ??            .byte (no data)
$10AB3: ??            .byte (no data)
$10AB4: ??            .byte (no data)
$10AB5: ??            .byte (no data)
$10AB6: ??            .byte (no data)
$10AB7: ??            .byte (no data)
$10AB8: ??            .byte (no data)
$10AB9: ??            .byte (no data)
$10ABA: ??            .byte (no data)
$10ABB: ??            .byte (no data)
$10ABC: ??            .byte (no data)
$10ABD: ??            .byte (no data)
$10ABE: ??            .byte (no data)
$10ABF: ??            .byte (no data)
$10AC0: ??            .byte (no data)
$10AC1: ??            .byte (no data)
$10AC2: ??            .byte (no data)
$10AC3: ??            .byte (no data)
$10AC4: ??            .byte (no data)
$10AC5: ??            .byte (no data)
$10AC6: ??            .byte (no data)
$10AC7: ??            .byte (no data)
$10AC8: ??            .byte (no data)
$10AC9: ??            .byte (no data)
$10ACA: ??            .byte (no data)
$10ACB: ??            .byte (no data)
$10ACC: ??            .byte (no data)
$10ACD: ??            .byte (no data)
$10ACE: ??            .byte (no data)
$10ACF: ??            .byte (no data)
$10AD0: ??            .byte (no data)
$10AD1: ??            .byte (no data)
$10AD2: ??            .byte (no data)
$10AD3: ??            .byte (no data)
$10AD4: ??            .byte (no data)
$10AD5: ??            .byte (no data)
$10AD6: ??            .byte (no data)
$10AD7: ??            .byte (no data)
$10AD8: ??            .byte (no data)
$10AD9: ??            .byte (no data)
$10ADA: ??            .byte (no data)
$10ADB: ??            .byte (no data)
$10ADC: ??            .byte (no data)
$10ADD: ??            .byte (no data)
$10ADE: ??            .byte (no data)
$10ADF: ??            .byte (no data)
$10AE0: ??            .byte (no data)
$10AE1: ??            .byte (no data)
$10AE2: ??            .byte (no data)
$10AE3: ??            .byte (no data)
$10AE4: ??            .byte (no data)
$10AE5: ??            .byte (no data)
$10AE6: ??            .byte (no data)
$10AE7: ??            .byte (no data)
$10AE8: ??            .byte (no data)
$10AE9: ??            .byte (no data)
$10AEA: ??            .byte (no data)
$10AEB: ??            .byte (no data)
$10AEC: ??            .byte (no data)
$10AED: ??            .byte (no data)
$10AEE: ??            .byte (no data)
$10AEF: ??            .byte (no data)
$10AF0: ??            .byte (no data)
$10AF1: ??            .byte (no data)
$10AF2: ??            .byte (no data)
$10AF3: ??            .byte (no data)
$10AF4: ??            .byte (no data)
$10AF5: ??            .byte (no data)
$10AF6: ??            .byte (no data)
$10AF7: ??            .byte (no data)
$10AF8: ??            .byte (no data)
$10AF9: ??            .byte (no data)
$10AFA: ??            .byte (no data)
$10AFB: ??            .byte (no data)
$10AFC: ??            .byte (no data)
$10AFD: ??            .byte (no data)
$10AFE: ??            .byte (no data)
$10AFF: ??            .byte (no data)
$10B00: ??            .byte (no data)
$10B01: ??            .byte (no data)
$10B02: ??            .byte (no data)
$10B03: ??            .byte (no data)
$10B04: ??            .byte (no data)
$10B05: ??            .byte (no data)
$10B06: ??            .byte (no data)
$10B07: ??            .byte (no data)
$10B08: ??            .byte (no data)
$10B09: ??            .byte (no data)
$10B0A: ??            .byte (no data)
$10B0B: ??            .byte (no data)
$10B0C: ??            .byte (no data)
$10B0D: ??            .byte (no data)
$10B0E: ??            .byte (no data)
$10B0F: ??            .byte (no data)
$10B10: ??            .byte (no data)
$10B11: ??            .byte (no data)
$10B12: ??            .byte (no data)
$10B13: ??            .byte (no data)
$10B14: ??            .byte (no data)
$10B15: ??            .byte (no data)
$10B16: ??            .byte (no data)
$10B17: ??            .byte (no data)
$10B18: ??            .byte (no data)
$10B19: ??            .byte (no data)
$10B1A: ??            .byte (no data)
$10B1B: ??            .byte (no data)
$10B1C: ??            .byte (no data)
$10B1D: ??            .byte (no data)
$10B1E: ??            .byte (no data)
$10B1F: ??            .byte (no data)
$10B20: ??            .byte (no data)
$10B21: ??            .byte (no data)
$10B22: ??            .byte (no data)
$10B23: ??            .byte (no data)
$10B24: ??            .byte (no data)
$10B25: ??            .byte (no data)
$10B26: ??            .byte (no data)
$10B27: ??            .byte (no data)
$10B28: ??            .byte (no data)
$10B29: ??            .byte (no data)
$10B2A: ??            .byte (no data)
$10B2B: ??            .byte (no data)
$10B2C: ??            .byte (no data)
$10B2D: ??            .byte (no data)
$10B2E: ??            .byte (no data)
$10B2F: ??            .byte (no data)
$10B30: ??            .byte (no data)
$10B31: ??            .byte (no data)
$10B32: ??            .byte (no data)
$10B33: ??            .byte (no data)
$10B34: ??            .byte (no data)
$10B35: ??            .byte (no data)
$10B36: ??            .byte (no data)
$10B37: ??            .byte (no data)
$10B38: ??            .byte (no data)
$10B39: ??            .byte (no data)
$10B3A: ??            .byte (no data)
$10B3B: ??            .byte (no data)
$10B3C: ??            .byte (no data)
$10B3D: ??            .byte (no data)
$10B3E: ??            .byte (no data)
$10B3F: ??            .byte (no data)
$10B40: ??            .byte (no data)
$10B41: ??            .byte (no data)
$10B42: ??            .byte (no data)
$10B43: ??            .byte (no data)
$10B44: ??            .byte (no data)
$10B45: ??            .byte (no data)
$10B46: ??            .byte (no data)
$10B47: ??            .byte (no data)
$10B48: ??            .byte (no data)
$10B49: ??            .byte (no data)
$10B4A: ??            .byte (no data)
$10B4B: ??            .byte (no data)
$10B4C: ??            .byte (no data)
$10B4D: ??            .byte (no data)
$10B4E: ??            .byte (no data)
$10B4F: ??            .byte (no data)
$10B50: ??            .byte (no data)
$10B51: ??            .byte (no data)
$10B52: ??            .byte (no data)
$10B53: ??            .byte (no data)
$10B54: ??            .byte (no data)
$10B55: ??            .byte (no data)
$10B56: ??            .byte (no data)
$10B57: ??            .byte (no data)
$10B58: ??            .byte (no data)
$10B59: ??            .byte (no data)
$10B5A: ??            .byte (no data)
$10B5B: ??            .byte (no data)
$10B5C: ??            .byte (no data)
$10B5D: ??            .byte (no data)
$10B5E: ??            .byte (no data)
$10B5F: ??            .byte (no data)
$10B60: ??            .byte (no data)
$10B61: ??            .byte (no data)
$10B62: ??            .byte (no data)
$10B63: ??            .byte (no data)
$10B64: ??            .byte (no data)
$10B65: ??            .byte (no data)
$10B66: ??            .byte (no data)
$10B67: ??            .byte (no data)
$10B68: ??            .byte (no data)
$10B69: ??            .byte (no data)
$10B6A: ??            .byte (no data)
$10B6B: ??            .byte (no data)
$10B6C: ??            .byte (no data)
$10B6D: ??            .byte (no data)
$10B6E: ??            .byte (no data)
$10B6F: ??            .byte (no data)
$10B70: ??            .byte (no data)
$10B71: ??            .byte (no data)
$10B72: ??            .byte (no data)
$10B73: ??            .byte (no data)
$10B74: ??            .byte (no data)
$10B75: ??            .byte (no data)
$10B76: ??            .byte (no data)
$10B77: ??            .byte (no data)
$10B78: ??            .byte (no data)
$10B79: ??            .byte (no data)
$10B7A: ??            .byte (no data)
$10B7B: ??            .byte (no data)
$10B7C: ??            .byte (no data)
$10B7D: ??            .byte (no data)
$10B7E: ??            .byte (no data)
$10B7F: ??            .byte (no data)
$10B80: ??            .byte (no data)
$10B81: ??            .byte (no data)
$10B82: ??            .byte (no data)
$10B83: ??            .byte (no data)
$10B84: ??            .byte (no data)
$10B85: ??            .byte (no data)
$10B86: ??            .byte (no data)
$10B87: ??            .byte (no data)
$10B88: ??            .byte (no data)
$10B89: ??            .byte (no data)
$10B8A: ??            .byte (no data)
$10B8B: ??            .byte (no data)
$10B8C: ??            .byte (no data)
$10B8D: ??            .byte (no data)
$10B8E: ??            .byte (no data)
$10B8F: ??            .byte (no data)
$10B90: ??            .byte (no data)
$10B91: ??            .byte (no data)
$10B92: ??            .byte (no data)
$10B93: ??            .byte (no data)
$10B94: ??            .byte (no data)
$10B95: ??            .byte (no data)
$10B96: ??            .byte (no data)
$10B97: ??            .byte (no data)
$10B98: ??            .byte (no data)
$10B99: ??            .byte (no data)
$10B9A: ??            .byte (no data)
$10B9B: ??            .byte (no data)
$10B9C: ??            .byte (no data)
$10B9D: ??            .byte (no data)
$10B9E: ??            .byte (no data)
$10B9F: ??            .byte (no data)
$10BA0: ??            .byte (no data)
$10BA1: ??            .byte (no data)
$10BA2: ??            .byte (no data)
$10BA3: ??            .byte (no data)
$10BA4: ??            .byte (no data)
$10BA5: ??            .byte (no data)
$10BA6: ??            .byte (no data)
$10BA7: ??            .byte (no data)
$10BA8: ??            .byte (no data)
$10BA9: ??            .byte (no data)
$10BAA: ??            .byte (no data)
$10BAB: ??            .byte (no data)
$10BAC: ??            .byte (no data)
$10BAD: ??            .byte (no data)
$10BAE: ??            .byte (no data)
$10BAF: ??            .byte (no data)
$10BB0: ??            .byte (no data)
$10BB1: ??            .byte (no data)
$10BB2: ??            .byte (no data)
$10BB3: ??            .byte (no data)
$10BB4: ??            .byte (no data)
$10BB5: ??            .byte (no data)
$10BB6: ??            .byte (no data)
$10BB7: ??            .byte (no data)
$10BB8: ??            .byte (no data)
$10BB9: ??            .byte (no data)
$10BBA: ??            .byte (no data)
$10BBB: ??            .byte (no data)
$10BBC: ??            .byte (no data)
$10BBD: ??            .byte (no data)
$10BBE: ??            .byte (no data)
$10BBF: ??            .byte (no data)
$10BC0: ??            .byte (no data)
$10BC1: ??            .byte (no data)
$10BC2: ??            .byte (no data)
$10BC3: ??            .byte (no data)
$10BC4: ??            .byte (no data)
$10BC5: ??            .byte (no data)
$10BC6: ??            .byte (no data)
$10BC7: ??            .byte (no data)
$10BC8: ??            .byte (no data)
$10BC9: ??            .byte (no data)
$10BCA: ??            .byte (no data)
$10BCB: ??            .byte (no data)
$10BCC: ??            .byte (no data)
$10BCD: ??            .byte (no data)
$10BCE: ??            .byte (no data)
$10BCF: ??            .byte (no data)
$10BD0: ??            .byte (no data)
$10BD1: ??            .byte (no data)
$10BD2: ??            .byte (no data)
$10BD3: ??            .byte (no data)
$10BD4: ??            .byte (no data)
$10BD5: ??            .byte (no data)
$10BD6: ??            .byte (no data)
$10BD7: ??            .byte (no data)
$10BD8: ??            .byte (no data)
$10BD9: ??            .byte (no data)
$10BDA: ??            .byte (no data)
$10BDB: ??            .byte (no data)
$10BDC: ??            .byte (no data)
$10BDD: ??            .byte (no data)
$10BDE: ??            .byte (no data)
$10BDF: ??            .byte (no data)
$10BE0: ??            .byte (no data)
$10BE1: ??            .byte (no data)
$10BE2: ??            .byte (no data)
$10BE3: ??            .byte (no data)
$10BE4: ??            .byte (no data)
$10BE5: ??            .byte (no data)
$10BE6: ??            .byte (no data)
$10BE7: ??            .byte (no data)
$10BE8: ??            .byte (no data)
$10BE9: ??            .byte (no data)
$10BEA: ??            .byte (no data)
$10BEB: ??            .byte (no data)
$10BEC: ??            .byte (no data)
$10BED: ??            .byte (no data)
$10BEE: ??            .byte (no data)
$10BEF: ??            .byte (no data)
$10BF0: ??            .byte (no data)
$10BF1: ??            .byte (no data)
$10BF2: ??            .byte (no data)
$10BF3: ??            .byte (no data)
$10BF4: ??            .byte (no data)
$10BF5: ??            .byte (no data)
$10BF6: ??            .byte (no data)
$10BF7: ??            .byte (no data)
$10BF8: ??            .byte (no data)
$10BF9: ??            .byte (no data)
$10BFA: ??            .byte (no data)
$10BFB: ??            .byte (no data)
$10BFC: ??            .byte (no data)
$10BFD: ??            .byte (no data)
$10BFE: ??            .byte (no data)
$10BFF: ??            .byte (no data)
$10C00: ??            .byte (no data)
$10C01: ??            .byte (no data)
$10C02: ??            .byte (no data)
$10C03: ??            .byte (no data)
$10C04: ??            .byte (no data)
$10C05: ??            .byte (no data)
$10C06: ??            .byte (no data)
$10C07: ??            .byte (no data)
$10C08: ??            .byte (no data)
$10C09: ??            .byte (no data)
$10C0A: ??            .byte (no data)
$10C0B: ??            .byte (no data)
$10C0C: ??            .byte (no data)
$10C0D: ??            .byte (no data)
$10C0E: ??            .byte (no data)
$10C0F: ??            .byte (no data)
$10C10: ??            .byte (no data)
$10C11: ??            .byte (no data)
$10C12: ??            .byte (no data)
$10C13: ??            .byte (no data)
$10C14: ??            .byte (no data)
$10C15: ??            .byte (no data)
$10C16: ??            .byte (no data)
$10C17: ??            .byte (no data)
$10C18: ??            .byte (no data)
$10C19: ??            .byte (no data)
$10C1A: ??            .byte (no data)
$10C1B: ??            .byte (no data)
$10C1C: ??            .byte (no data)
$10C1D: ??            .byte (no data)
$10C1E: ??            .byte (no data)
$10C1F: ??            .byte (no data)
$10C20: ??            .byte (no data)
$10C21: ??            .byte (no data)
$10C22: ??            .byte (no data)
$10C23: ??            .byte (no data)
$10C24: ??            .byte (no data)
$10C25: ??            .byte (no data)
$10C26: ??            .byte (no data)
$10C27: ??            .byte (no data)
$10C28: ??            .byte (no data)
$10C29: ??            .byte (no data)
$10C2A: ??            .byte (no data)
$10C2B: ??            .byte (no data)
$10C2C: ??            .byte (no data)
$10C2D: ??            .byte (no data)
$10C2E: ??            .byte (no data)
$10C2F: ??            .byte (no data)
$10C30: ??            .byte (no data)
$10C31: ??            .byte (no data)
$10C32: ??            .byte (no data)
$10C33: ??            .byte (no data)
$10C34: ??            .byte (no data)
$10C35: ??            .byte (no data)
$10C36: ??            .byte (no data)
$10C37: ??            .byte (no data)
$10C38: ??            .byte (no data)
$10C39: ??            .byte (no data)
$10C3A: ??            .byte (no data)
$10C3B: ??            .byte (no data)
$10C3C: ??            .byte (no data)
$10C3D: ??            .byte (no data)
$10C3E: ??            .byte (no data)
$10C3F: ??            .byte (no data)
$10C40: ??            .byte (no data)
$10C41: ??            .byte (no data)
$10C42: ??            .byte (no data)
$10C43: ??            .byte (no data)
$10C44: ??            .byte (no data)
$10C45: ??            .byte (no data)
$10C46: ??            .byte (no data)
$10C47: ??            .byte (no data)
$10C48: ??            .byte (no data)
$10C49: ??            .byte (no data)
$10C4A: ??            .byte (no data)
$10C4B: ??            .byte (no data)
$10C4C: ??            .byte (no data)
$10C4D: ??            .byte (no data)
$10C4E: ??            .byte (no data)
$10C4F: ??            .byte (no data)
$10C50: ??            .byte (no data)
$10C51: ??            .byte (no data)
$10C52: ??            .byte (no data)
$10C53: ??            .byte (no data)
$10C54: ??            .byte (no data)
$10C55: ??            .byte (no data)
$10C56: ??            .byte (no data)
$10C57: ??            .byte (no data)
$10C58: ??            .byte (no data)
$10C59: ??            .byte (no data)
$10C5A: ??            .byte (no data)
$10C5B: ??            .byte (no data)
$10C5C: ??            .byte (no data)
$10C5D: ??            .byte (no data)
$10C5E: ??            .byte (no data)
$10C5F: ??            .byte (no data)
$10C60: ??            .byte (no data)
$10C61: ??            .byte (no data)
$10C62: ??            .byte (no data)
$10C63: ??            .byte (no data)
$10C64: ??            .byte (no data)
$10C65: ??            .byte (no data)
$10C66: ??            .byte (no data)
$10C67: ??            .byte (no data)
$10C68: ??            .byte (no data)
$10C69: ??            .byte (no data)
$10C6A: ??            .byte (no data)
$10C6B: ??            .byte (no data)
$10C6C: ??            .byte (no data)
$10C6D: ??            .byte (no data)
$10C6E: ??            .byte (no data)
$10C6F: ??            .byte (no data)
$10C70: ??            .byte (no data)
$10C71: ??            .byte (no data)
$10C72: ??            .byte (no data)
$10C73: ??            .byte (no data)
$10C74: ??            .byte (no data)
$10C75: ??            .byte (no data)
$10C76: ??            .byte (no data)
$10C77: ??            .byte (no data)
$10C78: ??            .byte (no data)
$10C79: ??            .byte (no data)
$10C7A: ??            .byte (no data)
$10C7B: ??            .byte (no data)
$10C7C: ??            .byte (no data)
$10C7D: ??            .byte (no data)
$10C7E: ??            .byte (no data)
$10C7F: ??            .byte (no data)
$10C80: ??            .byte (no data)
$10C81: ??            .byte (no data)
$10C82: ??            .byte (no data)
$10C83: ??            .byte (no data)
$10C84: ??            .byte (no data)
$10C85: ??            .byte (no data)
$10C86: ??            .byte (no data)
$10C87: ??            .byte (no data)
$10C88: ??            .byte (no data)
$10C89: ??            .byte (no data)
$10C8A: ??            .byte (no data)
$10C8B: ??            .byte (no data)
$10C8C: ??            .byte (no data)
$10C8D: ??            .byte (no data)
$10C8E: ??            .byte (no data)
$10C8F: ??            .byte (no data)
$10C90: ??            .byte (no data)
$10C91: ??            .byte (no data)
$10C92: ??            .byte (no data)
$10C93: ??            .byte (no data)
$10C94: ??            .byte (no data)
$10C95: ??            .byte (no data)
$10C96: ??            .byte (no data)
$10C97: ??            .byte (no data)
$10C98: ??            .byte (no data)
$10C99: ??            .byte (no data)
$10C9A: ??            .byte (no data)
$10C9B: ??            .byte (no data)
$10C9C: ??            .byte (no data)
$10C9D: ??            .byte (no data)
$10C9E: ??            .byte (no data)
$10C9F: ??            .byte (no data)
$10CA0: ??            .byte (no data)
$10CA1: ??            .byte (no data)
$10CA2: ??            .byte (no data)
$10CA3: ??            .byte (no data)
$10CA4: ??            .byte (no data)
$10CA5: ??            .byte (no data)
$10CA6: ??            .byte (no data)
$10CA7: ??            .byte (no data)
$10CA8: ??            .byte (no data)
$10CA9: ??            .byte (no data)
$10CAA: ??            .byte (no data)
$10CAB: ??            .byte (no data)
$10CAC: ??            .byte (no data)
$10CAD: ??            .byte (no data)
$10CAE: ??            .byte (no data)
$10CAF: ??            .byte (no data)
$10CB0: ??            .byte (no data)
$10CB1: ??            .byte (no data)
$10CB2: ??            .byte (no data)
$10CB3: ??            .byte (no data)
$10CB4: ??            .byte (no data)
$10CB5: ??            .byte (no data)
$10CB6: ??            .byte (no data)
$10CB7: ??            .byte (no data)
$10CB8: ??            .byte (no data)
$10CB9: ??            .byte (no data)
$10CBA: ??            .byte (no data)
$10CBB: ??            .byte (no data)
$10CBC: ??            .byte (no data)
$10CBD: ??            .byte (no data)
$10CBE: ??            .byte (no data)
$10CBF: ??            .byte (no data)
$10CC0: ??            .byte (no data)
$10CC1: ??            .byte (no data)
$10CC2: ??            .byte (no data)
$10CC3: ??            .byte (no data)
$10CC4: ??            .byte (no data)
$10CC5: ??            .byte (no data)
$10CC6: ??            .byte (no data)
$10CC7: ??            .byte (no data)
$10CC8: ??            .byte (no data)
$10CC9: ??            .byte (no data)
$10CCA: ??            .byte (no data)
$10CCB: ??            .byte (no data)
$10CCC: ??            .byte (no data)
$10CCD: ??            .byte (no data)
$10CCE: ??            .byte (no data)
$10CCF: ??            .byte (no data)
$10CD0: ??            .byte (no data)
$10CD1: ??            .byte (no data)
$10CD2: ??            .byte (no data)
$10CD3: ??            .byte (no data)
$10CD4: ??            .byte (no data)
$10CD5: ??            .byte (no data)
$10CD6: ??            .byte (no data)
$10CD7: ??            .byte (no data)
$10CD8: ??            .byte (no data)
$10CD9: ??            .byte (no data)
$10CDA: ??            .byte (no data)
$10CDB: ??            .byte (no data)
$10CDC: ??            .byte (no data)
$10CDD: ??            .byte (no data)
$10CDE: ??            .byte (no data)
$10CDF: ??            .byte (no data)
$10CE0: ??            .byte (no data)
$10CE1: ??            .byte (no data)
$10CE2: ??            .byte (no data)
$10CE3: ??            .byte (no data)
$10CE4: ??            .byte (no data)
$10CE5: ??            .byte (no data)
$10CE6: ??            .byte (no data)
$10CE7: ??            .byte (no data)
$10CE8: ??            .byte (no data)
$10CE9: ??            .byte (no data)
$10CEA: ??            .byte (no data)
$10CEB: ??            .byte (no data)
$10CEC: ??            .byte (no data)
$10CED: ??            .byte (no data)
$10CEE: ??            .byte (no data)
$10CEF: ??            .byte (no data)
$10CF0: ??            .byte (no data)
$10CF1: ??            .byte (no data)
$10CF2: ??            .byte (no data)
$10CF3: ??            .byte (no data)
$10CF4: ??            .byte (no data)
$10CF5: ??            .byte (no data)
$10CF6: ??            .byte (no data)
$10CF7: ??            .byte (no data)
$10CF8: ??            .byte (no data)
$10CF9: ??            .byte (no data)
$10CFA: ??            .byte (no data)
$10CFB: ??            .byte (no data)
$10CFC: ??            .byte (no data)
$10CFD: ??            .byte (no data)
$10CFE: ??            .byte (no data)
$10CFF: ??            .byte (no data)
$10D00: ??            .byte (no data)
$10D01: ??            .byte (no data)
$10D02: ??            .byte (no data)
$10D03: ??            .byte (no data)
$10D04: ??            .byte (no data)
$10D05: ??            .byte (no data)
$10D06: ??            .byte (no data)
$10D07: ??            .byte (no data)
$10D08: ??            .byte (no data)
$10D09: ??            .byte (no data)
$10D0A: ??            .byte (no data)
$10D0B: ??            .byte (no data)
$10D0C: ??            .byte (no data)
$10D0D: ??            .byte (no data)
$10D0E: ??            .byte (no data)
$10D0F: ??            .byte (no data)
$10D10: ??            .byte (no data)
$10D11: ??            .byte (no data)
$10D12: ??            .byte (no data)
$10D13: ??            .byte (no data)
$10D14: ??            .byte (no data)
$10D15: ??            .byte (no data)
$10D16: ??            .byte (no data)
$10D17: ??            .byte (no data)
$10D18: ??            .byte (no data)
$10D19: ??            .byte (no data)
$10D1A: ??            .byte (no data)
$10D1B: ??            .byte (no data)
$10D1C: ??            .byte (no data)
$10D1D: ??            .byte (no data)
$10D1E: ??            .byte (no data)
$10D1F: ??            .byte (no data)
$10D20: ??            .byte (no data)
$10D21: ??            .byte (no data)
$10D22: ??            .byte (no data)
$10D23: ??            .byte (no data)
$10D24: ??            .byte (no data)
$10D25: ??            .byte (no data)
$10D26: ??            .byte (no data)
$10D27: ??            .byte (no data)
$10D28: ??            .byte (no data)
$10D29: ??            .byte (no data)
$10D2A: ??            .byte (no data)
$10D2B: ??            .byte (no data)
$10D2C: ??            .byte (no data)
$10D2D: ??            .byte (no data)
$10D2E: ??            .byte (no data)
$10D2F: ??            .byte (no data)
$10D30: ??            .byte (no data)
$10D31: ??            .byte (no data)
$10D32: ??            .byte (no data)
$10D33: ??            .byte (no data)
$10D34: ??            .byte (no data)
$10D35: ??            .byte (no data)
$10D36: ??            .byte (no data)
$10D37: ??            .byte (no data)
$10D38: ??            .byte (no data)
$10D39: ??            .byte (no data)
$10D3A: ??            .byte (no data)
$10D3B: ??            .byte (no data)
$10D3C: ??            .byte (no data)
$10D3D: ??            .byte (no data)
$10D3E: ??            .byte (no data)
$10D3F: ??            .byte (no data)
$10D40: ??            .byte (no data)
$10D41: ??            .byte (no data)
$10D42: ??            .byte (no data)
$10D43: ??            .byte (no data)
$10D44: ??            .byte (no data)
$10D45: ??            .byte (no data)
$10D46: ??            .byte (no data)
$10D47: ??            .byte (no data)
$10D48: ??            .byte (no data)
$10D49: ??            .byte (no data)
$10D4A: ??            .byte (no data)
$10D4B: ??            .byte (no data)
$10D4C: ??            .byte (no data)
$10D4D: ??            .byte (no data)
$10D4E: ??            .byte (no data)
$10D4F: ??            .byte (no data)
$10D50: ??            .byte (no data)
$10D51: ??            .byte (no data)
$10D52: ??            .byte (no data)
$10D53: ??            .byte (no data)
$10D54: ??            .byte (no data)
$10D55: ??            .byte (no data)
$10D56: ??            .byte (no data)
$10D57: ??            .byte (no data)
$10D58: ??            .byte (no data)
$10D59: ??            .byte (no data)
$10D5A: ??            .byte (no data)
$10D5B: ??            .byte (no data)
$10D5C: ??            .byte (no data)
$10D5D: ??            .byte (no data)
$10D5E: ??            .byte (no data)
$10D5F: ??            .byte (no data)
$10D60: ??            .byte (no data)
$10D61: ??            .byte (no data)
$10D62: ??            .byte (no data)
$10D63: ??            .byte (no data)
$10D64: ??            .byte (no data)
$10D65: ??            .byte (no data)
$10D66: ??            .byte (no data)
$10D67: ??            .byte (no data)
$10D68: ??            .byte (no data)
$10D69: ??            .byte (no data)
$10D6A: ??            .byte (no data)
$10D6B: ??            .byte (no data)
$10D6C: ??            .byte (no data)
$10D6D: ??            .byte (no data)
$10D6E: ??            .byte (no data)
$10D6F: ??            .byte (no data)
$10D70: ??            .byte (no data)
$10D71: ??            .byte (no data)
$10D72: ??            .byte (no data)
$10D73: ??            .byte (no data)
$10D74: ??            .byte (no data)
$10D75: ??            .byte (no data)
$10D76: ??            .byte (no data)
$10D77: ??            .byte (no data)
$10D78: ??            .byte (no data)
$10D79: ??            .byte (no data)
$10D7A: ??            .byte (no data)
$10D7B: ??            .byte (no data)
$10D7C: ??            .byte (no data)
$10D7D: ??            .byte (no data)
$10D7E: ??            .byte (no data)
$10D7F: ??            .byte (no data)
$10D80: ??            .byte (no data)
$10D81: ??            .byte (no data)
$10D82: ??            .byte (no data)
$10D83: ??            .byte (no data)
$10D84: ??            .byte (no data)
$10D85: ??            .byte (no data)
$10D86: ??            .byte (no data)
$10D87: ??            .byte (no data)
$10D88: ??            .byte (no data)
$10D89: ??            .byte (no data)
$10D8A: ??            .byte (no data)
$10D8B: ??            .byte (no data)
$10D8C: ??            .byte (no data)
$10D8D: ??            .byte (no data)
$10D8E: ??            .byte (no data)
$10D8F: ??            .byte (no data)
$10D90: ??            .byte (no data)
$10D91: ??            .byte (no data)
$10D92: ??            .byte (no data)
$10D93: ??            .byte (no data)
$10D94: ??            .byte (no data)
$10D95: ??            .byte (no data)
$10D96: ??            .byte (no data)
$10D97: ??            .byte (no data)
$10D98: ??            .byte (no data)
$10D99: ??            .byte (no data)
$10D9A: ??            .byte (no data)
$10D9B: ??            .byte (no data)
$10D9C: ??            .byte (no data)
$10D9D: ??            .byte (no data)
$10D9E: ??            .byte (no data)
$10D9F: ??            .byte (no data)
$10DA0: ??            .byte (no data)
$10DA1: ??            .byte (no data)
$10DA2: ??            .byte (no data)
$10DA3: ??            .byte (no data)
$10DA4: ??            .byte (no data)
$10DA5: ??            .byte (no data)
$10DA6: ??            .byte (no data)
$10DA7: ??            .byte (no data)
$10DA8: ??            .byte (no data)
$10DA9: ??            .byte (no data)
$10DAA: ??            .byte (no data)
$10DAB: ??            .byte (no data)
$10DAC: ??            .byte (no data)
$10DAD: ??            .byte (no data)
$10DAE: ??            .byte (no data)
$10DAF: ??            .byte (no data)
$10DB0: ??            .byte (no data)
$10DB1: ??            .byte (no data)
$10DB2: ??            .byte (no data)
$10DB3: ??            .byte (no data)
$10DB4: ??            .byte (no data)
$10DB5: ??            .byte (no data)
$10DB6: ??            .byte (no data)
$10DB7: ??            .byte (no data)
$10DB8: ??            .byte (no data)
$10DB9: ??            .byte (no data)
$10DBA: ??            .byte (no data)
$10DBB: ??            .byte (no data)
$10DBC: ??            .byte (no data)
$10DBD: ??            .byte (no data)
$10DBE: ??            .byte (no data)
$10DBF: ??            .byte (no data)
$10DC0: ??            .byte (no data)
$10DC1: ??            .byte (no data)
$10DC2: ??            .byte (no data)
$10DC3: ??            .byte (no data)
$10DC4: ??            .byte (no data)
$10DC5: ??            .byte (no data)
$10DC6: ??            .byte (no data)
$10DC7: ??            .byte (no data)
$10DC8: ??            .byte (no data)
$10DC9: ??            .byte (no data)
$10DCA: ??            .byte (no data)
$10DCB: ??            .byte (no data)
$10DCC: ??            .byte (no data)
$10DCD: ??            .byte (no data)
$10DCE: ??            .byte (no data)
$10DCF: ??            .byte (no data)
$10DD0: ??            .byte (no data)
$10DD1: ??            .byte (no data)
$10DD2: ??            .byte (no data)
$10DD3: ??            .byte (no data)
$10DD4: ??            .byte (no data)
$10DD5: ??            .byte (no data)
$10DD6: ??            .byte (no data)
$10DD7: ??            .byte (no data)
$10DD8: ??            .byte (no data)
$10DD9: ??            .byte (no data)
$10DDA: ??            .byte (no data)
$10DDB: ??            .byte (no data)
$10DDC: ??            .byte (no data)
$10DDD: ??            .byte (no data)
$10DDE: ??            .byte (no data)
$10DDF: ??            .byte (no data)
$10DE0: ??            .byte (no data)
$10DE1: ??            .byte (no data)
$10DE2: ??            .byte (no data)
$10DE3: ??            .byte (no data)
$10DE4: ??            .byte (no data)
$10DE5: ??            .byte (no data)
$10DE6: ??            .byte (no data)
$10DE7: ??            .byte (no data)
$10DE8: ??            .byte (no data)
$10DE9: ??            .byte (no data)
$10DEA: ??            .byte (no data)
$10DEB: ??            .byte (no data)
$10DEC: ??            .byte (no data)
$10DED: ??            .byte (no data)
$10DEE: ??            .byte (no data)
$10DEF: ??            .byte (no data)
$10DF0: ??            .byte (no data)
$10DF1: ??            .byte (no data)
$10DF2: ??            .byte (no data)
$10DF3: ??            .byte (no data)
$10DF4: ??            .byte (no data)
$10DF5: ??            .byte (no data)
$10DF6: ??            .byte (no data)
$10DF7: ??            .byte (no data)
$10DF8: ??            .byte (no data)
$10DF9: ??            .byte (no data)
$10DFA: ??            .byte (no data)
$10DFB: ??            .byte (no data)
$10DFC: ??            .byte (no data)
$10DFD: ??            .byte (no data)
$10DFE: ??            .byte (no data)
$10DFF: ??            .byte (no data)
$10E00: ??            .byte (no data)
$10E01: ??            .byte (no data)
$10E02: ??            .byte (no data)
$10E03: ??            .byte (no data)
$10E04: ??            .byte (no data)
$10E05: ??            .byte (no data)
$10E06: ??            .byte (no data)
$10E07: ??            .byte (no data)
$10E08: ??            .byte (no data)
$10E09: ??            .byte (no data)
$10E0A: ??            .byte (no data)
$10E0B: ??            .byte (no data)
$10E0C: ??            .byte (no data)
$10E0D: ??            .byte (no data)
$10E0E: ??            .byte (no data)
$10E0F: ??            .byte (no data)
$10E10: ??            .byte (no data)
$10E11: ??            .byte (no data)
$10E12: ??            .byte (no data)
$10E13: ??            .byte (no data)
$10E14: ??            .byte (no data)
$10E15: ??            .byte (no data)
$10E16: ??            .byte (no data)
$10E17: ??            .byte (no data)
$10E18: ??            .byte (no data)
$10E19: ??            .byte (no data)
$10E1A: ??            .byte (no data)
$10E1B: ??            .byte (no data)
$10E1C: ??            .byte (no data)
$10E1D: ??            .byte (no data)
$10E1E: ??            .byte (no data)
$10E1F: ??            .byte (no data)
$10E20: ??            .byte (no data)
$10E21: ??            .byte (no data)
$10E22: ??            .byte (no data)
$10E23: ??            .byte (no data)
$10E24: ??            .byte (no data)
$10E25: ??            .byte (no data)
$10E26: ??            .byte (no data)
$10E27: ??            .byte (no data)
$10E28: ??            .byte (no data)
$10E29: ??            .byte (no data)
$10E2A: ??            .byte (no data)
$10E2B: ??            .byte (no data)
$10E2C: ??            .byte (no data)
$10E2D: ??            .byte (no data)
$10E2E: ??            .byte (no data)
$10E2F: ??            .byte (no data)
$10E30: ??            .byte (no data)
$10E31: ??            .byte (no data)
$10E32: ??            .byte (no data)
$10E33: ??            .byte (no data)
$10E34: ??            .byte (no data)
$10E35: ??            .byte (no data)
$10E36: ??            .byte (no data)
$10E37: ??            .byte (no data)
$10E38: ??            .byte (no data)
$10E39: ??            .byte (no data)
$10E3A: ??            .byte (no data)
$10E3B: ??            .byte (no data)
$10E3C: ??            .byte (no data)
$10E3D: ??            .byte (no data)
$10E3E: ??            .byte (no data)
$10E3F: ??            .byte (no data)
$10E40: ??            .byte (no data)
$10E41: ??            .byte (no data)
$10E42: ??            .byte (no data)
$10E43: ??            .byte (no data)
$10E44: ??            .byte (no data)
$10E45: ??            .byte (no data)
$10E46: ??            .byte (no data)
$10E47: ??            .byte (no data)
$10E48: ??            .byte (no data)
$10E49: ??            .byte (no data)
$10E4A: ??            .byte (no data)
$10E4B: ??            .byte (no data)
$10E4C: ??            .byte (no data)
$10E4D: ??            .byte (no data)
$10E4E: ??            .byte (no data)
$10E4F: ??            .byte (no data)
$10E50: ??            .byte (no data)
$10E51: ??            .byte (no data)
$10E52: ??            .byte (no data)
$10E53: ??            .byte (no data)
$10E54: ??            .byte (no data)
$10E55: ??            .byte (no data)
$10E56: ??            .byte (no data)
$10E57: ??            .byte (no data)
$10E58: ??            .byte (no data)
$10E59: ??            .byte (no data)
$10E5A: ??            .byte (no data)
$10E5B: ??            .byte (no data)
$10E5C: ??            .byte (no data)
$10E5D: ??            .byte (no data)
$10E5E: ??            .byte (no data)
$10E5F: ??            .byte (no data)
$10E60: ??            .byte (no data)
$10E61: ??            .byte (no data)
$10E62: ??            .byte (no data)
$10E63: ??            .byte (no data)
$10E64: ??            .byte (no data)
$10E65: ??            .byte (no data)
$10E66: ??            .byte (no data)
$10E67: ??            .byte (no data)
$10E68: ??            .byte (no data)
$10E69: ??            .byte (no data)
$10E6A: ??            .byte (no data)
$10E6B: ??            .byte (no data)
$10E6C: ??            .byte (no data)
$10E6D: ??            .byte (no data)
$10E6E: ??            .byte (no data)
$10E6F: ??            .byte (no data)
$10E70: ??            .byte (no data)
$10E71: ??            .byte (no data)
$10E72: ??            .byte (no data)
$10E73: ??            .byte (no data)
$10E74: ??            .byte (no data)
$10E75: ??            .byte (no data)
$10E76: ??            .byte (no data)
$10E77: ??            .byte (no data)
$10E78: ??            .byte (no data)
$10E79: ??            .byte (no data)
$10E7A: ??            .byte (no data)
$10E7B: ??            .byte (no data)
$10E7C: ??            .byte (no data)
$10E7D: ??            .byte (no data)
$10E7E: ??            .byte (no data)
$10E7F: ??            .byte (no data)
$10E80: ??            .byte (no data)
$10E81: ??            .byte (no data)
$10E82: ??            .byte (no data)
$10E83: ??            .byte (no data)
$10E84: ??            .byte (no data)
$10E85: ??            .byte (no data)
$10E86: ??            .byte (no data)
$10E87: ??            .byte (no data)
$10E88: ??            .byte (no data)
$10E89: ??            .byte (no data)
$10E8A: ??            .byte (no data)
$10E8B: ??            .byte (no data)
$10E8C: ??            .byte (no data)
$10E8D: ??            .byte (no data)
$10E8E: ??            .byte (no data)
$10E8F: ??            .byte (no data)
$10E90: ??            .byte (no data)
$10E91: ??            .byte (no data)
$10E92: ??            .byte (no data)
$10E93: ??            .byte (no data)
$10E94: ??            .byte (no data)
$10E95: ??            .byte (no data)
$10E96: ??            .byte (no data)
$10E97: ??            .byte (no data)
$10E98: ??            .byte (no data)
$10E99: ??            .byte (no data)
$10E9A: ??            .byte (no data)
$10E9B: ??            .byte (no data)
$10E9C: ??            .byte (no data)
$10E9D: ??            .byte (no data)
$10E9E: ??            .byte (no data)
$10E9F: ??            .byte (no data)
$10EA0: ??            .byte (no data)
$10EA1: ??            .byte (no data)
$10EA2: ??            .byte (no data)
$10EA3: ??            .byte (no data)
$10EA4: ??            .byte (no data)
$10EA5: ??            .byte (no data)
$10EA6: ??            .byte (no data)
$10EA7: ??            .byte (no data)
$10EA8: ??            .byte (no data)
$10EA9: ??            .byte (no data)
$10EAA: ??            .byte (no data)
$10EAB: ??            .byte (no data)
$10EAC: ??            .byte (no data)
$10EAD: ??            .byte (no data)
$10EAE: ??            .byte (no data)
$10EAF: ??            .byte (no data)
$10EB0: ??            .byte (no data)
$10EB1: ??            .byte (no data)
$10EB2: ??            .byte (no data)
$10EB3: ??            .byte (no data)
$10EB4: ??            .byte (no data)
$10EB5: ??            .byte (no data)
$10EB6: ??            .byte (no data)
$10EB7: ??            .byte (no data)
$10EB8: ??            .byte (no data)
$10EB9: ??            .byte (no data)
$10EBA: ??            .byte (no data)
$10EBB: ??            .byte (no data)
$10EBC: ??            .byte (no data)
$10EBD: ??            .byte (no data)
$10EBE: ??            .byte (no data)
$10EBF: ??            .byte (no data)
$10EC0: ??            .byte (no data)
$10EC1: ??            .byte (no data)
$10EC2: ??            .byte (no data)
$10EC3: ??            .byte (no data)
$10EC4: ??            .byte (no data)
$10EC5: ??            .byte (no data)
$10EC6: ??            .byte (no data)
$10EC7: ??            .byte (no data)
$10EC8: ??            .byte (no data)
$10EC9: ??            .byte (no data)
$10ECA: ??            .byte (no data)
$10ECB: ??            .byte (no data)
$10ECC: ??            .byte (no data)
$10ECD: ??            .byte (no data)
$10ECE: ??            .byte (no data)
$10ECF: ??            .byte (no data)
$10ED0: ??            .byte (no data)
$10ED1: ??            .byte (no data)
$10ED2: ??            .byte (no data)
$10ED3: ??            .byte (no data)
$10ED4: ??            .byte (no data)
$10ED5: ??            .byte (no data)
$10ED6: ??            .byte (no data)
$10ED7: ??            .byte (no data)
$10ED8: ??            .byte (no data)
$10ED9: ??            .byte (no data)
$10EDA: ??            .byte (no data)
$10EDB: ??            .byte (no data)
$10EDC: ??            .byte (no data)
$10EDD: ??            .byte (no data)
$10EDE: ??            .byte (no data)
$10EDF: ??            .byte (no data)
$10EE0: ??            .byte (no data)
$10EE1: ??            .byte (no data)
$10EE2: ??            .byte (no data)
$10EE3: ??            .byte (no data)
$10EE4: ??            .byte (no data)
$10EE5: ??            .byte (no data)
$10EE6: ??            .byte (no data)
$10EE7: ??            .byte (no data)
$10EE8: ??            .byte (no data)
$10EE9: ??            .byte (no data)
$10EEA: ??            .byte (no data)
$10EEB: ??            .byte (no data)
$10EEC: ??            .byte (no data)
$10EED: ??            .byte (no data)
$10EEE: ??            .byte (no data)
$10EEF: ??            .byte (no data)
$10EF0: ??            .byte (no data)
$10EF1: ??            .byte (no data)
$10EF2: ??            .byte (no data)
$10EF3: ??            .byte (no data)
$10EF4: ??            .byte (no data)
$10EF5: ??            .byte (no data)
$10EF6: ??            .byte (no data)
$10EF7: ??            .byte (no data)
$10EF8: ??            .byte (no data)
$10EF9: ??            .byte (no data)
$10EFA: ??            .byte (no data)
$10EFB: ??            .byte (no data)
$10EFC: ??            .byte (no data)
$10EFD: ??            .byte (no data)
$10EFE: ??            .byte (no data)
$10EFF: ??            .byte (no data)
$10F00: ??            .byte (no data)
$10F01: ??            .byte (no data)
$10F02: ??            .byte (no data)
$10F03: ??            .byte (no data)
$10F04: ??            .byte (no data)
$10F05: ??            .byte (no data)
$10F06: ??            .byte (no data)
$10F07: ??            .byte (no data)
$10F08: ??            .byte (no data)
$10F09: ??            .byte (no data)
$10F0A: ??            .byte (no data)
$10F0B: ??            .byte (no data)
$10F0C: ??            .byte (no data)
$10F0D: ??            .byte (no data)
$10F0E: ??            .byte (no data)
$10F0F: ??            .byte (no data)
$10F10: ??            .byte (no data)
$10F11: ??            .byte (no data)
$10F12: ??            .byte (no data)
$10F13: ??            .byte (no data)
$10F14: ??            .byte (no data)
$10F15: ??            .byte (no data)
$10F16: ??            .byte (no data)
$10F17: ??            .byte (no data)
$10F18: ??            .byte (no data)
$10F19: ??            .byte (no data)
$10F1A: ??            .byte (no data)
$10F1B: ??            .byte (no data)
$10F1C: ??            .byte (no data)
$10F1D: ??            .byte (no data)
$10F1E: ??            .byte (no data)
$10F1F: ??            .byte (no data)
$10F20: ??            .byte (no data)
$10F21: ??            .byte (no data)
$10F22: ??            .byte (no data)
$10F23: ??            .byte (no data)
$10F24: ??            .byte (no data)
$10F25: ??            .byte (no data)
$10F26: ??            .byte (no data)
$10F27: ??            .byte (no data)
$10F28: ??            .byte (no data)
$10F29: ??            .byte (no data)
$10F2A: ??            .byte (no data)
$10F2B: ??            .byte (no data)
$10F2C: ??            .byte (no data)
$10F2D: ??            .byte (no data)
$10F2E: ??            .byte (no data)
$10F2F: ??            .byte (no data)
$10F30: ??            .byte (no data)
$10F31: ??            .byte (no data)
$10F32: ??            .byte (no data)
$10F33: ??            .byte (no data)
$10F34: ??            .byte (no data)
$10F35: ??            .byte (no data)
$10F36: ??            .byte (no data)
$10F37: ??            .byte (no data)
$10F38: ??            .byte (no data)
$10F39: ??            .byte (no data)
$10F3A: ??            .byte (no data)
$10F3B: ??            .byte (no data)
$10F3C: ??            .byte (no data)
$10F3D: ??            .byte (no data)
$10F3E: ??            .byte (no data)
$10F3F: ??            .byte (no data)
$10F40: ??            .byte (no data)
$10F41: ??            .byte (no data)
$10F42: ??            .byte (no data)
$10F43: ??            .byte (no data)
$10F44: ??            .byte (no data)
$10F45: ??            .byte (no data)
$10F46: ??            .byte (no data)
$10F47: ??            .byte (no data)
$10F48: ??            .byte (no data)
$10F49: ??            .byte (no data)
$10F4A: ??            .byte (no data)
$10F4B: ??            .byte (no data)
$10F4C: ??            .byte (no data)
$10F4D: ??            .byte (no data)
$10F4E: ??            .byte (no data)
$10F4F: ??            .byte (no data)
$10F50: ??            .byte (no data)
$10F51: ??            .byte (no data)
$10F52: ??            .byte (no data)
$10F53: ??            .byte (no data)
$10F54: ??            .byte (no data)
$10F55: ??            .byte (no data)
$10F56: ??            .byte (no data)
$10F57: ??            .byte (no data)
$10F58: ??            .byte (no data)
$10F59: ??            .byte (no data)
$10F5A: ??            .byte (no data)
$10F5B: ??            .byte (no data)
$10F5C: ??            .byte (no data)
$10F5D: ??            .byte (no data)
$10F5E: ??            .byte (no data)
$10F5F: ??            .byte (no data)
$10F60: ??            .byte (no data)
$10F61: ??            .byte (no data)
$10F62: ??            .byte (no data)
$10F63: ??            .byte (no data)
$10F64: ??            .byte (no data)
$10F65: ??            .byte (no data)
$10F66: ??            .byte (no data)
$10F67: ??            .byte (no data)
$10F68: ??            .byte (no data)
$10F69: ??            .byte (no data)
$10F6A: ??            .byte (no data)
$10F6B: ??            .byte (no data)
$10F6C: ??            .byte (no data)
$10F6D: ??            .byte (no data)
$10F6E: ??            .byte (no data)
$10F6F: ??            .byte (no data)
$10F70: ??            .byte (no data)
$10F71: ??            .byte (no data)
$10F72: ??            .byte (no data)
$10F73: ??            .byte (no data)
$10F74: ??            .byte (no data)
$10F75: ??            .byte (no data)
$10F76: ??            .byte (no data)
$10F77: ??            .byte (no data)
$10F78: ??            .byte (no data)
$10F79: ??            .byte (no data)
$10F7A: ??            .byte (no data)
$10F7B: ??            .byte (no data)
$10F7C: ??            .byte (no data)
$10F7D: ??            .byte (no data)
$10F7E: ??            .byte (no data)
$10F7F: ??            .byte (no data)
$10F80: ??            .byte (no data)
$10F81: ??            .byte (no data)
$10F82: ??            .byte (no data)
$10F83: ??            .byte (no data)
$10F84: ??            .byte (no data)
$10F85: ??            .byte (no data)
$10F86: ??            .byte (no data)
$10F87: ??            .byte (no data)
$10F88: ??            .byte (no data)
$10F89: ??            .byte (no data)
$10F8A: ??            .byte (no data)
$10F8B: ??            .byte (no data)
$10F8C: ??            .byte (no data)
$10F8D: ??            .byte (no data)
$10F8E: ??            .byte (no data)
$10F8F: ??            .byte (no data)
$10F90: ??            .byte (no data)
$10F91: ??            .byte (no data)
$10F92: ??            .byte (no data)
$10F93: ??            .byte (no data)
$10F94: ??            .byte (no data)
$10F95: ??            .byte (no data)
$10F96: ??            .byte (no data)
$10F97: ??            .byte (no data)
$10F98: ??            .byte (no data)
$10F99: ??            .byte (no data)
$10F9A: ??            .byte (no data)
$10F9B: ??            .byte (no data)
$10F9C: ??            .byte (no data)
$10F9D: ??            .byte (no data)
$10F9E: ??            .byte (no data)
$10F9F: ??            .byte (no data)
$10FA0: ??            .byte (no data)
$10FA1: ??            .byte (no data)
$10FA2: ??            .byte (no data)
$10FA3: ??            .byte (no data)
$10FA4: ??            .byte (no data)
$10FA5: ??            .byte (no data)
$10FA6: ??            .byte (no data)
$10FA7: ??            .byte (no data)
$10FA8: ??            .byte (no data)
$10FA9: ??            .byte (no data)
$10FAA: ??            .byte (no data)
$10FAB: ??            .byte (no data)
$10FAC: ??            .byte (no data)
$10FAD: ??            .byte (no data)
$10FAE: ??            .byte (no data)
$10FAF: ??            .byte (no data)
$10FB0: ??            .byte (no data)
$10FB1: ??            .byte (no data)
$10FB2: ??            .byte (no data)
$10FB3: ??            .byte (no data)
$10FB4: ??            .byte (no data)
$10FB5: ??            .byte (no data)
$10FB6: ??            .byte (no data)
$10FB7: ??            .byte (no data)
$10FB8: ??            .byte (no data)
$10FB9: ??            .byte (no data)
$10FBA: ??            .byte (no data)
$10FBB: ??            .byte (no data)
$10FBC: ??            .byte (no data)
$10FBD: ??            .byte (no data)
$10FBE: ??            .byte (no data)
$10FBF: ??            .byte (no data)
$10FC0: ??            .byte (no data)
$10FC1: ??            .byte (no data)
$10FC2: ??            .byte (no data)
$10FC3: ??            .byte (no data)
$10FC4: ??            .byte (no data)
$10FC5: ??            .byte (no data)
$10FC6: ??            .byte (no data)
$10FC7: ??            .byte (no data)
$10FC8: ??            .byte (no data)
$10FC9: ??            .byte (no data)
$10FCA: ??            .byte (no data)
$10FCB: ??            .byte (no data)
$10FCC: ??            .byte (no data)
$10FCD: ??            .byte (no data)
$10FCE: ??            .byte (no data)
$10FCF: ??            .byte (no data)
$10FD0: ??            .byte (no data)
$10FD1: ??            .byte (no data)
$10FD2: ??            .byte (no data)
$10FD3: ??            .byte (no data)
$10FD4: ??            .byte (no data)
$10FD5: ??            .byte (no data)
$10FD6: ??            .byte (no data)
$10FD7: ??            .byte (no data)
$10FD8: ??            .byte (no data)
$10FD9: ??            .byte (no data)
$10FDA: ??            .byte (no data)
$10FDB: ??            .byte (no data)
$10FDC: ??            .byte (no data)
$10FDD: ??            .byte (no data)
$10FDE: ??            .byte (no data)
$10FDF: ??            .byte (no data)
$10FE0: ??            .byte (no data)
$10FE1: ??            .byte (no data)
$10FE2: ??            .byte (no data)
$10FE3: ??            .byte (no data)
$10FE4: ??            .byte (no data)
$10FE5: ??            .byte (no data)
$10FE6: ??            .byte (no data)
$10FE7: ??            .byte (no data)
$10FE8: ??            .byte (no data)
$10FE9: ??            .byte (no data)
$10FEA: ??            .byte (no data)
$10FEB: ??            .byte (no data)
$10FEC: ??            .byte (no data)
$10FED: ??            .byte (no data)
$10FEE: ??            .byte (no data)
$10FEF: ??            .byte (no data)
$10FF0: ??            .byte (no data)
$10FF1: ??            .byte (no data)
$10FF2: ??            .byte (no data)
$10FF3: ??            .byte (no data)
$10FF4: ??            .byte (no data)
$10FF5: ??            .byte (no data)
$10FF6: ??            .byte (no data)
$10FF7: ??            .byte (no data)
$10FF8: ??            .byte (no data)
$10FF9: ??            .byte (no data)
$10FFA: ??            .byte (no data)
$10FFB: ??            .byte (no data)
$10FFC: ??            .byte (no data)
$10FFD: ??            .byte (no data)
$10FFE: ??            .byte (no data)
$10FFF: ??            .byte (no data)
$11000: ??            .byte (no data)
$11001: ??            .byte (no data)
$11002: ??            .byte (no data)
$11003: ??            .byte (no data)
$11004: ??            .byte (no data)
$11005: ??            .byte (no data)
$11006: ??            .byte (no data)
$11007: ??            .byte (no data)
$11008: ??            .byte (no data)
$11009: ??            .byte (no data)
$1100A: ??            .byte (no data)
$1100B: ??            .byte (no data)
$1100C: ??            .byte (no data)
$1100D: ??            .byte (no data)
$1100E: ??            .byte (no data)
$1100F: ??            .byte (no data)
$11010: ??            .byte (no data)
$11011: ??            .byte (no data)
$11012: ??            .byte (no data)
$11013: ??            .byte (no data)
$11014: ??            .byte (no data)
$11015: ??            .byte (no data)
$11016: ??            .byte (no data)
$11017: ??            .byte (no data)
$11018: ??            .byte (no data)
$11019: ??            .byte (no data)
$1101A: ??            .byte (no data)
$1101B: ??            .byte (no data)
$1101C: ??            .byte (no data)
$1101D: ??            .byte (no data)
$1101E: ??            .byte (no data)
$1101F: ??            .byte (no data)
$11020: ??            .byte (no data)
$11021: ??            .byte (no data)
$11022: ??            .byte (no data)
$11023: ??            .byte (no data)
$11024: ??            .byte (no data)
$11025: ??            .byte (no data)
$11026: ??            .byte (no data)
$11027: ??            .byte (no data)
$11028: ??            .byte (no data)
$11029: ??            .byte (no data)
$1102A: ??            .byte (no data)
$1102B: ??            .byte (no data)
$1102C: ??            .byte (no data)
$1102D: ??            .byte (no data)
$1102E: ??            .byte (no data)
$1102F: ??            .byte (no data)
$11030: ??            .byte (no data)
$11031: ??            .byte (no data)
$11032: ??            .byte (no data)
$11033: ??            .byte (no data)
$11034: ??            .byte (no data)
$11035: ??            .byte (no data)
$11036: ??            .byte (no data)
$11037: ??            .byte (no data)
$11038: ??            .byte (no data)
$11039: ??            .byte (no data)
$1103A: ??            .byte (no data)
$1103B: ??            .byte (no data)
$1103C: ??            .byte (no data)
$1103D: ??            .byte (no data)
$1103E: ??            .byte (no data)
$1103F: ??            .byte (no data)
$11040: ??            .byte (no data)
$11041: ??            .byte (no data)
$11042: ??            .byte (no data)
$11043: ??            .byte (no data)
$11044: ??            .byte (no data)
$11045: ??            .byte (no data)
$11046: ??            .byte (no data)
$11047: ??            .byte (no data)
$11048: ??            .byte (no data)
$11049: ??            .byte (no data)
$1104A: ??            .byte (no data)
$1104B: ??            .byte (no data)
$1104C: ??            .byte (no data)
$1104D: ??            .byte (no data)
$1104E: ??            .byte (no data)
$1104F: ??            .byte (no data)
$11050: ??            .byte (no data)
$11051: ??            .byte (no data)
$11052: ??            .byte (no data)
$11053: ??            .byte (no data)
$11054: ??            .byte (no data)
$11055: ??            .byte (no data)
$11056: ??            .byte (no data)
$11057: ??            .byte (no data)
$11058: ??            .byte (no data)
$11059: ??            .byte (no data)
$1105A: ??            .byte (no data)
$1105B: ??            .byte (no data)
$1105C: ??            .byte (no data)
$1105D: ??            .byte (no data)
$1105E: ??            .byte (no data)
$1105F: ??            .byte (no data)
$11060: ??            .byte (no data)
$11061: ??            .byte (no data)
$11062: ??            .byte (no data)
$11063: ??            .byte (no data)
$11064: ??            .byte (no data)
$11065: ??            .byte (no data)
$11066: ??            .byte (no data)
$11067: ??            .byte (no data)
$11068: ??            .byte (no data)
$11069: ??            .byte (no data)
$1106A: ??            .byte (no data)
$1106B: ??            .byte (no data)
$1106C: ??            .byte (no data)
$1106D: ??            .byte (no data)
$1106E: ??            .byte (no data)
$1106F: ??            .byte (no data)
$11070: ??            .byte (no data)
$11071: ??            .byte (no data)
$11072: ??            .byte (no data)
$11073: ??            .byte (no data)
$11074: ??            .byte (no data)
$11075: ??            .byte (no data)
$11076: ??            .byte (no data)
$11077: ??            .byte (no data)
$11078: ??            .byte (no data)
$11079: ??            .byte (no data)
$1107A: ??            .byte (no data)
$1107B: ??            .byte (no data)
$1107C: ??            .byte (no data)
$1107D: ??            .byte (no data)
$1107E: ??            .byte (no data)
$1107F: ??            .byte (no data)
$11080: ??            .byte (no data)
$11081: ??            .byte (no data)
$11082: ??            .byte (no data)
$11083: ??            .byte (no data)
$11084: ??            .byte (no data)
$11085: ??            .byte (no data)
$11086: ??            .byte (no data)
$11087: ??            .byte (no data)
$11088: ??            .byte (no data)
$11089: ??            .byte (no data)
$1108A: ??            .byte (no data)
$1108B: ??            .byte (no data)
$1108C: ??            .byte (no data)
$1108D: ??            .byte (no data)
$1108E: ??            .byte (no data)
$1108F: ??            .byte (no data)
$11090: ??            .byte (no data)
$11091: ??            .byte (no data)
$11092: ??            .byte (no data)
$11093: ??            .byte (no data)
$11094: ??            .byte (no data)
$11095: ??            .byte (no data)
$11096: ??            .byte (no data)
$11097: ??            .byte (no data)
$11098: ??            .byte (no data)
$11099: ??            .byte (no data)
$1109A: ??            .byte (no data)
$1109B: ??            .byte (no data)
$1109C: ??            .byte (no data)
$1109D: ??            .byte (no data)
$1109E: ??            .byte (no data)
$1109F: ??            .byte (no data)
$110A0: ??            .byte (no data)
$110A1: ??            .byte (no data)
$110A2: ??            .byte (no data)
$110A3: ??            .byte (no data)
$110A4: ??            .byte (no data)
$110A5: ??            .byte (no data)
$110A6: ??            .byte (no data)
$110A7: ??            .byte (no data)
$110A8: ??            .byte (no data)
$110A9: ??            .byte (no data)
$110AA: ??            .byte (no data)
$110AB: ??            .byte (no data)
$110AC: ??            .byte (no data)
$110AD: ??            .byte (no data)
$110AE: ??            .byte (no data)
$110AF: ??            .byte (no data)
$110B0: ??            .byte (no data)
$110B1: ??            .byte (no data)
$110B2: ??            .byte (no data)
$110B3: ??            .byte (no data)
$110B4: ??            .byte (no data)
$110B5: ??            .byte (no data)
$110B6: ??            .byte (no data)
$110B7: ??            .byte (no data)
$110B8: ??            .byte (no data)
$110B9: ??            .byte (no data)
$110BA: ??            .byte (no data)
$110BB: ??            .byte (no data)
$110BC: ??            .byte (no data)
$110BD: ??            .byte (no data)
$110BE: ??            .byte (no data)
$110BF: ??            .byte (no data)
$110C0: ??            .byte (no data)
$110C1: ??            .byte (no data)
$110C2: ??            .byte (no data)
$110C3: ??            .byte (no data)
$110C4: ??            .byte (no data)
$110C5: ??            .byte (no data)
$110C6: ??            .byte (no data)
$110C7: ??            .byte (no data)
$110C8: ??            .byte (no data)
$110C9: ??            .byte (no data)
$110CA: ??            .byte (no data)
$110CB: ??            .byte (no data)
$110CC: ??            .byte (no data)
$110CD: ??            .byte (no data)
$110CE: ??            .byte (no data)
$110CF: ??            .byte (no data)
$110D0: ??            .byte (no data)
$110D1: ??            .byte (no data)
$110D2: ??            .byte (no data)
$110D3: ??            .byte (no data)
$110D4: ??            .byte (no data)
$110D5: ??            .byte (no data)
$110D6: ??            .byte (no data)
$110D7: ??            .byte (no data)
$110D8: ??            .byte (no data)
$110D9: ??            .byte (no data)
$110DA: ??            .byte (no data)
$110DB: ??            .byte (no data)
$110DC: ??            .byte (no data)
$110DD: ??            .byte (no data)
$110DE: ??            .byte (no data)
$110DF: ??            .byte (no data)
$110E0: ??            .byte (no data)
$110E1: ??            .byte (no data)
$110E2: ??            .byte (no data)
$110E3: ??            .byte (no data)
$110E4: ??            .byte (no data)
$110E5: ??            .byte (no data)
$110E6: ??            .byte (no data)
$110E7: ??            .byte (no data)
$110E8: ??            .byte (no data)
$110E9: ??            .byte (no data)
$110EA: ??            .byte (no data)
$110EB: ??            .byte (no data)
$110EC: ??            .byte (no data)
$110ED: ??            .byte (no data)
$110EE: ??            .byte (no data)
$110EF: ??            .byte (no data)
$110F0: ??            .byte (no data)
$110F1: ??            .byte (no data)
$110F2: ??            .byte (no data)
$110F3: ??            .byte (no data)
$110F4: ??            .byte (no data)
$110F5: ??            .byte (no data)
$110F6: ??            .byte (no data)
$110F7: ??            .byte (no data)
$110F8: ??            .byte (no data)
$110F9: ??            .byte (no data)
$110FA: ??            .byte (no data)
$110FB: ??            .byte (no data)
$110FC: ??            .byte (no data)
$110FD: ??            .byte (no data)
$110FE: ??            .byte (no data)
$110FF: ??            .byte (no data)
$11100: ??            .byte (no data)
$11101: ??            .byte (no data)
$11102: ??            .byte (no data)
$11103: ??            .byte (no data)
$11104: ??            .byte (no data)
$11105: ??            .byte (no data)
$11106: ??            .byte (no data)
$11107: ??            .byte (no data)
$11108: ??            .byte (no data)
$11109: ??            .byte (no data)
$1110A: ??            .byte (no data)
$1110B: ??            .byte (no data)
$1110C: ??            .byte (no data)
$1110D: ??            .byte (no data)
$1110E: ??            .byte (no data)
$1110F: ??            .byte (no data)
$11110: ??            .byte (no data)
$11111: ??            .byte (no data)
$11112: ??            .byte (no data)
$11113: ??            .byte (no data)
$11114: ??            .byte (no data)
$11115: ??            .byte (no data)
$11116: ??            .byte (no data)
$11117: ??            .byte (no data)
$11118: ??            .byte (no data)
$11119: ??            .byte (no data)
$1111A: ??            .byte (no data)
$1111B: ??            .byte (no data)
$1111C: ??            .byte (no data)
$1111D: ??            .byte (no data)
$1111E: ??            .byte (no data)
$1111F: ??            .byte (no data)
$11120: ??            .byte (no data)
$11121: ??            .byte (no data)
$11122: ??            .byte (no data)
$11123: ??            .byte (no data)
$11124: ??            .byte (no data)
$11125: ??            .byte (no data)
$11126: ??            .byte (no data)
$11127: ??            .byte (no data)
$11128: ??            .byte (no data)
$11129: ??            .byte (no data)
$1112A: ??            .byte (no data)
$1112B: ??            .byte (no data)
$1112C: ??            .byte (no data)
$1112D: ??            .byte (no data)
$1112E: ??            .byte (no data)
$1112F: ??            .byte (no data)
$11130: ??            .byte (no data)
$11131: ??            .byte (no data)
$11132: ??            .byte (no data)
$11133: ??            .byte (no data)
$11134: ??            .byte (no data)
$11135: ??            .byte (no data)
$11136: ??            .byte (no data)
$11137: ??            .byte (no data)
$11138: ??            .byte (no data)
$11139: ??            .byte (no data)
$1113A: ??            .byte (no data)
$1113B: ??            .byte (no data)
$1113C: ??            .byte (no data)
$1113D: ??            .byte (no data)
$1113E: ??            .byte (no data)
$1113F: ??            .byte (no data)
$11140: ??            .byte (no data)
$11141: ??            .byte (no data)
$11142: ??            .byte (no data)
$11143: ??            .byte (no data)
$11144: ??            .byte (no data)
$11145: ??            .byte (no data)
$11146: ??            .byte (no data)
$11147: ??            .byte (no data)
$11148: ??            .byte (no data)
$11149: ??            .byte (no data)
$1114A: ??            .byte (no data)
$1114B: ??            .byte (no data)
$1114C: ??            .byte (no data)
$1114D: ??            .byte (no data)
$1114E: ??            .byte (no data)
$1114F: ??            .byte (no data)
$11150: ??            .byte (no data)
$11151: ??            .byte (no data)
$11152: ??            .byte (no data)
$11153: ??            .byte (no data)
$11154: ??            .byte (no data)
$11155: ??            .byte (no data)
$11156: ??            .byte (no data)
$11157: ??            .byte (no data)
$11158: ??            .byte (no data)
$11159: ??            .byte (no data)
$1115A: ??            .byte (no data)
$1115B: ??            .byte (no data)
$1115C: ??            .byte (no data)
$1115D: ??            .byte (no data)
$1115E: ??            .byte (no data)
$1115F: ??            .byte (no data)
$11160: ??            .byte (no data)
$11161: ??            .byte (no data)
$11162: ??            .byte (no data)
$11163: ??            .byte (no data)
$11164: ??            .byte (no data)
$11165: ??            .byte (no data)
$11166: ??            .byte (no data)
$11167: ??            .byte (no data)
$11168: ??            .byte (no data)
$11169: ??            .byte (no data)
$1116A: ??            .byte (no data)
$1116B: ??            .byte (no data)
$1116C: ??            .byte (no data)
$1116D: ??            .byte (no data)
$1116E: ??            .byte (no data)
$1116F: ??            .byte (no data)
$11170: ??            .byte (no data)
$11171: ??            .byte (no data)
$11172: ??            .byte (no data)
$11173: ??            .byte (no data)
$11174: ??            .byte (no data)
$11175: ??            .byte (no data)
$11176: ??            .byte (no data)
$11177: ??            .byte (no data)
$11178: ??            .byte (no data)
$11179: ??            .byte (no data)
$1117A: ??            .byte (no data)
$1117B: ??            .byte (no data)
$1117C: ??            .byte (no data)
$1117D: ??            .byte (no data)
$1117E: ??            .byte (no data)
$1117F: ??            .byte (no data)
$11180: ??            .byte (no data)
$11181: ??            .byte (no data)
$11182: ??            .byte (no data)
$11183: ??            .byte (no data)
$11184: ??            .byte (no data)
$11185: ??            .byte (no data)
$11186: ??            .byte (no data)
$11187: ??            .byte (no data)
$11188: ??            .byte (no data)
$11189: ??            .byte (no data)
$1118A: ??            .byte (no data)
$1118B: ??            .byte (no data)
$1118C: ??            .byte (no data)
$1118D: ??            .byte (no data)
$1118E: ??            .byte (no data)
$1118F: ??            .byte (no data)
$11190: ??            .byte (no data)
$11191: ??            .byte (no data)
$11192: ??            .byte (no data)
$11193: ??            .byte (no data)
$11194: ??            .byte (no data)
$11195: ??            .byte (no data)
$11196: ??            .byte (no data)
$11197: ??            .byte (no data)
$11198: ??            .byte (no data)
$11199: ??            .byte (no data)
$1119A: ??            .byte (no data)
$1119B: ??            .byte (no data)
$1119C: ??            .byte (no data)
$1119D: ??            .byte (no data)
$1119E: ??            .byte (no data)
$1119F: ??            .byte (no data)
$111A0: ??            .byte (no data)
$111A1: ??            .byte (no data)
$111A2: ??            .byte (no data)
$111A3: ??            .byte (no data)
$111A4: ??            .byte (no data)
$111A5: ??            .byte (no data)
$111A6: ??            .byte (no data)
$111A7: ??            .byte (no data)
$111A8: ??            .byte (no data)
$111A9: ??            .byte (no data)
$111AA: ??            .byte (no data)
$111AB: ??            .byte (no data)
$111AC: ??            .byte (no data)
$111AD: ??            .byte (no data)
$111AE: ??            .byte (no data)
$111AF: ??            .byte (no data)
$111B0: ??            .byte (no data)
$111B1: ??            .byte (no data)
$111B2: ??            .byte (no data)
$111B3: ??            .byte (no data)
$111B4: ??            .byte (no data)
$111B5: ??            .byte (no data)
$111B6: ??            .byte (no data)
$111B7: ??            .byte (no data)
$111B8: ??            .byte (no data)
$111B9: ??            .byte (no data)
$111BA: ??            .byte (no data)
$111BB: ??            .byte (no data)
$111BC: ??            .byte (no data)
$111BD: ??            .byte (no data)
$111BE: ??            .byte (no data)
$111BF: ??            .byte (no data)
$111C0: ??            .byte (no data)
$111C1: ??            .byte (no data)
$111C2: ??            .byte (no data)
$111C3: ??            .byte (no data)
$111C4: ??            .byte (no data)
$111C5: ??            .byte (no data)
$111C6: ??            .byte (no data)
$111C7: ??            .byte (no data)
$111C8: ??            .byte (no data)
$111C9: ??            .byte (no data)
$111CA: ??            .byte (no data)
$111CB: ??            .byte (no data)
$111CC: ??            .byte (no data)
$111CD: ??            .byte (no data)
$111CE: ??            .byte (no data)
$111CF: ??            .byte (no data)
$111D0: ??            .byte (no data)
$111D1: ??            .byte (no data)
$111D2: ??            .byte (no data)
$111D3: ??            .byte (no data)
$111D4: ??            .byte (no data)
$111D5: ??            .byte (no data)
$111D6: ??            .byte (no data)
$111D7: ??            .byte (no data)
$111D8: ??            .byte (no data)
$111D9: ??            .byte (no data)
$111DA: ??            .byte (no data)
$111DB: ??            .byte (no data)
$111DC: ??            .byte (no data)
$111DD: ??            .byte (no data)
$111DE: ??            .byte (no data)
$111DF: ??            .byte (no data)
$111E0: ??            .byte (no data)
$111E1: ??            .byte (no data)
$111E2: ??            .byte (no data)
$111E3: ??            .byte (no data)
$111E4: ??            .byte (no data)
$111E5: ??            .byte (no data)
$111E6: ??            .byte (no data)
$111E7: ??            .byte (no data)
$111E8: ??            .byte (no data)
$111E9: ??            .byte (no data)
$111EA: ??            .byte (no data)
$111EB: ??            .byte (no data)
$111EC: ??            .byte (no data)
$111ED: ??            .byte (no data)
$111EE: ??            .byte (no data)
$111EF: ??            .byte (no data)
$111F0: ??            .byte (no data)
$111F1: ??            .byte (no data)
$111F2: ??            .byte (no data)
$111F3: ??            .byte (no data)
$111F4: ??            .byte (no data)
$111F5: ??            .byte (no data)
$111F6: ??            .byte (no data)
$111F7: ??            .byte (no data)
$111F8: ??            .byte (no data)
$111F9: ??            .byte (no data)
$111FA: ??            .byte (no data)
$111FB: ??            .byte (no data)
$111FC: ??            .byte (no data)
$111FD: ??            .byte (no data)
$111FE: ??            .byte (no data)
$111FF: ??            .byte (no data)
$11200: ??            .byte (no data)
$11201: ??            .byte (no data)
$11202: ??            .byte (no data)
$11203: ??            .byte (no data)
$11204: ??            .byte (no data)
$11205: ??            .byte (no data)
$11206: ??            .byte (no data)
$11207: ??            .byte (no data)
$11208: ??            .byte (no data)
$11209: ??            .byte (no data)
$1120A: ??            .byte (no data)
$1120B: ??            .byte (no data)
$1120C: ??            .byte (no data)
$1120D: ??            .byte (no data)
$1120E: ??            .byte (no data)
$1120F: ??            .byte (no data)
$11210: ??            .byte (no data)
$11211: ??            .byte (no data)
$11212: ??            .byte (no data)
$11213: ??            .byte (no data)
$11214: ??            .byte (no data)
$11215: ??            .byte (no data)
$11216: ??            .byte (no data)
$11217: ??            .byte (no data)
$11218: ??            .byte (no data)
$11219: ??            .byte (no data)
$1121A: ??            .byte (no data)
$1121B: ??            .byte (no data)
$1121C: ??            .byte (no data)
$1121D: ??            .byte (no data)
$1121E: ??            .byte (no data)
$1121F: ??            .byte (no data)
$11220: ??            .byte (no data)
$11221: ??            .byte (no data)
$11222: ??            .byte (no data)
$11223: ??            .byte (no data)
$11224: ??            .byte (no data)
$11225: ??            .byte (no data)
$11226: ??            .byte (no data)
$11227: ??            .byte (no data)
$11228: ??            .byte (no data)
$11229: ??            .byte (no data)
$1122A: ??            .byte (no data)
$1122B: ??            .byte (no data)
$1122C: ??            .byte (no data)
$1122D: ??            .byte (no data)
$1122E: ??            .byte (no data)
$1122F: ??            .byte (no data)
$11230: ??            .byte (no data)
$11231: ??            .byte (no data)
$11232: ??            .byte (no data)
$11233: ??            .byte (no data)
$11234: ??            .byte (no data)
$11235: ??            .byte (no data)
$11236: ??            .byte (no data)
$11237: ??            .byte (no data)
$11238: ??            .byte (no data)
$11239: ??            .byte (no data)
$1123A: ??            .byte (no data)
$1123B: ??            .byte (no data)
$1123C: ??            .byte (no data)
$1123D: ??            .byte (no data)
$1123E: ??            .byte (no data)
$1123F: ??            .byte (no data)
$11240: ??            .byte (no data)
$11241: ??            .byte (no data)
$11242: ??            .byte (no data)
$11243: ??            .byte (no data)
$11244: ??            .byte (no data)
$11245: ??            .byte (no data)
$11246: ??            .byte (no data)
$11247: ??            .byte (no data)
$11248: ??            .byte (no data)
$11249: ??            .byte (no data)
$1124A: ??            .byte (no data)
$1124B: ??            .byte (no data)
$1124C: ??            .byte (no data)
$1124D: ??            .byte (no data)
$1124E: ??            .byte (no data)
$1124F: ??            .byte (no data)
$11250: ??            .byte (no data)
$11251: ??            .byte (no data)
$11252: ??            .byte (no data)
$11253: ??            .byte (no data)
$11254: ??            .byte (no data)
$11255: ??            .byte (no data)
$11256: ??            .byte (no data)
$11257: ??            .byte (no data)
$11258: ??            .byte (no data)
$11259: ??            .byte (no data)
$1125A: ??            .byte (no data)
$1125B: ??            .byte (no data)
$1125C: ??            .byte (no data)
$1125D: ??            .byte (no data)
$1125E: ??            .byte (no data)
$1125F: ??            .byte (no data)
$11260: ??            .byte (no data)
$11261: ??            .byte (no data)
$11262: ??            .byte (no data)
$11263: ??            .byte (no data)
$11264: ??            .byte (no data)
$11265: ??            .byte (no data)
$11266: ??            .byte (no data)
$11267: ??            .byte (no data)
$11268: ??            .byte (no data)
$11269: ??            .byte (no data)
$1126A: ??            .byte (no data)
$1126B: ??            .byte (no data)
$1126C: ??            .byte (no data)
$1126D: ??            .byte (no data)
$1126E: ??            .byte (no data)
$1126F: ??            .byte (no data)
$11270: ??            .byte (no data)
$11271: ??            .byte (no data)
$11272: ??            .byte (no data)
$11273: ??            .byte (no data)
$11274: ??            .byte (no data)
$11275: ??            .byte (no data)
$11276: ??            .byte (no data)
$11277: ??            .byte (no data)
$11278: ??            .byte (no data)
$11279: ??            .byte (no data)
$1127A: ??            .byte (no data)
$1127B: ??            .byte (no data)
$1127C: ??            .byte (no data)
$1127D: ??            .byte (no data)
$1127E: ??            .byte (no data)
$1127F: ??            .byte (no data)
$11280: ??            .byte (no data)
$11281: ??            .byte (no data)
$11282: ??            .byte (no data)
$11283: ??            .byte (no data)
$11284: ??            .byte (no data)
$11285: ??            .byte (no data)
$11286: ??            .byte (no data)
$11287: ??            .byte (no data)
$11288: ??            .byte (no data)
$11289: ??            .byte (no data)
$1128A: ??            .byte (no data)
$1128B: ??            .byte (no data)
$1128C: ??            .byte (no data)
$1128D: ??            .byte (no data)
$1128E: ??            .byte (no data)
$1128F: ??            .byte (no data)
$11290: ??            .byte (no data)
$11291: ??            .byte (no data)
$11292: ??            .byte (no data)
$11293: ??            .byte (no data)
$11294: ??            .byte (no data)
$11295: ??            .byte (no data)
$11296: ??            .byte (no data)
$11297: ??            .byte (no data)
$11298: ??            .byte (no data)
$11299: ??            .byte (no data)
$1129A: ??            .byte (no data)
$1129B: ??            .byte (no data)
$1129C: ??            .byte (no data)
$1129D: ??            .byte (no data)
$1129E: ??            .byte (no data)
$1129F: ??            .byte (no data)
$112A0: ??            .byte (no data)
$112A1: ??            .byte (no data)
$112A2: ??            .byte (no data)
$112A3: ??            .byte (no data)
$112A4: ??            .byte (no data)
$112A5: ??            .byte (no data)
$112A6: ??            .byte (no data)
$112A7: ??            .byte (no data)
$112A8: ??            .byte (no data)
$112A9: ??            .byte (no data)
$112AA: ??            .byte (no data)
$112AB: ??            .byte (no data)
$112AC: ??            .byte (no data)
$112AD: ??            .byte (no data)
$112AE: ??            .byte (no data)
$112AF: ??            .byte (no data)
$112B0: ??            .byte (no data)
$112B1: ??            .byte (no data)
$112B2: ??            .byte (no data)
$112B3: ??            .byte (no data)
$112B4: ??            .byte (no data)
$112B5: ??            .byte (no data)
$112B6: ??            .byte (no data)
$112B7: ??            .byte (no data)
$112B8: ??            .byte (no data)
$112B9: ??            .byte (no data)
$112BA: ??            .byte (no data)
$112BB: ??            .byte (no data)
$112BC: ??            .byte (no data)
$112BD: ??            .byte (no data)
$112BE: ??            .byte (no data)
$112BF: ??            .byte (no data)
$112C0: ??            .byte (no data)
$112C1: ??            .byte (no data)
$112C2: ??            .byte (no data)
$112C3: ??            .byte (no data)
$112C4: ??            .byte (no data)
$112C5: ??            .byte (no data)
$112C6: ??            .byte (no data)
$112C7: ??            .byte (no data)
$112C8: ??            .byte (no data)
$112C9: ??            .byte (no data)
$112CA: ??            .byte (no data)
$112CB: ??            .byte (no data)
$112CC: ??            .byte (no data)
$112CD: ??            .byte (no data)
$112CE: ??            .byte (no data)
$112CF: ??            .byte (no data)
$112D0: ??            .byte (no data)
$112D1: ??            .byte (no data)
$112D2: ??            .byte (no data)
$112D3: ??            .byte (no data)
$112D4: ??            .byte (no data)
$112D5: ??            .byte (no data)
$112D6: ??            .byte (no data)
$112D7: ??            .byte (no data)
$112D8: ??            .byte (no data)
$112D9: ??            .byte (no data)
$112DA: ??            .byte (no data)
$112DB: ??            .byte (no data)
$112DC: ??            .byte (no data)
$112DD: ??            .byte (no data)
$112DE: ??            .byte (no data)
$112DF: ??            .byte (no data)
$112E0: ??            .byte (no data)
$112E1: ??            .byte (no data)
$112E2: ??            .byte (no data)
$112E3: ??            .byte (no data)
$112E4: ??            .byte (no data)
$112E5: ??            .byte (no data)
$112E6: ??            .byte (no data)
$112E7: ??            .byte (no data)
$112E8: ??            .byte (no data)
$112E9: ??            .byte (no data)
$112EA: ??            .byte (no data)
$112EB: ??            .byte (no data)
$112EC: ??            .byte (no data)
$112ED: ??            .byte (no data)
$112EE: ??            .byte (no data)
$112EF: ??            .byte (no data)
$112F0: ??            .byte (no data)
$112F1: ??            .byte (no data)
$112F2: ??            .byte (no data)
$112F3: ??            .byte (no data)
$112F4: ??            .byte (no data)
$112F5: ??            .byte (no data)
$112F6: ??            .byte (no data)
$112F7: ??            .byte (no data)
$112F8: ??            .byte (no data)
$112F9: ??            .byte (no data)
$112FA: ??            .byte (no data)
$112FB: ??            .byte (no data)
$112FC: ??            .byte (no data)
$112FD: ??            .byte (no data)
$112FE: ??            .byte (no data)
$112FF: ??            .byte (no data)
$11300: ??            .byte (no data)
$11301: ??            .byte (no data)
$11302: ??            .byte (no data)
$11303: ??            .byte (no data)
$11304: ??            .byte (no data)
$11305: ??            .byte (no data)
$11306: ??            .byte (no data)
$11307: ??            .byte (no data)
$11308: ??            .byte (no data)
$11309: ??            .byte (no data)
$1130A: ??            .byte (no data)
$1130B: ??            .byte (no data)
$1130C: ??            .byte (no data)
$1130D: ??            .byte (no data)
$1130E: ??            .byte (no data)
$1130F: ??            .byte (no data)
$11310: ??            .byte (no data)
$11311: ??            .byte (no data)
$11312: ??            .byte (no data)
$11313: ??            .byte (no data)
$11314: ??            .byte (no data)
$11315: ??            .byte (no data)
$11316: ??            .byte (no data)
$11317: ??            .byte (no data)
$11318: ??            .byte (no data)
$11319: ??            .byte (no data)
$1131A: ??            .byte (no data)
$1131B: ??            .byte (no data)
$1131C: ??            .byte (no data)
$1131D: ??            .byte (no data)
$1131E: ??            .byte (no data)
$1131F: ??            .byte (no data)
$11320: ??            .byte (no data)
$11321: ??            .byte (no data)
$11322: ??            .byte (no data)
$11323: ??            .byte (no data)
$11324: ??            .byte (no data)
$11325: ??            .byte (no data)
$11326: ??            .byte (no data)
$11327: ??            .byte (no data)
$11328: ??            .byte (no data)
$11329: ??            .byte (no data)
$1132A: ??            .byte (no data)
$1132B: ??            .byte (no data)
$1132C: ??            .byte (no data)
$1132D: ??            .byte (no data)
$1132E: ??            .byte (no data)
$1132F: ??            .byte (no data)
$11330: ??            .byte (no data)
$11331: ??            .byte (no data)
$11332: ??            .byte (no data)
$11333: ??            .byte (no data)
$11334: ??            .byte (no data)
$11335: ??            .byte (no data)
$11336: ??            .byte (no data)
$11337: ??            .byte (no data)
$11338: ??            .byte (no data)
$11339: ??            .byte (no data)
$1133A: ??            .byte (no data)
$1133B: ??            .byte (no data)
$1133C: ??            .byte (no data)
$1133D: ??            .byte (no data)
$1133E: ??            .byte (no data)
$1133F: ??            .byte (no data)
$11340: ??            .byte (no data)
$11341: ??            .byte (no data)
$11342: ??            .byte (no data)
$11343: ??            .byte (no data)
$11344: ??            .byte (no data)
$11345: ??            .byte (no data)
$11346: ??            .byte (no data)
$11347: ??            .byte (no data)
$11348: ??            .byte (no data)
$11349: ??            .byte (no data)
$1134A: ??            .byte (no data)
$1134B: ??            .byte (no data)
$1134C: ??            .byte (no data)
$1134D: ??            .byte (no data)
$1134E: ??            .byte (no data)
$1134F: ??            .byte (no data)
$11350: ??            .byte (no data)
$11351: ??            .byte (no data)
$11352: ??            .byte (no data)
$11353: ??            .byte (no data)
$11354: ??            .byte (no data)
$11355: ??            .byte (no data)
$11356: ??            .byte (no data)
$11357: ??            .byte (no data)
$11358: ??            .byte (no data)
$11359: ??            .byte (no data)
$1135A: ??            .byte (no data)
$1135B: ??            .byte (no data)
$1135C: ??            .byte (no data)
$1135D: ??            .byte (no data)
$1135E: ??            .byte (no data)
$1135F: ??            .byte (no data)
$11360: ??            .byte (no data)
$11361: ??            .byte (no data)
$11362: ??            .byte (no data)
$11363: ??            .byte (no data)
$11364: ??            .byte (no data)
$11365: ??            .byte (no data)
$11366: ??            .byte (no data)
$11367: ??            .byte (no data)
$11368: ??            .byte (no data)
$11369: ??            .byte (no data)
$1136A: ??            .byte (no data)
$1136B: ??            .byte (no data)
$1136C: ??            .byte (no data)
$1136D: ??            .byte (no data)
$1136E: ??            .byte (no data)
$1136F: ??            .byte (no data)
$11370: ??            .byte (no data)
$11371: ??            .byte (no data)
$11372: ??            .byte (no data)
$11373: ??            .byte (no data)
$11374: ??            .byte (no data)
$11375: ??            .byte (no data)
$11376: ??            .byte (no data)
$11377: ??            .byte (no data)
$11378: ??            .byte (no data)
$11379: ??            .byte (no data)
$1137A: ??            .byte (no data)
$1137B: ??            .byte (no data)
$1137C: ??            .byte (no data)
$1137D: ??            .byte (no data)
$1137E: ??            .byte (no data)
$1137F: ??            .byte (no data)
$11380: ??            .byte (no data)
$11381: ??            .byte (no data)
$11382: ??            .byte (no data)
$11383: ??            .byte (no data)
$11384: ??            .byte (no data)
$11385: ??            .byte (no data)
$11386: ??            .byte (no data)
$11387: ??            .byte (no data)
$11388: ??            .byte (no data)
$11389: ??            .byte (no data)
$1138A: ??            .byte (no data)
$1138B: ??            .byte (no data)
$1138C: ??            .byte (no data)
$1138D: ??            .byte (no data)
$1138E: ??            .byte (no data)
$1138F: ??            .byte (no data)
$11390: ??            .byte (no data)
$11391: ??            .byte (no data)
$11392: ??            .byte (no data)
$11393: ??            .byte (no data)
$11394: ??            .byte (no data)
$11395: ??            .byte (no data)
$11396: ??            .byte (no data)
$11397: ??            .byte (no data)
$11398: ??            .byte (no data)
$11399: ??            .byte (no data)
$1139A: ??            .byte (no data)
$1139B: ??            .byte (no data)
$1139C: ??            .byte (no data)
$1139D: ??            .byte (no data)
$1139E: ??            .byte (no data)
$1139F: ??            .byte (no data)
$113A0: ??            .byte (no data)
$113A1: ??            .byte (no data)
$113A2: ??            .byte (no data)
$113A3: ??            .byte (no data)
$113A4: ??            .byte (no data)
$113A5: ??            .byte (no data)
$113A6: ??            .byte (no data)
$113A7: ??            .byte (no data)
$113A8: ??            .byte (no data)
$113A9: ??            .byte (no data)
$113AA: ??            .byte (no data)
$113AB: ??            .byte (no data)
$113AC: ??            .byte (no data)
$113AD: ??            .byte (no data)
$113AE: ??            .byte (no data)
$113AF: ??            .byte (no data)
$113B0: ??            .byte (no data)
$113B1: ??            .byte (no data)
$113B2: ??            .byte (no data)
$113B3: ??            .byte (no data)
$113B4: ??            .byte (no data)
$113B5: ??            .byte (no data)
$113B6: ??            .byte (no data)
$113B7: ??            .byte (no data)
$113B8: ??            .byte (no data)
$113B9: ??            .byte (no data)
$113BA: ??            .byte (no data)
$113BB: ??            .byte (no data)
$113BC: ??            .byte (no data)
$113BD: ??            .byte (no data)
$113BE: ??            .byte (no data)
$113BF: ??            .byte (no data)
$113C0: ??            .byte (no data)
$113C1: ??            .byte (no data)
$113C2: ??            .byte (no data)
$113C3: ??            .byte (no data)
$113C4: ??            .byte (no data)
$113C5: ??            .byte (no data)
$113C6: ??            .byte (no data)
$113C7: ??            .byte (no data)
$113C8: ??            .byte (no data)
$113C9: ??            .byte (no data)
$113CA: ??            .byte (no data)
$113CB: ??            .byte (no data)
$113CC: ??            .byte (no data)
$113CD: ??            .byte (no data)
$113CE: ??            .byte (no data)
$113CF: ??            .byte (no data)
$113D0: ??            .byte (no data)
$113D1: ??            .byte (no data)
$113D2: ??            .byte (no data)
$113D3: ??            .byte (no data)
$113D4: ??            .byte (no data)
$113D5: ??            .byte (no data)
$113D6: ??            .byte (no data)
$113D7: ??            .byte (no data)
$113D8: ??            .byte (no data)
$113D9: ??            .byte (no data)
$113DA: ??            .byte (no data)
$113DB: ??            .byte (no data)
$113DC: ??            .byte (no data)
$113DD: ??            .byte (no data)
$113DE: ??            .byte (no data)
$113DF: ??            .byte (no data)
$113E0: ??            .byte (no data)
$113E1: ??            .byte (no data)
$113E2: ??            .byte (no data)
$113E3: ??            .byte (no data)
$113E4: ??            .byte (no data)
$113E5: ??            .byte (no data)
$113E6: ??            .byte (no data)
$113E7: ??            .byte (no data)
$113E8: ??            .byte (no data)
$113E9: ??            .byte (no data)
$113EA: ??            .byte (no data)
$113EB: ??            .byte (no data)
$113EC: ??            .byte (no data)
$113ED: ??            .byte (no data)
$113EE: ??            .byte (no data)
$113EF: ??            .byte (no data)
$113F0: ??            .byte (no data)
$113F1: ??            .byte (no data)
$113F2: ??            .byte (no data)
$113F3: ??            .byte (no data)
$113F4: ??            .byte (no data)
$113F5: ??            .byte (no data)
$113F6: ??            .byte (no data)
$113F7: ??            .byte (no data)
$113F8: ??            .byte (no data)
$113F9: ??            .byte (no data)
$113FA: ??            .byte (no data)
$113FB: ??            .byte (no data)
$113FC: ??            .byte (no data)
$113FD: ??            .byte (no data)
$113FE: ??            .byte (no data)
$113FF: ??            .byte (no data)
$11400: ??            .byte (no data)
$11401: ??            .byte (no data)
$11402: ??            .byte (no data)
$11403: ??            .byte (no data)
$11404: ??            .byte (no data)
$11405: ??            .byte (no data)
$11406: ??            .byte (no data)
$11407: ??            .byte (no data)
$11408: ??            .byte (no data)
$11409: ??            .byte (no data)
$1140A: ??            .byte (no data)
$1140B: ??            .byte (no data)
$1140C: ??            .byte (no data)
$1140D: ??            .byte (no data)
$1140E: ??            .byte (no data)
$1140F: ??            .byte (no data)
$11410: ??            .byte (no data)
$11411: ??            .byte (no data)
$11412: ??            .byte (no data)
$11413: ??            .byte (no data)
$11414: ??            .byte (no data)
$11415: ??            .byte (no data)
$11416: ??            .byte (no data)
$11417: ??            .byte (no data)
$11418: ??            .byte (no data)
$11419: ??            .byte (no data)
$1141A: ??            .byte (no data)
$1141B: ??            .byte (no data)
$1141C: ??            .byte (no data)
$1141D: ??            .byte (no data)
$1141E: ??            .byte (no data)
$1141F: ??            .byte (no data)
$11420: ??            .byte (no data)
$11421: ??            .byte (no data)
$11422: ??            .byte (no data)
$11423: ??            .byte (no data)
$11424: ??            .byte (no data)
$11425: ??            .byte (no data)
$11426: ??            .byte (no data)
$11427: ??            .byte (no data)
$11428: ??            .byte (no data)
$11429: ??            .byte (no data)
$1142A: ??            .byte (no data)
$1142B: ??            .byte (no data)
$1142C: ??            .byte (no data)
$1142D: ??            .byte (no data)
$1142E: ??            .byte (no data)
$1142F: ??            .byte (no data)
$11430: ??            .byte (no data)
$11431: ??            .byte (no data)
$11432: ??            .byte (no data)
$11433: ??            .byte (no data)
$11434: ??            .byte (no data)
$11435: ??            .byte (no data)
$11436: ??            .byte (no data)
$11437: ??            .byte (no data)
$11438: ??            .byte (no data)
$11439: ??            .byte (no data)
$1143A: ??            .byte (no data)
$1143B: ??            .byte (no data)
$1143C: ??            .byte (no data)
$1143D: ??            .byte (no data)
$1143E: ??            .byte (no data)
$1143F: ??            .byte (no data)
$11440: ??            .byte (no data)
$11441: ??            .byte (no data)
$11442: ??            .byte (no data)
$11443: ??            .byte (no data)
$11444: ??            .byte (no data)
$11445: ??            .byte (no data)
$11446: ??            .byte (no data)
$11447: ??            .byte (no data)
$11448: ??            .byte (no data)
$11449: ??            .byte (no data)
$1144A: ??            .byte (no data)
$1144B: ??            .byte (no data)
$1144C: ??            .byte (no data)
$1144D: ??            .byte (no data)
$1144E: ??            .byte (no data)
$1144F: ??            .byte (no data)
$11450: ??            .byte (no data)
$11451: ??            .byte (no data)
$11452: ??            .byte (no data)
$11453: ??            .byte (no data)
$11454: ??            .byte (no data)
$11455: ??            .byte (no data)
$11456: ??            .byte (no data)
$11457: ??            .byte (no data)
$11458: ??            .byte (no data)
$11459: ??            .byte (no data)
$1145A: ??            .byte (no data)
$1145B: ??            .byte (no data)
$1145C: ??            .byte (no data)
$1145D: ??            .byte (no data)
$1145E: ??            .byte (no data)
$1145F: ??            .byte (no data)
$11460: ??            .byte (no data)
$11461: ??            .byte (no data)
$11462: ??            .byte (no data)
$11463: ??            .byte (no data)
$11464: ??            .byte (no data)
$11465: ??            .byte (no data)
$11466: ??            .byte (no data)
$11467: ??            .byte (no data)
$11468: ??            .byte (no data)
$11469: ??            .byte (no data)
$1146A: ??            .byte (no data)
$1146B: ??            .byte (no data)
$1146C: ??            .byte (no data)
$1146D: ??            .byte (no data)
$1146E: ??            .byte (no data)
$1146F: ??            .byte (no data)
$11470: ??            .byte (no data)
$11471: ??            .byte (no data)
$11472: ??            .byte (no data)
$11473: ??            .byte (no data)
$11474: ??            .byte (no data)
$11475: ??            .byte (no data)
$11476: ??            .byte (no data)
$11477: ??            .byte (no data)
$11478: ??            .byte (no data)
$11479: ??            .byte (no data)
$1147A: ??            .byte (no data)
$1147B: ??            .byte (no data)
$1147C: ??            .byte (no data)
$1147D: ??            .byte (no data)
$1147E: ??            .byte (no data)
$1147F: ??            .byte (no data)
$11480: ??            .byte (no data)
$11481: ??            .byte (no data)
$11482: ??            .byte (no data)
$11483: ??            .byte (no data)
$11484: ??            .byte (no data)
$11485: ??            .byte (no data)
$11486: ??            .byte (no data)
$11487: ??            .byte (no data)
$11488: ??            .byte (no data)
$11489: ??            .byte (no data)
$1148A: ??            .byte (no data)
$1148B: ??            .byte (no data)
$1148C: ??            .byte (no data)
$1148D: ??            .byte (no data)
$1148E: ??            .byte (no data)
$1148F: ??            .byte (no data)
$11490: ??            .byte (no data)
$11491: ??            .byte (no data)
$11492: ??            .byte (no data)
$11493: ??            .byte (no data)
$11494: ??            .byte (no data)
$11495: ??            .byte (no data)
$11496: ??            .byte (no data)
$11497: ??            .byte (no data)
$11498: ??            .byte (no data)
$11499: ??            .byte (no data)
$1149A: ??            .byte (no data)
$1149B: ??            .byte (no data)
$1149C: ??            .byte (no data)
$1149D: ??            .byte (no data)
$1149E: ??            .byte (no data)
$1149F: ??            .byte (no data)
$114A0: ??            .byte (no data)
$114A1: ??            .byte (no data)
$114A2: ??            .byte (no data)
$114A3: ??            .byte (no data)
$114A4: ??            .byte (no data)
$114A5: ??            .byte (no data)
$114A6: ??            .byte (no data)
$114A7: ??            .byte (no data)
$114A8: ??            .byte (no data)
$114A9: ??            .byte (no data)
$114AA: ??            .byte (no data)
$114AB: ??            .byte (no data)
$114AC: ??            .byte (no data)
$114AD: ??            .byte (no data)
$114AE: ??            .byte (no data)
$114AF: ??            .byte (no data)
$114B0: ??            .byte (no data)
$114B1: ??            .byte (no data)
$114B2: ??            .byte (no data)
$114B3: ??            .byte (no data)
$114B4: ??            .byte (no data)
$114B5: ??            .byte (no data)
$114B6: ??            .byte (no data)
$114B7: ??            .byte (no data)
$114B8: ??            .byte (no data)
$114B9: ??            .byte (no data)
$114BA: ??            .byte (no data)
$114BB: ??            .byte (no data)
$114BC: ??            .byte (no data)
$114BD: ??            .byte (no data)
$114BE: ??            .byte (no data)
$114BF: ??            .byte (no data)
$114C0: ??            .byte (no data)
$114C1: ??            .byte (no data)
$114C2: ??            .byte (no data)
$114C3: ??            .byte (no data)
$114C4: ??            .byte (no data)
$114C5: ??            .byte (no data)
$114C6: ??            .byte (no data)
$114C7: ??            .byte (no data)
$114C8: ??            .byte (no data)
$114C9: ??            .byte (no data)
$114CA: ??            .byte (no data)
$114CB: ??            .byte (no data)
$114CC: ??            .byte (no data)
$114CD: ??            .byte (no data)
$114CE: ??            .byte (no data)
$114CF: ??            .byte (no data)
$114D0: ??            .byte (no data)
$114D1: ??            .byte (no data)
$114D2: ??            .byte (no data)
$114D3: ??            .byte (no data)
$114D4: ??            .byte (no data)
$114D5: ??            .byte (no data)
$114D6: ??            .byte (no data)
$114D7: ??            .byte (no data)
$114D8: ??            .byte (no data)
$114D9: ??            .byte (no data)
$114DA: ??            .byte (no data)
$114DB: ??            .byte (no data)
$114DC: ??            .byte (no data)
$114DD: ??            .byte (no data)
$114DE: ??            .byte (no data)
$114DF: ??            .byte (no data)
$114E0: ??            .byte (no data)
$114E1: ??            .byte (no data)
$114E2: ??            .byte (no data)
$114E3: ??            .byte (no data)
$114E4: ??            .byte (no data)
$114E5: ??            .byte (no data)
$114E6: ??            .byte (no data)
$114E7: ??            .byte (no data)
$114E8: ??            .byte (no data)
$114E9: ??            .byte (no data)
$114EA: ??            .byte (no data)
$114EB: ??            .byte (no data)
$114EC: ??            .byte (no data)
$114ED: ??            .byte (no data)
$114EE: ??            .byte (no data)
$114EF: ??            .byte (no data)
$114F0: ??            .byte (no data)
$114F1: ??            .byte (no data)
$114F2: ??            .byte (no data)
$114F3: ??            .byte (no data)
$114F4: ??            .byte (no data)
$114F5: ??            .byte (no data)
$114F6: ??            .byte (no data)
$114F7: ??            .byte (no data)
$114F8: ??            .byte (no data)
$114F9: ??            .byte (no data)
$114FA: ??            .byte (no data)
$114FB: ??            .byte (no data)
$114FC: ??            .byte (no data)
$114FD: ??            .byte (no data)
$114FE: ??            .byte (no data)
$114FF: ??            .byte (no data)
$11500: ??            .byte (no data)
$11501: ??            .byte (no data)
$11502: ??            .byte (no data)
$11503: ??            .byte (no data)
$11504: ??            .byte (no data)
$11505: ??            .byte (no data)
$11506: ??            .byte (no data)
$11507: ??            .byte (no data)
$11508: ??            .byte (no data)
$11509: ??            .byte (no data)
$1150A: ??            .byte (no data)
$1150B: ??            .byte (no data)
$1150C: ??            .byte (no data)
$1150D: ??            .byte (no data)
$1150E: ??            .byte (no data)
$1150F: ??            .byte (no data)
$11510: ??            .byte (no data)
$11511: ??            .byte (no data)
$11512: ??            .byte (no data)
$11513: ??            .byte (no data)
$11514: ??            .byte (no data)
$11515: ??            .byte (no data)
$11516: ??            .byte (no data)
$11517: ??            .byte (no data)
$11518: ??            .byte (no data)
$11519: ??            .byte (no data)
$1151A: ??            .byte (no data)
$1151B: ??            .byte (no data)
$1151C: ??            .byte (no data)
$1151D: ??            .byte (no data)
$1151E: ??            .byte (no data)
$1151F: ??            .byte (no data)
$11520: ??            .byte (no data)
$11521: ??            .byte (no data)
$11522: ??            .byte (no data)
$11523: ??            .byte (no data)
$11524: ??            .byte (no data)
$11525: ??            .byte (no data)
$11526: ??            .byte (no data)
$11527: ??            .byte (no data)
$11528: ??            .byte (no data)
$11529: ??            .byte (no data)
$1152A: ??            .byte (no data)
$1152B: ??            .byte (no data)
$1152C: ??            .byte (no data)
$1152D: ??            .byte (no data)
$1152E: ??            .byte (no data)
$1152F: ??            .byte (no data)
$11530: ??            .byte (no data)
$11531: ??            .byte (no data)
$11532: ??            .byte (no data)
$11533: ??            .byte (no data)
$11534: ??            .byte (no data)
$11535: ??            .byte (no data)
$11536: ??            .byte (no data)
$11537: ??            .byte (no data)
$11538: ??            .byte (no data)
$11539: ??            .byte (no data)
$1153A: ??            .byte (no data)
$1153B: ??            .byte (no data)
$1153C: ??            .byte (no data)
$1153D: ??            .byte (no data)
$1153E: ??            .byte (no data)
$1153F: ??            .byte (no data)
$11540: ??            .byte (no data)
$11541: ??            .byte (no data)
$11542: ??            .byte (no data)
$11543: ??            .byte (no data)
$11544: ??            .byte (no data)
$11545: ??            .byte (no data)
$11546: ??            .byte (no data)
$11547: ??            .byte (no data)
$11548: ??            .byte (no data)
$11549: ??            .byte (no data)
$1154A: ??            .byte (no data)
$1154B: ??            .byte (no data)
$1154C: ??            .byte (no data)
$1154D: ??            .byte (no data)
$1154E: ??            .byte (no data)
$1154F: ??            .byte (no data)
$11550: ??            .byte (no data)
$11551: ??            .byte (no data)
$11552: ??            .byte (no data)
$11553: ??            .byte (no data)
$11554: ??            .byte (no data)
$11555: ??            .byte (no data)
$11556: ??            .byte (no data)
$11557: ??            .byte (no data)
$11558: ??            .byte (no data)
$11559: ??            .byte (no data)
$1155A: ??            .byte (no data)
$1155B: ??            .byte (no data)
$1155C: ??            .byte (no data)
$1155D: ??            .byte (no data)
$1155E: ??            .byte (no data)
$1155F: ??            .byte (no data)
$11560: ??            .byte (no data)
$11561: ??            .byte (no data)
$11562: ??            .byte (no data)
$11563: ??            .byte (no data)
$11564: ??            .byte (no data)
$11565: ??            .byte (no data)
$11566: ??            .byte (no data)
$11567: ??            .byte (no data)
$11568: ??            .byte (no data)
$11569: ??            .byte (no data)
$1156A: ??            .byte (no data)
$1156B: ??            .byte (no data)
$1156C: ??            .byte (no data)
$1156D: ??            .byte (no data)
$1156E: ??            .byte (no data)
$1156F: ??            .byte (no data)
$11570: ??            .byte (no data)
$11571: ??            .byte (no data)
$11572: ??            .byte (no data)
$11573: ??            .byte (no data)
$11574: ??            .byte (no data)
$11575: ??            .byte (no data)
$11576: ??            .byte (no data)
$11577: ??            .byte (no data)
$11578: ??            .byte (no data)
$11579: ??            .byte (no data)
$1157A: ??            .byte (no data)
$1157B: ??            .byte (no data)
$1157C: ??            .byte (no data)
$1157D: ??            .byte (no data)
$1157E: ??            .byte (no data)
$1157F: ??            .byte (no data)
$11580: ??            .byte (no data)
$11581: ??            .byte (no data)
$11582: ??            .byte (no data)
$11583: ??            .byte (no data)
$11584: ??            .byte (no data)
$11585: ??            .byte (no data)
$11586: ??            .byte (no data)
$11587: ??            .byte (no data)
$11588: ??            .byte (no data)
$11589: ??            .byte (no data)
$1158A: ??            .byte (no data)
$1158B: ??            .byte (no data)
$1158C: ??            .byte (no data)
$1158D: ??            .byte (no data)
$1158E: ??            .byte (no data)
$1158F: ??            .byte (no data)
$11590: ??            .byte (no data)
$11591: ??            .byte (no data)
$11592: ??            .byte (no data)
$11593: ??            .byte (no data)
$11594: ??            .byte (no data)
$11595: ??            .byte (no data)
$11596: ??            .byte (no data)
$11597: ??            .byte (no data)
$11598: ??            .byte (no data)
$11599: ??            .byte (no data)
$1159A: ??            .byte (no data)
$1159B: ??            .byte (no data)
$1159C: ??            .byte (no data)
$1159D: ??            .byte (no data)
$1159E: ??            .byte (no data)
$1159F: ??            .byte (no data)
$115A0: ??            .byte (no data)
$115A1: ??            .byte (no data)
$115A2: ??            .byte (no data)
$115A3: ??            .byte (no data)
$115A4: ??            .byte (no data)
$115A5: ??            .byte (no data)
$115A6: ??            .byte (no data)
$115A7: ??            .byte (no data)
$115A8: ??            .byte (no data)
$115A9: ??            .byte (no data)
$115AA: ??            .byte (no data)
$115AB: ??            .byte (no data)
$115AC: ??            .byte (no data)
$115AD: ??            .byte (no data)
$115AE: ??            .byte (no data)
$115AF: ??            .byte (no data)
$115B0: ??            .byte (no data)
$115B1: ??            .byte (no data)
$115B2: ??            .byte (no data)
$115B3: ??            .byte (no data)
$115B4: ??            .byte (no data)
$115B5: ??            .byte (no data)
$115B6: ??            .byte (no data)
$115B7: ??            .byte (no data)
$115B8: ??            .byte (no data)
$115B9: ??            .byte (no data)
$115BA: ??            .byte (no data)
$115BB: ??            .byte (no data)
$115BC: ??            .byte (no data)
$115BD: ??            .byte (no data)
$115BE: ??            .byte (no data)
$115BF: ??            .byte (no data)
$115C0: ??            .byte (no data)
$115C1: ??            .byte (no data)
$115C2: ??            .byte (no data)
$115C3: ??            .byte (no data)
$115C4: ??            .byte (no data)
$115C5: ??            .byte (no data)
$115C6: ??            .byte (no data)
$115C7: ??            .byte (no data)
$115C8: ??            .byte (no data)
$115C9: ??            .byte (no data)
$115CA: ??            .byte (no data)
$115CB: ??            .byte (no data)
$115CC: ??            .byte (no data)
$115CD: ??            .byte (no data)
$115CE: ??            .byte (no data)
$115CF: ??            .byte (no data)
$115D0: ??            .byte (no data)
$115D1: ??            .byte (no data)
$115D2: ??            .byte (no data)
$115D3: ??            .byte (no data)
$115D4: ??            .byte (no data)
$115D5: ??            .byte (no data)
$115D6: ??            .byte (no data)
$115D7: ??            .byte (no data)
$115D8: ??            .byte (no data)
$115D9: ??            .byte (no data)
$115DA: ??            .byte (no data)
$115DB: ??            .byte (no data)
$115DC: ??            .byte (no data)
$115DD: ??            .byte (no data)
$115DE: ??            .byte (no data)
$115DF: ??            .byte (no data)
$115E0: ??            .byte (no data)
$115E1: ??            .byte (no data)
$115E2: ??            .byte (no data)
$115E3: ??            .byte (no data)
$115E4: ??            .byte (no data)
$115E5: ??            .byte (no data)
$115E6: ??            .byte (no data)
$115E7: ??            .byte (no data)
$115E8: ??            .byte (no data)
$115E9: ??            .byte (no data)
$115EA: ??            .byte (no data)
$115EB: ??            .byte (no data)
$115EC: ??            .byte (no data)
$115ED: ??            .byte (no data)
$115EE: ??            .byte (no data)
$115EF: ??            .byte (no data)
$115F0: ??            .byte (no data)
$115F1: ??            .byte (no data)
$115F2: ??            .byte (no data)
$115F3: ??            .byte (no data)
$115F4: ??            .byte (no data)
$115F5: ??            .byte (no data)
$115F6: ??            .byte (no data)
$115F7: ??            .byte (no data)
$115F8: ??            .byte (no data)
$115F9: ??            .byte (no data)
$115FA: ??            .byte (no data)
$115FB: ??            .byte (no data)
$115FC: ??            .byte (no data)
$115FD: ??            .byte (no data)
$115FE: ??            .byte (no data)
$115FF: ??            .byte (no data)
$11600: ??            .byte (no data)
$11601: ??            .byte (no data)
$11602: ??            .byte (no data)
$11603: ??            .byte (no data)
$11604: ??            .byte (no data)
$11605: ??            .byte (no data)
$11606: ??            .byte (no data)
$11607: ??            .byte (no data)
$11608: ??            .byte (no data)
$11609: ??            .byte (no data)
$1160A: ??            .byte (no data)
$1160B: ??            .byte (no data)
$1160C: ??            .byte (no data)
$1160D: ??            .byte (no data)
$1160E: ??            .byte (no data)
$1160F: ??            .byte (no data)
$11610: ??            .byte (no data)
$11611: ??            .byte (no data)
$11612: ??            .byte (no data)
$11613: ??            .byte (no data)
$11614: ??            .byte (no data)
$11615: ??            .byte (no data)
$11616: ??            .byte (no data)
$11617: ??            .byte (no data)
$11618: ??            .byte (no data)
$11619: ??            .byte (no data)
$1161A: ??            .byte (no data)
$1161B: ??            .byte (no data)
$1161C: ??            .byte (no data)
$1161D: ??            .byte (no data)
$1161E: ??            .byte (no data)
$1161F: ??            .byte (no data)
$11620: ??            .byte (no data)
$11621: ??            .byte (no data)
$11622: ??            .byte (no data)
$11623: ??            .byte (no data)
$11624: ??            .byte (no data)
$11625: ??            .byte (no data)
$11626: ??            .byte (no data)
$11627: ??            .byte (no data)
$11628: ??            .byte (no data)
$11629: ??            .byte (no data)
$1162A: ??            .byte (no data)
$1162B: ??            .byte (no data)
$1162C: ??            .byte (no data)
$1162D: ??            .byte (no data)
$1162E: ??            .byte (no data)
$1162F: ??            .byte (no data)
$11630: ??            .byte (no data)
$11631: ??            .byte (no data)
$11632: ??            .byte (no data)
$11633: ??            .byte (no data)
$11634: ??            .byte (no data)
$11635: ??            .byte (no data)
$11636: ??            .byte (no data)
$11637: ??            .byte (no data)
$11638: ??            .byte (no data)
$11639: ??            .byte (no data)
$1163A: ??            .byte (no data)
$1163B: ??            .byte (no data)
$1163C: ??            .byte (no data)
$1163D: ??            .byte (no data)
$1163E: ??            .byte (no data)
$1163F: ??            .byte (no data)
$11640: ??            .byte (no data)
$11641: ??            .byte (no data)
$11642: ??            .byte (no data)
$11643: ??            .byte (no data)
$11644: ??            .byte (no data)
$11645: ??            .byte (no data)
$11646: ??            .byte (no data)
$11647: ??            .byte (no data)
$11648: ??            .byte (no data)
$11649: ??            .byte (no data)
$1164A: ??            .byte (no data)
$1164B: ??            .byte (no data)
$1164C: ??            .byte (no data)
$1164D: ??            .byte (no data)
$1164E: ??            .byte (no data)
$1164F: ??            .byte (no data)
$11650: ??            .byte (no data)
$11651: ??            .byte (no data)
$11652: ??            .byte (no data)
$11653: ??            .byte (no data)
$11654: ??            .byte (no data)
$11655: ??            .byte (no data)
$11656: ??            .byte (no data)
$11657: ??            .byte (no data)
$11658: ??            .byte (no data)
$11659: ??            .byte (no data)
$1165A: ??            .byte (no data)
$1165B: ??            .byte (no data)
$1165C: ??            .byte (no data)
$1165D: ??            .byte (no data)
$1165E: ??            .byte (no data)
$1165F: ??            .byte (no data)
$11660: ??            .byte (no data)
$11661: ??            .byte (no data)
$11662: ??            .byte (no data)
$11663: ??            .byte (no data)
$11664: ??            .byte (no data)
$11665: ??            .byte (no data)
$11666: ??            .byte (no data)
$11667: ??            .byte (no data)
$11668: ??            .byte (no data)
$11669: ??            .byte (no data)
$1166A: ??            .byte (no data)
$1166B: ??            .byte (no data)
$1166C: ??            .byte (no data)
$1166D: ??            .byte (no data)
$1166E: ??            .byte (no data)
$1166F: ??            .byte (no data)
$11670: ??            .byte (no data)
$11671: ??            .byte (no data)
$11672: ??            .byte (no data)
$11673: ??            .byte (no data)
$11674: ??            .byte (no data)
$11675: ??            .byte (no data)
$11676: ??            .byte (no data)
$11677: ??            .byte (no data)
$11678: ??            .byte (no data)
$11679: ??            .byte (no data)
$1167A: ??            .byte (no data)
$1167B: ??            .byte (no data)
$1167C: ??            .byte (no data)
$1167D: ??            .byte (no data)
$1167E: ??            .byte (no data)
$1167F: ??            .byte (no data)
$11680: ??            .byte (no data)
$11681: ??            .byte (no data)
$11682: ??            .byte (no data)
$11683: ??            .byte (no data)
$11684: ??            .byte (no data)
$11685: ??            .byte (no data)
$11686: ??            .byte (no data)
$11687: ??            .byte (no data)
$11688: ??            .byte (no data)
$11689: ??            .byte (no data)
$1168A: ??            .byte (no data)
$1168B: ??            .byte (no data)
$1168C: ??            .byte (no data)
$1168D: ??            .byte (no data)
$1168E: ??            .byte (no data)
$1168F: ??            .byte (no data)
$11690: ??            .byte (no data)
$11691: ??            .byte (no data)
$11692: ??            .byte (no data)
$11693: ??            .byte (no data)
$11694: ??            .byte (no data)
$11695: ??            .byte (no data)
$11696: ??            .byte (no data)
$11697: ??            .byte (no data)
$11698: ??            .byte (no data)
$11699: ??            .byte (no data)
$1169A: ??            .byte (no data)
$1169B: ??            .byte (no data)
$1169C: ??            .byte (no data)
$1169D: ??            .byte (no data)
$1169E: ??            .byte (no data)
$1169F: ??            .byte (no data)
$116A0: ??            .byte (no data)
$116A1: ??            .byte (no data)
$116A2: ??            .byte (no data)
$116A3: ??            .byte (no data)
$116A4: ??            .byte (no data)
$116A5: ??            .byte (no data)
$116A6: ??            .byte (no data)
$116A7: ??            .byte (no data)
$116A8: ??            .byte (no data)
$116A9: ??            .byte (no data)
$116AA: ??            .byte (no data)
$116AB: ??            .byte (no data)
$116AC: ??            .byte (no data)
$116AD: ??            .byte (no data)
$116AE: ??            .byte (no data)
$116AF: ??            .byte (no data)
$116B0: ??            .byte (no data)
$116B1: ??            .byte (no data)
$116B2: ??            .byte (no data)
$116B3: ??            .byte (no data)
$116B4: ??            .byte (no data)
$116B5: ??            .byte (no data)
$116B6: ??            .byte (no data)
$116B7: ??            .byte (no data)
$116B8: ??            .byte (no data)
$116B9: ??            .byte (no data)
$116BA: ??            .byte (no data)
$116BB: ??            .byte (no data)
$116BC: ??            .byte (no data)
$116BD: ??            .byte (no data)
$116BE: ??            .byte (no data)
$116BF: ??            .byte (no data)
$116C0: ??            .byte (no data)
$116C1: ??            .byte (no data)
$116C2: ??            .byte (no data)
$116C3: ??            .byte (no data)
$116C4: ??            .byte (no data)
$116C5: ??            .byte (no data)
$116C6: ??            .byte (no data)
$116C7: ??            .byte (no data)
$116C8: ??            .byte (no data)
$116C9: ??            .byte (no data)
$116CA: ??            .byte (no data)
$116CB: ??            .byte (no data)
$116CC: ??            .byte (no data)
$116CD: ??            .byte (no data)
$116CE: ??            .byte (no data)
$116CF: ??            .byte (no data)
$116D0: ??            .byte (no data)
$116D1: ??            .byte (no data)
$116D2: ??            .byte (no data)
$116D3: ??            .byte (no data)
$116D4: ??            .byte (no data)
$116D5: ??            .byte (no data)
$116D6: ??            .byte (no data)
$116D7: ??            .byte (no data)
$116D8: ??            .byte (no data)
$116D9: ??            .byte (no data)
$116DA: ??            .byte (no data)
$116DB: ??            .byte (no data)
$116DC: ??            .byte (no data)
$116DD: ??            .byte (no data)
$116DE: ??            .byte (no data)
$116DF: ??            .byte (no data)
$116E0: ??            .byte (no data)
$116E1: ??            .byte (no data)
$116E2: ??            .byte (no data)
$116E3: ??            .byte (no data)
$116E4: ??            .byte (no data)
$116E5: ??            .byte (no data)
$116E6: ??            .byte (no data)
$116E7: ??            .byte (no data)
$116E8: ??            .byte (no data)
$116E9: ??            .byte (no data)
$116EA: ??            .byte (no data)
$116EB: ??            .byte (no data)
$116EC: ??            .byte (no data)
$116ED: ??            .byte (no data)
$116EE: ??            .byte (no data)
$116EF: ??            .byte (no data)
$116F0: ??            .byte (no data)
$116F1: ??            .byte (no data)
$116F2: ??            .byte (no data)
$116F3: ??            .byte (no data)
$116F4: ??            .byte (no data)
$116F5: ??            .byte (no data)
$116F6: ??            .byte (no data)
$116F7: ??            .byte (no data)
$116F8: ??            .byte (no data)
$116F9: ??            .byte (no data)
$116FA: ??            .byte (no data)
$116FB: ??            .byte (no data)
$116FC: ??            .byte (no data)
$116FD: ??            .byte (no data)
$116FE: ??            .byte (no data)
$116FF: ??            .byte (no data)
$11700: ??            .byte (no data)
$11701: ??            .byte (no data)
$11702: ??            .byte (no data)
$11703: ??            .byte (no data)
$11704: ??            .byte (no data)
$11705: ??            .byte (no data)
$11706: ??            .byte (no data)
$11707: ??            .byte (no data)
$11708: ??            .byte (no data)
$11709: ??            .byte (no data)
$1170A: ??            .byte (no data)
$1170B: ??            .byte (no data)
$1170C: ??            .byte (no data)
$1170D: ??            .byte (no data)
$1170E: ??            .byte (no data)
$1170F: ??            .byte (no data)
$11710: ??            .byte (no data)
$11711: ??            .byte (no data)
$11712: ??            .byte (no data)
$11713: ??            .byte (no data)
$11714: ??            .byte (no data)
$11715: ??            .byte (no data)
$11716: ??            .byte (no data)
$11717: ??            .byte (no data)
$11718: ??            .byte (no data)
$11719: ??            .byte (no data)
$1171A: ??            .byte (no data)
$1171B: ??            .byte (no data)
$1171C: ??            .byte (no data)
$1171D: ??            .byte (no data)
$1171E: ??            .byte (no data)
$1171F: ??            .byte (no data)
$11720: ??            .byte (no data)
$11721: ??            .byte (no data)
$11722: ??            .byte (no data)
$11723: ??            .byte (no data)
$11724: ??            .byte (no data)
$11725: ??            .byte (no data)
$11726: ??            .byte (no data)
$11727: ??            .byte (no data)
$11728: ??            .byte (no data)
$11729: ??            .byte (no data)
$1172A: ??            .byte (no data)
$1172B: ??            .byte (no data)
$1172C: ??            .byte (no data)
$1172D: ??            .byte (no data)
$1172E: ??            .byte (no data)
$1172F: ??            .byte (no data)
$11730: ??            .byte (no data)
$11731: ??            .byte (no data)
$11732: ??            .byte (no data)
$11733: ??            .byte (no data)
$11734: ??            .byte (no data)
$11735: ??            .byte (no data)
$11736: ??            .byte (no data)
$11737: ??            .byte (no data)
$11738: ??            .byte (no data)
$11739: ??            .byte (no data)
$1173A: ??            .byte (no data)
$1173B: ??            .byte (no data)
$1173C: ??            .byte (no data)
$1173D: ??            .byte (no data)
$1173E: ??            .byte (no data)
$1173F: ??            .byte (no data)
$11740: ??            .byte (no data)
$11741: ??            .byte (no data)
$11742: ??            .byte (no data)
$11743: ??            .byte (no data)
$11744: ??            .byte (no data)
$11745: ??            .byte (no data)
$11746: ??            .byte (no data)
$11747: ??            .byte (no data)
$11748: ??            .byte (no data)
$11749: ??            .byte (no data)
$1174A: ??            .byte (no data)
$1174B: ??            .byte (no data)
$1174C: ??            .byte (no data)
$1174D: ??            .byte (no data)
$1174E: ??            .byte (no data)
$1174F: ??            .byte (no data)
$11750: ??            .byte (no data)
$11751: ??            .byte (no data)
$11752: ??            .byte (no data)
$11753: ??            .byte (no data)
$11754: ??            .byte (no data)
$11755: ??            .byte (no data)
$11756: ??            .byte (no data)
$11757: ??            .byte (no data)
$11758: ??            .byte (no data)
$11759: ??            .byte (no data)
$1175A: ??            .byte (no data)
$1175B: ??            .byte (no data)
$1175C: ??            .byte (no data)
$1175D: ??            .byte (no data)
$1175E: ??            .byte (no data)
$1175F: ??            .byte (no data)
$11760: ??            .byte (no data)
$11761: ??            .byte (no data)
$11762: ??            .byte (no data)
$11763: ??            .byte (no data)
$11764: ??            .byte (no data)
$11765: ??            .byte (no data)
$11766: ??            .byte (no data)
$11767: ??            .byte (no data)
$11768: ??            .byte (no data)
$11769: ??            .byte (no data)
$1176A: ??            .byte (no data)
$1176B: ??            .byte (no data)
$1176C: ??            .byte (no data)
$1176D: ??            .byte (no data)
$1176E: ??            .byte (no data)
$1176F: ??            .byte (no data)
$11770: ??            .byte (no data)
$11771: ??            .byte (no data)
$11772: ??            .byte (no data)
$11773: ??            .byte (no data)
$11774: ??            .byte (no data)
$11775: ??            .byte (no data)
$11776: ??            .byte (no data)
$11777: ??            .byte (no data)
$11778: ??            .byte (no data)
$11779: ??            .byte (no data)
$1177A: ??            .byte (no data)
$1177B: ??            .byte (no data)
$1177C: ??            .byte (no data)
$1177D: ??            .byte (no data)
$1177E: ??            .byte (no data)
$1177F: ??            .byte (no data)
$11780: ??            .byte (no data)
$11781: ??            .byte (no data)
$11782: ??            .byte (no data)
$11783: ??            .byte (no data)
$11784: ??            .byte (no data)
$11785: ??            .byte (no data)
$11786: ??            .byte (no data)
$11787: ??            .byte (no data)
$11788: ??            .byte (no data)
$11789: ??            .byte (no data)
$1178A: ??            .byte (no data)
$1178B: ??            .byte (no data)
$1178C: ??            .byte (no data)
$1178D: ??            .byte (no data)
$1178E: ??            .byte (no data)
$1178F: ??            .byte (no data)
$11790: ??            .byte (no data)
$11791: ??            .byte (no data)
$11792: ??            .byte (no data)
$11793: ??            .byte (no data)
$11794: ??            .byte (no data)
$11795: ??            .byte (no data)
$11796: ??            .byte (no data)
$11797: ??            .byte (no data)
$11798: ??            .byte (no data)
$11799: ??            .byte (no data)
$1179A: ??            .byte (no data)
$1179B: ??            .byte (no data)
$1179C: ??            .byte (no data)
$1179D: ??            .byte (no data)
$1179E: ??            .byte (no data)
$1179F: ??            .byte (no data)
$117A0: ??            .byte (no data)
$117A1: ??            .byte (no data)
$117A2: ??            .byte (no data)
$117A3: ??            .byte (no data)
$117A4: ??            .byte (no data)
$117A5: ??            .byte (no data)
$117A6: ??            .byte (no data)
$117A7: ??            .byte (no data)
$117A8: ??            .byte (no data)
$117A9: ??            .byte (no data)
$117AA: ??            .byte (no data)
$117AB: ??            .byte (no data)
$117AC: ??            .byte (no data)
$117AD: ??            .byte (no data)
$117AE: ??            .byte (no data)
$117AF: ??            .byte (no data)
$117B0: ??            .byte (no data)
$117B1: ??            .byte (no data)
$117B2: ??            .byte (no data)
$117B3: ??            .byte (no data)
$117B4: ??            .byte (no data)
$117B5: ??            .byte (no data)
$117B6: ??            .byte (no data)
$117B7: ??            .byte (no data)
$117B8: ??            .byte (no data)
$117B9: ??            .byte (no data)
$117BA: ??            .byte (no data)
$117BB: ??            .byte (no data)
$117BC: ??            .byte (no data)
$117BD: ??            .byte (no data)
$117BE: ??            .byte (no data)
$117BF: ??            .byte (no data)
$117C0: ??            .byte (no data)
$117C1: ??            .byte (no data)
$117C2: ??            .byte (no data)
$117C3: ??            .byte (no data)
$117C4: ??            .byte (no data)
$117C5: ??            .byte (no data)
$117C6: ??            .byte (no data)
$117C7: ??            .byte (no data)
$117C8: ??            .byte (no data)
$117C9: ??            .byte (no data)
$117CA: ??            .byte (no data)
$117CB: ??            .byte (no data)
$117CC: ??            .byte (no data)
$117CD: ??            .byte (no data)
$117CE: ??            .byte (no data)
$117CF: ??            .byte (no data)
$117D0: ??            .byte (no data)
$117D1: ??            .byte (no data)
$117D2: ??            .byte (no data)
$117D3: ??            .byte (no data)
$117D4: ??            .byte (no data)
$117D5: ??            .byte (no data)
$117D6: ??            .byte (no data)
$117D7: ??            .byte (no data)
$117D8: ??            .byte (no data)
$117D9: ??            .byte (no data)
$117DA: ??            .byte (no data)
$117DB: ??            .byte (no data)
$117DC: ??            .byte (no data)
$117DD: ??            .byte (no data)
$117DE: ??            .byte (no data)
$117DF: ??            .byte (no data)
$117E0: ??            .byte (no data)
$117E1: ??            .byte (no data)
$117E2: ??            .byte (no data)
$117E3: ??            .byte (no data)
$117E4: ??            .byte (no data)
$117E5: ??            .byte (no data)
$117E6: ??            .byte (no data)
$117E7: ??            .byte (no data)
$117E8: ??            .byte (no data)
$117E9: ??            .byte (no data)
$117EA: ??            .byte (no data)
$117EB: ??            .byte (no data)
$117EC: ??            .byte (no data)
$117ED: ??            .byte (no data)
$117EE: ??            .byte (no data)
$117EF: ??            .byte (no data)
$117F0: ??            .byte (no data)
$117F1: ??            .byte (no data)
$117F2: ??            .byte (no data)
$117F3: ??            .byte (no data)
$117F4: ??            .byte (no data)
$117F5: ??            .byte (no data)
$117F6: ??            .byte (no data)
$117F7: ??            .byte (no data)
$117F8: ??            .byte (no data)
$117F9: ??            .byte (no data)
$117FA: ??            .byte (no data)
$117FB: ??            .byte (no data)
$117FC: ??            .byte (no data)
$117FD: ??            .byte (no data)
$117FE: ??            .byte (no data)
$117FF: ??            .byte (no data)
$11800: ??            .byte (no data)
$11801: ??            .byte (no data)
$11802: ??            .byte (no data)
$11803: ??            .byte (no data)
$11804: ??            .byte (no data)
$11805: ??            .byte (no data)
$11806: ??            .byte (no data)
$11807: ??            .byte (no data)
$11808: ??            .byte (no data)
$11809: ??            .byte (no data)
$1180A: ??            .byte (no data)
$1180B: ??            .byte (no data)
$1180C: ??            .byte (no data)
$1180D: ??            .byte (no data)
$1180E: ??            .byte (no data)
$1180F: ??            .byte (no data)
$11810: ??            .byte (no data)
$11811: ??            .byte (no data)
$11812: ??            .byte (no data)
$11813: ??            .byte (no data)
$11814: ??            .byte (no data)
$11815: ??            .byte (no data)
$11816: ??            .byte (no data)
$11817: ??            .byte (no data)
$11818: ??            .byte (no data)
$11819: ??            .byte (no data)
$1181A: ??            .byte (no data)
$1181B: ??            .byte (no data)
$1181C: ??            .byte (no data)
$1181D: ??            .byte (no data)
$1181E: ??            .byte (no data)
$1181F: ??            .byte (no data)
$11820: ??            .byte (no data)
$11821: ??            .byte (no data)
$11822: ??            .byte (no data)
$11823: ??            .byte (no data)
$11824: ??            .byte (no data)
$11825: ??            .byte (no data)
$11826: ??            .byte (no data)
$11827: ??            .byte (no data)
$11828: ??            .byte (no data)
$11829: ??            .byte (no data)
$1182A: ??            .byte (no data)
$1182B: ??            .byte (no data)
$1182C: ??            .byte (no data)
$1182D: ??            .byte (no data)
$1182E: ??            .byte (no data)
$1182F: ??            .byte (no data)
$11830: ??            .byte (no data)
$11831: ??            .byte (no data)
$11832: ??            .byte (no data)
$11833: ??            .byte (no data)
$11834: ??            .byte (no data)
$11835: ??            .byte (no data)
$11836: ??            .byte (no data)
$11837: ??            .byte (no data)
$11838: ??            .byte (no data)
$11839: ??            .byte (no data)
$1183A: ??            .byte (no data)
$1183B: ??            .byte (no data)
$1183C: ??            .byte (no data)
$1183D: ??            .byte (no data)
$1183E: ??            .byte (no data)
$1183F: ??            .byte (no data)
$11840: ??            .byte (no data)
$11841: ??            .byte (no data)
$11842: ??            .byte (no data)
$11843: ??            .byte (no data)
$11844: ??            .byte (no data)
$11845: ??            .byte (no data)
$11846: ??            .byte (no data)
$11847: ??            .byte (no data)
$11848: ??            .byte (no data)
$11849: ??            .byte (no data)
$1184A: ??            .byte (no data)
$1184B: ??            .byte (no data)
$1184C: ??            .byte (no data)
$1184D: ??            .byte (no data)
$1184E: ??            .byte (no data)
$1184F: ??            .byte (no data)
$11850: ??            .byte (no data)
$11851: ??            .byte (no data)
$11852: ??            .byte (no data)
$11853: ??            .byte (no data)
$11854: ??            .byte (no data)
$11855: ??            .byte (no data)
$11856: ??            .byte (no data)
$11857: ??            .byte (no data)
$11858: ??            .byte (no data)
$11859: ??            .byte (no data)
$1185A: ??            .byte (no data)
$1185B: ??            .byte (no data)
$1185C: ??            .byte (no data)
$1185D: ??            .byte (no data)
$1185E: ??            .byte (no data)
$1185F: ??            .byte (no data)
$11860: ??            .byte (no data)
$11861: ??            .byte (no data)
$11862: ??            .byte (no data)
$11863: ??            .byte (no data)
$11864: ??            .byte (no data)
$11865: ??            .byte (no data)
$11866: ??            .byte (no data)
$11867: ??            .byte (no data)
$11868: ??            .byte (no data)
$11869: ??            .byte (no data)
$1186A: ??            .byte (no data)
$1186B: ??            .byte (no data)
$1186C: ??            .byte (no data)
$1186D: ??            .byte (no data)
$1186E: ??            .byte (no data)
$1186F: ??            .byte (no data)
$11870: ??            .byte (no data)
$11871: ??            .byte (no data)
$11872: ??            .byte (no data)
$11873: ??            .byte (no data)
$11874: ??            .byte (no data)
$11875: ??            .byte (no data)
$11876: ??            .byte (no data)
$11877: ??            .byte (no data)
$11878: ??            .byte (no data)
$11879: ??            .byte (no data)
$1187A: ??            .byte (no data)
$1187B: ??            .byte (no data)
$1187C: ??            .byte (no data)
$1187D: ??            .byte (no data)
$1187E: ??            .byte (no data)
$1187F: ??            .byte (no data)
$11880: ??            .byte (no data)
$11881: ??            .byte (no data)
$11882: ??            .byte (no data)
$11883: ??            .byte (no data)
$11884: ??            .byte (no data)
$11885: ??            .byte (no data)
$11886: ??            .byte (no data)
$11887: ??            .byte (no data)
$11888: ??            .byte (no data)
$11889: ??            .byte (no data)
$1188A: ??            .byte (no data)
$1188B: ??            .byte (no data)
$1188C: ??            .byte (no data)
$1188D: ??            .byte (no data)
$1188E: ??            .byte (no data)
$1188F: ??            .byte (no data)
$11890: ??            .byte (no data)
$11891: ??            .byte (no data)
$11892: ??            .byte (no data)
$11893: ??            .byte (no data)
$11894: ??            .byte (no data)
$11895: ??            .byte (no data)
$11896: ??            .byte (no data)
$11897: ??            .byte (no data)
$11898: ??            .byte (no data)
$11899: ??            .byte (no data)
$1189A: ??            .byte (no data)
$1189B: ??            .byte (no data)
$1189C: ??            .byte (no data)
$1189D: ??            .byte (no data)
$1189E: ??            .byte (no data)
$1189F: ??            .byte (no data)
$118A0: ??            .byte (no data)
$118A1: ??            .byte (no data)
$118A2: ??            .byte (no data)
$118A3: ??            .byte (no data)
$118A4: ??            .byte (no data)
$118A5: ??            .byte (no data)
$118A6: ??            .byte (no data)
$118A7: ??            .byte (no data)
$118A8: ??            .byte (no data)
$118A9: ??            .byte (no data)
$118AA: ??            .byte (no data)
$118AB: ??            .byte (no data)
$118AC: ??            .byte (no data)
$118AD: ??            .byte (no data)
$118AE: ??            .byte (no data)
$118AF: ??            .byte (no data)
$118B0: ??            .byte (no data)
$118B1: ??            .byte (no data)
$118B2: ??            .byte (no data)
$118B3: ??            .byte (no data)
$118B4: ??            .byte (no data)
$118B5: ??            .byte (no data)
$118B6: ??            .byte (no data)
$118B7: ??            .byte (no data)
$118B8: ??            .byte (no data)
$118B9: ??            .byte (no data)
$118BA: ??            .byte (no data)
$118BB: ??            .byte (no data)
$118BC: ??            .byte (no data)
$118BD: ??            .byte (no data)
$118BE: ??            .byte (no data)
$118BF: ??            .byte (no data)
$118C0: ??            .byte (no data)
$118C1: ??            .byte (no data)
$118C2: ??            .byte (no data)
$118C3: ??            .byte (no data)
$118C4: ??            .byte (no data)
$118C5: ??            .byte (no data)
$118C6: ??            .byte (no data)
$118C7: ??            .byte (no data)
$118C8: ??            .byte (no data)
$118C9: ??            .byte (no data)
$118CA: ??            .byte (no data)
$118CB: ??            .byte (no data)
$118CC: ??            .byte (no data)
$118CD: ??            .byte (no data)
$118CE: ??            .byte (no data)
$118CF: ??            .byte (no data)
$118D0: ??            .byte (no data)
$118D1: ??            .byte (no data)
$118D2: ??            .byte (no data)
$118D3: ??            .byte (no data)
$118D4: ??            .byte (no data)
$118D5: ??            .byte (no data)
$118D6: ??            .byte (no data)
$118D7: ??            .byte (no data)
$118D8: ??            .byte (no data)
$118D9: ??            .byte (no data)
$118DA: ??            .byte (no data)
$118DB: ??            .byte (no data)
$118DC: ??            .byte (no data)
$118DD: ??            .byte (no data)
$118DE: ??            .byte (no data)
$118DF: ??            .byte (no data)
$118E0: ??            .byte (no data)
$118E1: ??            .byte (no data)
$118E2: ??            .byte (no data)
$118E3: ??            .byte (no data)
$118E4: ??            .byte (no data)
$118E5: ??            .byte (no data)
$118E6: ??            .byte (no data)
$118E7: ??            .byte (no data)
$118E8: ??            .byte (no data)
$118E9: ??            .byte (no data)
$118EA: ??            .byte (no data)
$118EB: ??            .byte (no data)
$118EC: ??            .byte (no data)
$118ED: ??            .byte (no data)
$118EE: ??            .byte (no data)
$118EF: ??            .byte (no data)
$118F0: ??            .byte (no data)
$118F1: ??            .byte (no data)
$118F2: ??            .byte (no data)
$118F3: ??            .byte (no data)
$118F4: ??            .byte (no data)
$118F5: ??            .byte (no data)
$118F6: ??            .byte (no data)
$118F7: ??            .byte (no data)
$118F8: ??            .byte (no data)
$118F9: ??            .byte (no data)
$118FA: ??            .byte (no data)
$118FB: ??            .byte (no data)
$118FC: ??            .byte (no data)
$118FD: ??            .byte (no data)
$118FE: ??            .byte (no data)
$118FF: ??            .byte (no data)
$11900: ??            .byte (no data)
$11901: ??            .byte (no data)
$11902: ??            .byte (no data)
$11903: ??            .byte (no data)
$11904: ??            .byte (no data)
$11905: ??            .byte (no data)
$11906: ??            .byte (no data)
$11907: ??            .byte (no data)
$11908: ??            .byte (no data)
$11909: ??            .byte (no data)
$1190A: ??            .byte (no data)
$1190B: ??            .byte (no data)
$1190C: ??            .byte (no data)
$1190D: ??            .byte (no data)
$1190E: ??            .byte (no data)
$1190F: ??            .byte (no data)
$11910: ??            .byte (no data)
$11911: ??            .byte (no data)
$11912: ??            .byte (no data)
$11913: ??            .byte (no data)
$11914: ??            .byte (no data)
$11915: ??            .byte (no data)
$11916: ??            .byte (no data)
$11917: ??            .byte (no data)
$11918: ??            .byte (no data)
$11919: ??            .byte (no data)
$1191A: ??            .byte (no data)
$1191B: ??            .byte (no data)
$1191C: ??            .byte (no data)
$1191D: ??            .byte (no data)
$1191E: ??            .byte (no data)
$1191F: ??            .byte (no data)
$11920: ??            .byte (no data)
$11921: ??            .byte (no data)
$11922: ??            .byte (no data)
$11923: ??            .byte (no data)
$11924: ??            .byte (no data)
$11925: ??            .byte (no data)
$11926: ??            .byte (no data)
$11927: ??            .byte (no data)
$11928: ??            .byte (no data)
$11929: ??            .byte (no data)
$1192A: ??            .byte (no data)
$1192B: ??            .byte (no data)
$1192C: ??            .byte (no data)
$1192D: ??            .byte (no data)
$1192E: ??            .byte (no data)
$1192F: ??            .byte (no data)
$11930: ??            .byte (no data)
$11931: ??            .byte (no data)
$11932: ??            .byte (no data)
$11933: ??            .byte (no data)
$11934: ??            .byte (no data)
$11935: ??            .byte (no data)
$11936: ??            .byte (no data)
$11937: ??            .byte (no data)
$11938: ??            .byte (no data)
$11939: ??            .byte (no data)
$1193A: ??            .byte (no data)
$1193B: ??            .byte (no data)
$1193C: ??            .byte (no data)
$1193D: ??            .byte (no data)
$1193E: ??            .byte (no data)
$1193F: ??            .byte (no data)
$11940: ??            .byte (no data)
$11941: ??            .byte (no data)
$11942: ??            .byte (no data)
$11943: ??            .byte (no data)
$11944: ??            .byte (no data)
$11945: ??            .byte (no data)
$11946: ??            .byte (no data)
$11947: ??            .byte (no data)
$11948: ??            .byte (no data)
$11949: ??            .byte (no data)
$1194A: ??            .byte (no data)
$1194B: ??            .byte (no data)
$1194C: ??            .byte (no data)
$1194D: ??            .byte (no data)
$1194E: ??            .byte (no data)
$1194F: ??            .byte (no data)
$11950: ??            .byte (no data)
$11951: ??            .byte (no data)
$11952: ??            .byte (no data)
$11953: ??            .byte (no data)
$11954: ??            .byte (no data)
$11955: ??            .byte (no data)
$11956: ??            .byte (no data)
$11957: ??            .byte (no data)
$11958: ??            .byte (no data)
$11959: ??            .byte (no data)
$1195A: ??            .byte (no data)
$1195B: ??            .byte (no data)
$1195C: ??            .byte (no data)
$1195D: ??            .byte (no data)
$1195E: ??            .byte (no data)
$1195F: ??            .byte (no data)
$11960: ??            .byte (no data)
$11961: ??            .byte (no data)
$11962: ??            .byte (no data)
$11963: ??            .byte (no data)
$11964: ??            .byte (no data)
$11965: ??            .byte (no data)
$11966: ??            .byte (no data)
$11967: ??            .byte (no data)
$11968: ??            .byte (no data)
$11969: ??            .byte (no data)
$1196A: ??            .byte (no data)
$1196B: ??            .byte (no data)
$1196C: ??            .byte (no data)
$1196D: ??            .byte (no data)
$1196E: ??            .byte (no data)
$1196F: ??            .byte (no data)
$11970: ??            .byte (no data)
$11971: ??            .byte (no data)
$11972: ??            .byte (no data)
$11973: ??            .byte (no data)
$11974: ??            .byte (no data)
$11975: ??            .byte (no data)
$11976: ??            .byte (no data)
$11977: ??            .byte (no data)
$11978: ??            .byte (no data)
$11979: ??            .byte (no data)
$1197A: ??            .byte (no data)
$1197B: ??            .byte (no data)
$1197C: ??            .byte (no data)
$1197D: ??            .byte (no data)
$1197E: ??            .byte (no data)
$1197F: ??            .byte (no data)
$11980: ??            .byte (no data)
$11981: ??            .byte (no data)
$11982: ??            .byte (no data)
$11983: ??            .byte (no data)
$11984: ??            .byte (no data)
$11985: ??            .byte (no data)
$11986: ??            .byte (no data)
$11987: ??            .byte (no data)
$11988: ??            .byte (no data)
$11989: ??            .byte (no data)
$1198A: ??            .byte (no data)
$1198B: ??            .byte (no data)
$1198C: ??            .byte (no data)
$1198D: ??            .byte (no data)
$1198E: ??            .byte (no data)
$1198F: ??            .byte (no data)
$11990: ??            .byte (no data)
$11991: ??            .byte (no data)
$11992: ??            .byte (no data)
$11993: ??            .byte (no data)
$11994: ??            .byte (no data)
$11995: ??            .byte (no data)
$11996: ??            .byte (no data)
$11997: ??            .byte (no data)
$11998: ??            .byte (no data)
$11999: ??            .byte (no data)
$1199A: ??            .byte (no data)
$1199B: ??            .byte (no data)
$1199C: ??            .byte (no data)
$1199D: ??            .byte (no data)
$1199E: ??            .byte (no data)
$1199F: ??            .byte (no data)
$119A0: ??            .byte (no data)
$119A1: ??            .byte (no data)
$119A2: ??            .byte (no data)
$119A3: ??            .byte (no data)
$119A4: ??            .byte (no data)
$119A5: ??            .byte (no data)
$119A6: ??            .byte (no data)
$119A7: ??            .byte (no data)
$119A8: ??            .byte (no data)
$119A9: ??            .byte (no data)
$119AA: ??            .byte (no data)
$119AB: ??            .byte (no data)
$119AC: ??            .byte (no data)
$119AD: ??            .byte (no data)
$119AE: ??            .byte (no data)
$119AF: ??            .byte (no data)
$119B0: ??            .byte (no data)
$119B1: ??            .byte (no data)
$119B2: ??            .byte (no data)
$119B3: ??            .byte (no data)
$119B4: ??            .byte (no data)
$119B5: ??            .byte (no data)
$119B6: ??            .byte (no data)
$119B7: ??            .byte (no data)
$119B8: ??            .byte (no data)
$119B9: ??            .byte (no data)
$119BA: ??            .byte (no data)
$119BB: ??            .byte (no data)
$119BC: ??            .byte (no data)
$119BD: ??            .byte (no data)
$119BE: ??            .byte (no data)
$119BF: ??            .byte (no data)
$119C0: ??            .byte (no data)
$119C1: ??            .byte (no data)
$119C2: ??            .byte (no data)
$119C3: ??            .byte (no data)
$119C4: ??            .byte (no data)
$119C5: ??            .byte (no data)
$119C6: ??            .byte (no data)
$119C7: ??            .byte (no data)
$119C8: ??            .byte (no data)
$119C9: ??            .byte (no data)
$119CA: ??            .byte (no data)
$119CB: ??            .byte (no data)
$119CC: ??            .byte (no data)
$119CD: ??            .byte (no data)
$119CE: ??            .byte (no data)
$119CF: ??            .byte (no data)
$119D0: ??            .byte (no data)
$119D1: ??            .byte (no data)
$119D2: ??            .byte (no data)
$119D3: ??            .byte (no data)
$119D4: ??            .byte (no data)
$119D5: ??            .byte (no data)
$119D6: ??            .byte (no data)
$119D7: ??            .byte (no data)
$119D8: ??            .byte (no data)
$119D9: ??            .byte (no data)
$119DA: ??            .byte (no data)
$119DB: ??            .byte (no data)
$119DC: ??            .byte (no data)
$119DD: ??            .byte (no data)
$119DE: ??            .byte (no data)
$119DF: ??            .byte (no data)
$119E0: ??            .byte (no data)
$119E1: ??            .byte (no data)
$119E2: ??            .byte (no data)
$119E3: ??            .byte (no data)
$119E4: ??            .byte (no data)
$119E5: ??            .byte (no data)
$119E6: ??            .byte (no data)
$119E7: ??            .byte (no data)
$119E8: ??            .byte (no data)
$119E9: ??            .byte (no data)
$119EA: ??            .byte (no data)
$119EB: ??            .byte (no data)
$119EC: ??            .byte (no data)
$119ED: ??            .byte (no data)
$119EE: ??            .byte (no data)
$119EF: ??            .byte (no data)
$119F0: ??            .byte (no data)
$119F1: ??            .byte (no data)
$119F2: ??            .byte (no data)
$119F3: ??            .byte (no data)
$119F4: ??            .byte (no data)
$119F5: ??            .byte (no data)
$119F6: ??            .byte (no data)
$119F7: ??            .byte (no data)
$119F8: ??            .byte (no data)
$119F9: ??            .byte (no data)
$119FA: ??            .byte (no data)
$119FB: ??            .byte (no data)
$119FC: ??            .byte (no data)
$119FD: ??            .byte (no data)
$119FE: ??            .byte (no data)
$119FF: ??            .byte (no data)
$11A00: ??            .byte (no data)
$11A01: ??            .byte (no data)
$11A02: ??            .byte (no data)
$11A03: ??            .byte (no data)
$11A04: ??            .byte (no data)
$11A05: ??            .byte (no data)
$11A06: ??            .byte (no data)
$11A07: ??            .byte (no data)
$11A08: ??            .byte (no data)
$11A09: ??            .byte (no data)
$11A0A: ??            .byte (no data)
$11A0B: ??            .byte (no data)
$11A0C: ??            .byte (no data)
$11A0D: ??            .byte (no data)
$11A0E: ??            .byte (no data)
$11A0F: ??            .byte (no data)
$11A10: ??            .byte (no data)
$11A11: ??            .byte (no data)
$11A12: ??            .byte (no data)
$11A13: ??            .byte (no data)
$11A14: ??            .byte (no data)
$11A15: ??            .byte (no data)
$11A16: ??            .byte (no data)
$11A17: ??            .byte (no data)
$11A18: ??            .byte (no data)
$11A19: ??            .byte (no data)
$11A1A: ??            .byte (no data)
$11A1B: ??            .byte (no data)
$11A1C: ??            .byte (no data)
$11A1D: ??            .byte (no data)
$11A1E: ??            .byte (no data)
$11A1F: ??            .byte (no data)
$11A20: ??            .byte (no data)
$11A21: ??            .byte (no data)
$11A22: ??            .byte (no data)
$11A23: ??            .byte (no data)
$11A24: ??            .byte (no data)
$11A25: ??            .byte (no data)
$11A26: ??            .byte (no data)
$11A27: ??            .byte (no data)
$11A28: ??            .byte (no data)
$11A29: ??            .byte (no data)
$11A2A: ??            .byte (no data)
$11A2B: ??            .byte (no data)
$11A2C: ??            .byte (no data)
$11A2D: ??            .byte (no data)
$11A2E: ??            .byte (no data)
$11A2F: ??            .byte (no data)
$11A30: ??            .byte (no data)
$11A31: ??            .byte (no data)
$11A32: ??            .byte (no data)
$11A33: ??            .byte (no data)
$11A34: ??            .byte (no data)
$11A35: ??            .byte (no data)
$11A36: ??            .byte (no data)
$11A37: ??            .byte (no data)
$11A38: ??            .byte (no data)
$11A39: ??            .byte (no data)
$11A3A: ??            .byte (no data)
$11A3B: ??            .byte (no data)
$11A3C: ??            .byte (no data)
$11A3D: ??            .byte (no data)
$11A3E: ??            .byte (no data)
$11A3F: ??            .byte (no data)
$11A40: ??            .byte (no data)
$11A41: ??            .byte (no data)
$11A42: ??            .byte (no data)
$11A43: ??            .byte (no data)
$11A44: ??            .byte (no data)
$11A45: ??            .byte (no data)
$11A46: ??            .byte (no data)
$11A47: ??            .byte (no data)
$11A48: ??            .byte (no data)
$11A49: ??            .byte (no data)
$11A4A: ??            .byte (no data)
$11A4B: ??            .byte (no data)
$11A4C: ??            .byte (no data)
$11A4D: ??            .byte (no data)
$11A4E: ??            .byte (no data)
$11A4F: ??            .byte (no data)
$11A50: ??            .byte (no data)
$11A51: ??            .byte (no data)
$11A52: ??            .byte (no data)
$11A53: ??            .byte (no data)
$11A54: ??            .byte (no data)
$11A55: ??            .byte (no data)
$11A56: ??            .byte (no data)
$11A57: ??            .byte (no data)
$11A58: ??            .byte (no data)
$11A59: ??            .byte (no data)
$11A5A: ??            .byte (no data)
$11A5B: ??            .byte (no data)
$11A5C: ??            .byte (no data)
$11A5D: ??            .byte (no data)
$11A5E: ??            .byte (no data)
$11A5F: ??            .byte (no data)
$11A60: ??            .byte (no data)
$11A61: ??            .byte (no data)
$11A62: ??            .byte (no data)
$11A63: ??            .byte (no data)
$11A64: ??            .byte (no data)
$11A65: ??            .byte (no data)
$11A66: ??            .byte (no data)
$11A67: ??            .byte (no data)
$11A68: ??            .byte (no data)
$11A69: ??            .byte (no data)
$11A6A: ??            .byte (no data)
$11A6B: ??            .byte (no data)
$11A6C: ??            .byte (no data)
$11A6D: ??            .byte (no data)
$11A6E: ??            .byte (no data)
$11A6F: ??            .byte (no data)
$11A70: ??            .byte (no data)
$11A71: ??            .byte (no data)
$11A72: ??            .byte (no data)
$11A73: ??            .byte (no data)
$11A74: ??            .byte (no data)
$11A75: ??            .byte (no data)
$11A76: ??            .byte (no data)
$11A77: ??            .byte (no data)
$11A78: ??            .byte (no data)
$11A79: ??            .byte (no data)
$11A7A: ??            .byte (no data)
$11A7B: ??            .byte (no data)
$11A7C: ??            .byte (no data)
$11A7D: ??            .byte (no data)
$11A7E: ??            .byte (no data)
$11A7F: ??            .byte (no data)
$11A80: ??            .byte (no data)
$11A81: ??            .byte (no data)
$11A82: ??            .byte (no data)
$11A83: ??            .byte (no data)
$11A84: ??            .byte (no data)
$11A85: ??            .byte (no data)
$11A86: ??            .byte (no data)
$11A87: ??            .byte (no data)
$11A88: ??            .byte (no data)
$11A89: ??            .byte (no data)
$11A8A: ??            .byte (no data)
$11A8B: ??            .byte (no data)
$11A8C: ??            .byte (no data)
$11A8D: ??            .byte (no data)
$11A8E: ??            .byte (no data)
$11A8F: ??            .byte (no data)
$11A90: ??            .byte (no data)
$11A91: ??            .byte (no data)
$11A92: ??            .byte (no data)
$11A93: ??            .byte (no data)
$11A94: ??            .byte (no data)
$11A95: ??            .byte (no data)
$11A96: ??            .byte (no data)
$11A97: ??            .byte (no data)
$11A98: ??            .byte (no data)
$11A99: ??            .byte (no data)
$11A9A: ??            .byte (no data)
$11A9B: ??            .byte (no data)
$11A9C: ??            .byte (no data)
$11A9D: ??            .byte (no data)
$11A9E: ??            .byte (no data)
$11A9F: ??            .byte (no data)
$11AA0: ??            .byte (no data)
$11AA1: ??            .byte (no data)
$11AA2: ??            .byte (no data)
$11AA3: ??            .byte (no data)
$11AA4: ??            .byte (no data)
$11AA5: ??            .byte (no data)
$11AA6: ??            .byte (no data)
$11AA7: ??            .byte (no data)
$11AA8: ??            .byte (no data)
$11AA9: ??            .byte (no data)
$11AAA: ??            .byte (no data)
$11AAB: ??            .byte (no data)
$11AAC: ??            .byte (no data)
$11AAD: ??            .byte (no data)
$11AAE: ??            .byte (no data)
$11AAF: ??            .byte (no data)
$11AB0: ??            .byte (no data)
$11AB1: ??            .byte (no data)
$11AB2: ??            .byte (no data)
$11AB3: ??            .byte (no data)
$11AB4: ??            .byte (no data)
$11AB5: ??            .byte (no data)
$11AB6: ??            .byte (no data)
$11AB7: ??            .byte (no data)
$11AB8: ??            .byte (no data)
$11AB9: ??            .byte (no data)
$11ABA: ??            .byte (no data)
$11ABB: ??            .byte (no data)
$11ABC: ??            .byte (no data)
$11ABD: ??            .byte (no data)
$11ABE: ??            .byte (no data)
$11ABF: ??            .byte (no data)
$11AC0: ??            .byte (no data)
$11AC1: ??            .byte (no data)
$11AC2: ??            .byte (no data)
$11AC3: ??            .byte (no data)
$11AC4: ??            .byte (no data)
$11AC5: ??            .byte (no data)
$11AC6: ??            .byte (no data)
$11AC7: ??            .byte (no data)
$11AC8: ??            .byte (no data)
$11AC9: ??            .byte (no data)
$11ACA: ??            .byte (no data)
$11ACB: ??            .byte (no data)
$11ACC: ??            .byte (no data)
$11ACD: ??            .byte (no data)
$11ACE: ??            .byte (no data)
$11ACF: ??            .byte (no data)
$11AD0: ??            .byte (no data)
$11AD1: ??            .byte (no data)
$11AD2: ??            .byte (no data)
$11AD3: ??            .byte (no data)
$11AD4: ??            .byte (no data)
$11AD5: ??            .byte (no data)
$11AD6: ??            .byte (no data)
$11AD7: ??            .byte (no data)
$11AD8: ??            .byte (no data)
$11AD9: ??            .byte (no data)
$11ADA: ??            .byte (no data)
$11ADB: ??            .byte (no data)
$11ADC: ??            .byte (no data)
$11ADD: ??            .byte (no data)
$11ADE: ??            .byte (no data)
$11ADF: ??            .byte (no data)
$11AE0: ??            .byte (no data)
$11AE1: ??            .byte (no data)
$11AE2: ??            .byte (no data)
$11AE3: ??            .byte (no data)
$11AE4: ??            .byte (no data)
$11AE5: ??            .byte (no data)
$11AE6: ??            .byte (no data)
$11AE7: ??            .byte (no data)
$11AE8: ??            .byte (no data)
$11AE9: ??            .byte (no data)
$11AEA: ??            .byte (no data)
$11AEB: ??            .byte (no data)
$11AEC: ??            .byte (no data)
$11AED: ??            .byte (no data)
$11AEE: ??            .byte (no data)
$11AEF: ??            .byte (no data)
$11AF0: ??            .byte (no data)
$11AF1: ??            .byte (no data)
$11AF2: ??            .byte (no data)
$11AF3: ??            .byte (no data)
$11AF4: ??            .byte (no data)
$11AF5: ??            .byte (no data)
$11AF6: ??            .byte (no data)
$11AF7: ??            .byte (no data)
$11AF8: ??            .byte (no data)
$11AF9: ??            .byte (no data)
$11AFA: ??            .byte (no data)
$11AFB: ??            .byte (no data)
$11AFC: ??            .byte (no data)
$11AFD: ??            .byte (no data)
$11AFE: ??            .byte (no data)
$11AFF: ??            .byte (no data)
$11B00: ??            .byte (no data)
$11B01: ??            .byte (no data)
$11B02: ??            .byte (no data)
$11B03: ??            .byte (no data)
$11B04: ??            .byte (no data)
$11B05: ??            .byte (no data)