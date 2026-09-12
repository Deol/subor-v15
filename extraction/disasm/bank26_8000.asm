; ---- bank26 $8000-$BFFF (desktop draw/blit) @ $8000 ----
$8000: 4C 80 81     JMP $8180      ; -> $8180
$8003: 4C 45 82     JMP $8245      ; -> $8245
$8006: A9 00        LDA #00
$8008: 8D 00 20     STA $2000      ; -> PPU_CTRL
$800B: 8D 01 20     STA $2001      ; -> PPU_MASK
$800E: 60           RTS
$800F: A9 19        LDA #19
$8011: 8D 00 01     STA $0100
$8014: 20 21 06     JSR $0621
$8017: 60           RTS
$8018: A9 1A        LDA #1A
$801A: 8D 00 01     STA $0100
$801D: 20 21 06     JSR $0621
$8020: 60           RTS
$8021: AD 02 20     LDA $2002      ; -> PPU_STAT
$8024: 30 FB        BMI $8021
$8026: AD 02 20     LDA $2002      ; -> PPU_STAT
$8029: 10 FB        BPL $8026
$802B: 60           RTS
$802C: A9 1B        LDA #1B
$802E: 8D 00 01     STA $0100
$8031: 20 21 06     JSR $0621
$8034: CA           DEX
$8035: D0 F5        BNE $802C
$8037: 60           RTS
$8038: A9 12        LDA #12
$803A: 8D 00 01     STA $0100
$803D: A9 01        LDA #01
$803F: 8D 01 01     STA $0101
$8042: 20 21 06     JSR $0621
$8045: 60           RTS
$8046: A9 12        LDA #12
$8048: 8D 00 01     STA $0100
$804B: A9 81        LDA #81
$804D: 8D 01 01     STA $0101
$8050: 20 21 06     JSR $0621
$8053: 60           RTS
$8054: A9 12        LDA #12
$8056: 8D 00 01     STA $0100
$8059: A9 05        LDA #05
$805B: 8D 01 01     STA $0101
$805E: 20 21 06     JSR $0621
$8061: 60           RTS
$8062: A9 12        LDA #12
$8064: 8D 00 01     STA $0100
$8067: A9 85        LDA #85
$8069: 8D 01 01     STA $0101
$806C: 20 21 06     JSR $0621
$806F: 60           RTS
$8070: A9 32        LDA #32
$8072: 8D 00 01     STA $0100
$8075: A9 00        LDA #00
$8077: 8D 06 01     STA $0106
$807A: A9 00        LDA #00
$807C: 8D 07 01     STA $0107
$807F: A9 00        LDA #00
$8081: 8D 0C 01     STA $010C
$8084: A9 20        LDA #20
$8086: 8D 0F 01     STA $010F
$8089: A9 00        LDA #00
$808B: 8D 0E 01     STA $010E
$808E: 20 21 06     JSR $0621
$8091: 60           RTS
$8092: A2 00        LDX #00
$8094: A9 EF        LDA #EF
$8096: 9D 00 02     STA $0200,X
$8099: A9 00        LDA #00
$809B: 9D 01 02     STA $0201,X
$809E: A9 00        LDA #00
$80A0: 9D 02 02     STA $0202,X
$80A3: A9 FF        LDA #FF
$80A5: 9D 03 02     STA $0203,X
$80A8: E8           INX
$80A9: E8           INX
$80AA: E8           INX
$80AB: E8           INX
$80AC: E0 00        CPX #00
$80AE: D0 E4        BNE $8094
$80B0: 60           RTS
$80B1: A9 51        LDA #51
$80B3: 8D 00 01     STA $0100
$80B6: A9 00        LDA #00
$80B8: 8D 01 01     STA $0101
$80BB: 20 21 06     JSR $0621
$80BE: 60           RTS
$80BF: A9 53        LDA #53
$80C1: 8D 00 01     STA $0100
$80C4: A9 00        LDA #00
$80C6: 8D 01 01     STA $0101
$80C9: 20 21 06     JSR $0621
$80CC: A9 53        LDA #53
$80CE: 8D 00 01     STA $0100
$80D1: A9 01        LDA #01
$80D3: 8D 01 01     STA $0101
$80D6: 20 21 06     JSR $0621
$80D9: A9 53        LDA #53
$80DB: 8D 00 01     STA $0100
$80DE: A9 05        LDA #05
$80E0: 8D 01 01     STA $0101
$80E3: A9 0A        LDA #0A
$80E5: 8D 11 01     STA $0111
$80E8: 20 21 06     JSR $0621
$80EB: 60           RTS
$80EC: A9 53        LDA #53
$80EE: 8D 00 01     STA $0100
$80F1: A9 01        LDA #01
$80F3: 8D 01 01     STA $0101
$80F6: 20 21 06     JSR $0621
$80F9: A9 53        LDA #53
$80FB: 8D 00 01     STA $0100
$80FE: A9 07        LDA #07
$8100: 8D 01 01     STA $0101
$8103: 20 21 06     JSR $0621
$8106: 60           RTS
$8107: A9 51        LDA #51
$8109: 8D 00 01     STA $0100
$810C: A9 03        LDA #03
$810E: 8D 01 01     STA $0101
$8111: 20 21 06     JSR $0621
$8114: A5 E1        LDA $E1
$8116: D0 22        BNE $813A
$8118: 20 EC 80     JSR $80EC      ; -> $80EC
$811B: AD 44 05     LDA $0544
$811E: 0D 45 05     ORA $0545
$8121: D0 17        BNE $813A
$8123: AD 39 05     LDA $0539
$8126: 8D 03 02     STA $0203
$8129: 8D 07 02     STA $0207
$812C: AD 3A 05     LDA $053A
$812F: 8D 00 02     STA $0200
$8132: 18           CLC
$8133: 69 08        ADC #08
$8135: 8D 04 02     STA $0204
$8138: D0 CD        BNE $8107
$813A: 60           RTS
$813B: AD 07 01     LDA $0107
$813E: 8D 00 02     STA $0200
$8141: 18           CLC
$8142: 69 08        ADC #08
$8144: 8D 04 02     STA $0204
$8147: AD 06 01     LDA $0106
$814A: 8D 03 02     STA $0203
$814D: 8D 07 02     STA $0207
$8150: 60           RTS
$8151: A2 00        LDX #00
$8153: A9 00        LDA #00
$8155: 95 00        STA $00,X
$8157: 95 80        STA $80,X
$8159: 9D 00 02     STA $0200,X
$815C: 9D 00 03     STA $0300,X
$815F: 9D 00 04     STA $0400,X
$8162: 9D 00 05     STA $0500,X
$8165: 9D 00 06     STA $0600,X
$8168: 9D 00 07     STA $0700,X
$816B: E8           INX
$816C: D0 E7        BNE $8155
$816E: 60           RTS
$816F: 20 06 80     JSR $8006      ; -> $8006
$8172: 20 51 81     JSR $8151      ; -> $8151
$8175: A9 00        LDA #00
$8177: 8D 16 40     STA $4016      ; -> PAD1
$817A: A9 40        LDA #40
$817C: 8D 17 40     STA $4017      ; -> PAD2
$817F: 60           RTS
$8180: 20 0F 80     JSR $800F      ; -> $800F
$8183: 20 38 80     JSR $8038      ; -> $8038
$8186: 20 FC 93     JSR $93FC      ; -> $93FC
$8189: 20 18 80     JSR $8018      ; -> $8018
$818C: 20 54 80     JSR $8054      ; -> $8054
$818F: A5 C0        LDA $C0
$8191: 8D 38 01     STA $0138
$8194: A9 00        LDA #00
$8196: 85 02        STA $02
$8198: A9 DC        LDA #DC
$819A: 8D 39 01     STA $0139
$819D: A9 9C        LDA #9C
$819F: 8D 3A 01     STA $013A
$81A2: A9 00        LDA #00
$81A4: 85 00        STA $00
$81A6: 20 62 80     JSR $8062      ; -> $8062
$81A9: A9 41        LDA #41
$81AB: 8D 00 01     STA $0100
$81AE: A9 00        LDA #00
$81B0: 8D 01 01     STA $0101
$81B3: A9 05        LDA #05
$81B5: 8D 12 01     STA $0112
$81B8: 20 21 06     JSR $0621
$81BB: A9 00        LDA #00
$81BD: 8D 24 01     STA $0124
$81C0: 20 BF 80     JSR $80BF      ; -> $80BF
$81C3: A9 53        LDA #53
$81C5: 8D 00 01     STA $0100
$81C8: A9 03        LDA #03
$81CA: 8D 01 01     STA $0101
$81CD: A9 00        LDA #00
$81CF: 8D 06 01     STA $0106
$81D2: 8D 07 01     STA $0107
$81D5: A9 FA        LDA #FA
$81D7: 8D 08 01     STA $0108
$81DA: A9 E6        LDA #E6
$81DC: 8D 09 01     STA $0109
$81DF: 20 21 06     JSR $0621
$81E2: A9 53        LDA #53
$81E4: 8D 00 01     STA $0100
$81E7: A9 04        LDA #04
$81E9: 8D 01 01     STA $0101
$81EC: A9 64        LDA #64
$81EE: 8D 06 01     STA $0106
$81F1: 8D 07 01     STA $0107
$81F4: 20 21 06     JSR $0621
$81F7: 20 42 9D     JSR $9D42      ; -> $9D42
$81FA: 20 F0 9D     JSR $9DF0      ; -> $9DF0
$81FD: 20 B1 80     JSR $80B1      ; -> $80B1
$8200: A9 51        LDA #51
$8202: 8D 00 01     STA $0100
$8205: A9 03        LDA #03
$8207: 8D 01 01     STA $0101
$820A: 20 21 06     JSR $0621
$820D: A5 E1        LDA $E1
$820F: D0 29        BNE $823A
$8211: 20 EC 80     JSR $80EC      ; -> $80EC
$8214: AD 39 05     LDA $0539
$8217: 8D 03 02     STA $0203
$821A: 8D 07 02     STA $0207
$821D: AD 3A 05     LDA $053A
$8220: 8D 00 02     STA $0200
$8223: 18           CLC
$8224: 69 08        ADC #08
$8226: 8D 04 02     STA $0204
$8229: AD 44 05     LDA $0544
$822C: D0 0C        BNE $823A
$822E: AD 45 05     LDA $0545
$8231: D0 07        BNE $823A
$8233: AD 24 01     LDA $0124
$8236: C9 26        CMP #26
$8238: 90 C6        BCC $8200
$823A: 20 38 80     JSR $8038      ; -> $8038
$823D: A9 00        LDA #00
$823F: 8D 15 40     STA $4015      ; -> APU_EN
$8242: 20 92 80     JSR $8092      ; -> $8092
$8245: A9 5A        LDA #5A
$8247: 85 CD        STA $CD
$8249: A9 00        LDA #00
$824B: 8D 04 01     STA $0104
$824E: 8D 05 01     STA $0105
$8251: 85 00        STA $00
$8253: 20 0F 80     JSR $800F      ; -> $800F
$8256: 20 38 80     JSR $8038      ; -> $8038
$8259: 20 06 88     JSR $8806      ; -> $8806
$825C: A9 3F        LDA #3F
$825E: 8D 06 20     STA $2006      ; -> PPU_ADDR
$8261: A9 00        LDA #00
$8263: 8D 06 20     STA $2006      ; -> PPU_ADDR
$8266: A2 00        LDX #00
$8268: A9 0D        LDA #0D
$826A: 8D 07 20     STA $2007      ; -> PPU_DATA
$826D: E8           INX
$826E: E0 10        CPX #10
$8270: 90 F8        BCC $826A
$8272: 20 BF 80     JSR $80BF      ; -> $80BF
$8275: A9 53        LDA #53
$8277: 8D 00 01     STA $0100
$827A: A9 03        LDA #03
$827C: 8D 01 01     STA $0101
$827F: A9 00        LDA #00
$8281: 8D 06 01     STA $0106
$8284: 8D 07 01     STA $0107
$8287: A9 FA        LDA #FA
$8289: 8D 08 01     STA $0108
$828C: A9 E6        LDA #E6
$828E: 8D 09 01     STA $0109
$8291: 20 21 06     JSR $0621
$8294: A9 53        LDA #53
$8296: 8D 00 01     STA $0100
$8299: A9 04        LDA #04
$829B: 8D 01 01     STA $0101
$829E: A9 64        LDA #64
$82A0: 8D 06 01     STA $0106
$82A3: 8D 07 01     STA $0107
$82A6: 20 21 06     JSR $0621
$82A9: 20 42 9D     JSR $9D42      ; -> $9D42
$82AC: 20 A2 A4     JSR $A4A2      ; -> $A4A2
$82AF: A9 64        LDA #64
$82B1: 8D 06 01     STA $0106
$82B4: 8D 07 01     STA $0107
$82B7: 20 3B 81     JSR $813B      ; -> $813B
$82BA: A9 C0        LDA #C0
$82BC: 8D 39 01     STA $0139
$82BF: A9 A7        LDA #A7
$82C1: 8D 3A 01     STA $013A
$82C4: A5 C0        LDA $C0
$82C6: 8D 38 01     STA $0138
$82C9: 20 62 80     JSR $8062      ; -> $8062
$82CC: 20 18 80     JSR $8018      ; -> $8018
$82CF: A5 00        LDA $00
$82D1: D0 05        BNE $82D8
$82D3: A2 14        LDX #14
$82D5: 20 2C 80     JSR $802C      ; -> $802C
$82D8: 20 CF 8D     JSR $8DCF      ; -> $8DCF
$82DB: A9 00        LDA #00
$82DD: 85 02        STA $02
$82DF: 8D 32 01     STA $0132
$82E2: A9 01        LDA #01
$82E4: 85 03        STA $03
$82E6: 20 7B 9F     JSR $9F7B      ; -> $9F7B
$82E9: A9 51        LDA #51
$82EB: 8D 00 01     STA $0100
$82EE: A9 03        LDA #03
$82F0: 8D 01 01     STA $0101
$82F3: 20 21 06     JSR $0621
$82F6: A5 E1        LDA $E1
$82F8: D0 03        BNE $82FD
$82FA: 4C 59 83     JMP $8359      ; -> $8359
$82FD: C9 0D        CMP #0D
$82FF: D0 03        BNE $8304
$8301: 4C FD 83     JMP $83FD      ; -> $83FD
$8304: C9 84        CMP #84
$8306: D0 0F        BNE $8317
$8308: A5 02        LDA $02
$830A: C9 04        CMP #04
$830C: 90 4B        BCC $8359
$830E: 85 03        STA $03
$8310: A9 00        LDA #00
$8312: 85 02        STA $02
$8314: 4C E1 83     JMP $83E1      ; -> $83E1
$8317: C9 86        CMP #86
$8319: D0 0F        BNE $832A
$831B: A5 02        LDA $02
$831D: C9 00        CMP #00
$831F: D0 38        BNE $8359
$8321: 85 03        STA $03
$8323: A9 04        LDA #04
$8325: 85 02        STA $02
$8327: 4C E1 83     JMP $83E1      ; -> $83E1
$832A: C9 88        CMP #88
$832C: D0 0D        BNE $833B
$832E: A5 02        LDA $02
$8330: C9 00        CMP #00
$8332: F0 25        BEQ $8359
$8334: 85 03        STA $03
$8336: C6 02        DEC $02
$8338: 4C E1 83     JMP $83E1      ; -> $83E1
$833B: C9 82        CMP #82
$833D: D0 0D        BNE $834C
$833F: A5 02        LDA $02
$8341: C9 03        CMP #03
$8343: B0 14        BCS $8359
$8345: 85 03        STA $03
$8347: E6 02        INC $02
$8349: 4C E1 83     JMP $83E1      ; -> $83E1
$834C: AD 32 01     LDA $0132
$834F: F0 08        BEQ $8359
$8351: A9 00        LDA #00
$8353: 8D 32 01     STA $0132
$8356: 4C D5 83     JMP $83D5      ; -> $83D5
$8359: 20 EC 80     JSR $80EC      ; -> $80EC
$835C: AD 48 05     LDA $0548
$835F: 85 00        STA $00
$8361: AD 44 05     LDA $0544
$8364: F0 78        BEQ $83DE
$8366: AD 39 05     LDA $0539
$8369: C9 10        CMP #10
$836B: 90 56        BCC $83C3
$836D: C9 40        CMP #40
$836F: B0 2D        BCS $839E
$8371: AD 3A 05     LDA $053A
$8374: C9 10        CMP #10
$8376: 90 66        BCC $83DE
$8378: A9 10        LDA #10
$837A: 85 01        STA $01
$837C: A2 00        LDX #00
$837E: A5 01        LDA $01
$8380: 18           CLC
$8381: 69 30        ADC #30
$8383: 85 01        STA $01
$8385: CD 3A 05     CMP $053A
$8388: B0 08        BCS $8392
$838A: E8           INX
$838B: E0 04        CPX #04
$838D: 90 EF        BCC $837E
$838F: 4C C3 83     JMP $83C3      ; -> $83C3
$8392: A5 02        LDA $02
$8394: 85 03        STA $03
$8396: 86 02        STX $02
$8398: 20 7B 9F     JSR $9F7B      ; -> $9F7B
$839B: 4C BC 83     JMP $83BC      ; -> $83BC
$839E: C9 50        CMP #50
$83A0: 90 3C        BCC $83DE
$83A2: C9 78        CMP #78
$83A4: B0 38        BCS $83DE
$83A6: AD 3A 05     LDA $053A
$83A9: C9 10        CMP #10
$83AB: 90 31        BCC $83DE
$83AD: C9 40        CMP #40
$83AF: B0 2D        BCS $83DE
$83B1: A5 02        LDA $02
$83B3: 85 03        STA $03
$83B5: A9 04        LDA #04
$83B7: 85 02        STA $02
$83B9: 20 7B 9F     JSR $9F7B      ; -> $9F7B
$83BC: A5 00        LDA $00
$83BE: F0 1E        BEQ $83DE
$83C0: 4C FD 83     JMP $83FD      ; -> $83FD
$83C3: AD 39 05     LDA $0539
$83C6: C9 08        CMP #08
$83C8: 90 14        BCC $83DE
$83CA: C9 38        CMP #38
$83CC: B0 10        BCS $83DE
$83CE: AD 3A 05     LDA $053A
$83D1: C9 E0        CMP #E0
$83D3: 90 09        BCC $83DE
$83D5: 20 50 A5     JSR $A550      ; -> $A550
$83D8: 20 EB 9F     JSR $9FEB      ; -> $9FEB
$83DB: 4C 18 84     JMP $8418      ; -> $8418
$83DE: 4C E9 82     JMP $82E9      ; -> $82E9
$83E1: 20 7B 9F     JSR $9F7B      ; -> $9F7B
$83E4: 4C E9 82     JMP $82E9      ; -> $82E9
$83E7: A5 02        LDA $02
$83E9: 85 03        STA $03
$83EB: E6 02        INC $02
$83ED: A5 02        LDA $02
$83EF: C9 05        CMP #05
$83F1: 90 04        BCC $83F7
$83F3: A9 00        LDA #00
$83F5: 85 02        STA $02
$83F7: 20 7B 9F     JSR $9F7B      ; -> $9F7B
$83FA: 4C E9 82     JMP $82E9      ; -> $82E9
$83FD: A5 02        LDA $02
$83FF: 0A           ASL
$8400: AA           TAX
$8401: BD 0E 84     LDA $840E,X
$8404: 85 C8        STA $C8
$8406: BD 0F 84     LDA $840F,X
$8409: 85 C9        STA $C9
$840B: 6C C8 00     JMP $00C8
$840E: 06 8E        ASL $8E
$8410: 55 D1        EOR $D1,X
$8412: FA          .byte $FA
$8413: 8F          .byte $8F
$8414: 55 8F        EOR $8F,X
$8416: 39 90 A9     AND $A990,Y
$8419: 00           BRK
$841A: 85 05        STA $05
$841C: 85 04        STA $04
$841E: A9 FF        LDA #FF
$8420: 85 06        STA $06
$8422: A9 51        LDA #51
$8424: 8D 00 01     STA $0100
$8427: A9 03        LDA #03
$8429: 8D 01 01     STA $0101
$842C: 20 21 06     JSR $0621
$842F: A5 E1        LDA $E1
$8431: D0 03        BNE $8436
$8433: 4C F1 84     JMP $84F1      ; -> $84F1
$8436: C9 0D        CMP #0D
$8438: D0 03        BNE $843D
$843A: 4C C1 85     JMP $85C1      ; -> $85C1
$843D: C9 88        CMP #88
$843F: D0 27        BNE $8468
$8441: A5 05        LDA $05
$8443: D0 08        BNE $844D
$8445: A5 04        LDA $04
$8447: C9 04        CMP #04
$8449: F0 0D        BEQ $8458
$844B: D0 06        BNE $8453
$844D: A5 04        LDA $04
$844F: C9 08        CMP #08
$8451: F0 0B        BEQ $845E
$8453: E6 04        INC $04
$8455: 4C 62 84     JMP $8462      ; -> $8462
$8458: A9 01        LDA #01
$845A: 85 04        STA $04
$845C: D0 04        BNE $8462
$845E: A9 05        LDA #05
$8460: 85 04        STA $04
$8462: 20 F4 A5     JSR $A5F4      ; -> $A5F4
$8465: 4C 22 84     JMP $8422      ; -> $8422
$8468: C9 82        CMP #82
$846A: D0 22        BNE $848E
$846C: A5 05        LDA $05
$846E: D0 08        BNE $8478
$8470: A5 04        LDA $04
$8472: C9 01        CMP #01
$8474: F0 0C        BEQ $8482
$8476: D0 06        BNE $847E
$8478: A5 04        LDA $04
$847A: C9 06        CMP #06
$847C: 90 0A        BCC $8488
$847E: C6 04        DEC $04
$8480: D0 E0        BNE $8462
$8482: A9 04        LDA #04
$8484: 85 04        STA $04
$8486: D0 DA        BNE $8462
$8488: A9 08        LDA #08
$848A: 85 04        STA $04
$848C: D0 D4        BNE $8462
$848E: C9 86        CMP #86
$8490: D0 15        BNE $84A7
$8492: A5 04        LDA $04
$8494: C9 04        CMP #04
$8496: D0 59        BNE $84F1
$8498: E6 04        INC $04
$849A: A9 FF        LDA #FF
$849C: 85 06        STA $06
$849E: 20 3B A0     JSR $A03B      ; -> $A03B
$84A1: A9 01        LDA #01
$84A3: 85 05        STA $05
$84A5: D0 BB        BNE $8462
$84A7: C9 84        CMP #84
$84A9: D0 12        BNE $84BD
$84AB: A5 05        LDA $05
$84AD: F0 42        BEQ $84F1
$84AF: A9 04        LDA #04
$84B1: 85 04        STA $04
$84B3: 20 EC A6     JSR $A6EC      ; -> $A6EC
$84B6: A9 00        LDA #00
$84B8: 85 05        STA $05
$84BA: 4C 22 84     JMP $8422      ; -> $8422
$84BD: C9 1B        CMP #1B
$84BF: D0 30        BNE $84F1
$84C1: AD 32 01     LDA $0132
$84C4: F0 07        BEQ $84CD
$84C6: A9 00        LDA #00
$84C8: 8D 32 01     STA $0132
$84CB: F0 24        BEQ $84F1
$84CD: 20 94 A4     JSR $A494      ; -> $A494
$84D0: 20 1F 88     JSR $881F      ; -> $881F
$84D3: 20 94 A4     JSR $A494      ; -> $A494
$84D6: 20 E7 A5     JSR $A5E7      ; -> $A5E7
$84D9: A5 02        LDA $02
$84DB: 85 03        STA $03
$84DD: E6 03        INC $03
$84DF: A5 03        LDA $03
$84E1: C9 05        CMP #05
$84E3: 90 04        BCC $84E9
$84E5: A9 00        LDA #00
$84E7: 85 03        STA $03
$84E9: A9 00        LDA #00
$84EB: 8D 32 01     STA $0132
$84EE: 4C E6 82     JMP $82E6      ; -> $82E6
$84F1: A9 18        LDA #18
$84F3: 8D 00 01     STA $0100
$84F6: 20 21 06     JSR $0621
$84F9: A2 02        LDX #02
$84FB: 20 2C 80     JSR $802C      ; -> $802C
$84FE: 20 EC 80     JSR $80EC      ; -> $80EC
$8501: AD 44 05     LDA $0544
$8504: 85 00        STA $00
$8506: AD 39 05     LDA $0539
$8509: C9 40        CMP #40
$850B: B0 69        BCS $8576
$850D: AD 3A 05     LDA $053A
$8510: C9 A0        CMP #A0
$8512: 90 13        BCC $8527
$8514: C9 B0        CMP #B0
$8516: 90 1D        BCC $8535
$8518: C9 C0        CMP #C0
$851A: 90 1C        BCC $8538
$851C: C9 D0        CMP #D0
$851E: 90 1C        BCC $853C
$8520: C9 E0        CMP #E0
$8522: 90 1C        BCC $8540
$8524: 4C B4 85     JMP $85B4      ; -> $85B4
$8527: AD 45 05     LDA $0545
$852A: 0D 44 05     ORA $0544
$852D: F0 03        BEQ $8532
$852F: 4C C1 84     JMP $84C1      ; -> $84C1
$8532: 4C 22 84     JMP $8422      ; -> $8422
$8535: 4C 57 85     JMP $8557      ; -> $8557
$8538: A9 03        LDA #03
$853A: D0 08        BNE $8544
$853C: A9 02        LDA #02
$853E: D0 04        BNE $8544
$8540: A9 01        LDA #01
$8542: D0 00        BNE $8544
$8544: 85 04        STA $04
$8546: A5 05        LDA $05
$8548: F0 07        BEQ $8551
$854A: A9 00        LDA #00
$854C: 85 05        STA $05
$854E: 20 EC A6     JSR $A6EC      ; -> $A6EC
$8551: 20 F4 A5     JSR $A5F4      ; -> $A5F4
$8554: 4C B7 85     JMP $85B7      ; -> $85B7
$8557: A5 05        LDA $05
$8559: F0 03        BEQ $855E
$855B: 4C B7 85     JMP $85B7      ; -> $85B7
$855E: A9 04        LDA #04
$8560: 85 04        STA $04
$8562: 20 F4 A5     JSR $A5F4      ; -> $A5F4
$8565: A9 01        LDA #01
$8567: 85 05        STA $05
$8569: A9 FF        LDA #FF
$856B: 85 06        STA $06
$856D: 20 3B A0     JSR $A03B      ; -> $A03B
$8570: 4C 22 84     JMP $8422      ; -> $8422
$8573: 4C 98 84     JMP $8498      ; -> $8498
$8576: A5 05        LDA $05
$8578: F0 AD        BEQ $8527
$857A: AD 39 05     LDA $0539
$857D: C9 80        CMP #80
$857F: 90 03        BCC $8584
$8581: 4C 27 85     JMP $8527      ; -> $8527
$8584: AD 3A 05     LDA $053A
$8587: C9 70        CMP #70
$8589: 90 9C        BCC $8527
$858B: C9 80        CMP #80
$858D: 90 0F        BCC $859E
$858F: C9 90        CMP #90
$8591: 90 0F        BCC $85A2
$8593: C9 A0        CMP #A0
$8595: 90 0F        BCC $85A6
$8597: C9 B0        CMP #B0
$8599: 90 0F        BCC $85AA
$859B: 4C 27 85     JMP $8527      ; -> $8527
$859E: A9 08        LDA #08
$85A0: D0 0A        BNE $85AC
$85A2: A9 07        LDA #07
$85A4: D0 06        BNE $85AC
$85A6: A9 06        LDA #06
$85A8: D0 02        BNE $85AC
$85AA: A9 05        LDA #05
$85AC: 85 04        STA $04
$85AE: 20 F4 A5     JSR $A5F4      ; -> $A5F4
$85B1: 4C B7 85     JMP $85B7      ; -> $85B7
$85B4: 4C 22 84     JMP $8422      ; -> $8422
$85B7: A5 00        LDA $00
$85B9: F0 03        BEQ $85BE
$85BB: 4C C1 85     JMP $85C1      ; -> $85C1
$85BE: 4C 22 84     JMP $8422      ; -> $8422
$85C1: A5 04        LDA $04
$85C3: C9 04        CMP #04
$85C5: D0 03        BNE $85CA
$85C7: 4C 22 84     JMP $8422      ; -> $8422
$85CA: 20 E7 A5     JSR $A5E7      ; -> $A5E7
$85CD: 20 1F 88     JSR $881F      ; -> $881F
$85D0: 20 7B 9F     JSR $9F7B      ; -> $9F7B
$85D3: A5 04        LDA $04
$85D5: 38           SEC
$85D6: E9 01        SBC #01
$85D8: 0A           ASL
$85D9: AA           TAX
$85DA: BD E7 85     LDA $85E7,X
$85DD: 85 C8        STA $C8
$85DF: BD E8 85     LDA $85E8,X
$85E2: 85 C9        STA $C9
$85E4: 6C C8 00     JMP $00C8
$85E7: F7          .byte $F7
$85E8: 85 A5        STA $A5
$85EA: 86 55        STX $55
$85EC: 8F          .byte $8F
$85ED: 94 E6        STY $E6,X
$85EF: 55 D1        EOR $D1,X
$85F1: 2D 92 3B     AND $3B92
$85F4: 92          .byte $92
$85F5: 49 92        EOR #92
$85F7: 20 94 A4     JSR $A494      ; -> $A494
$85FA: 20 9B CD     JSR $CD9B      ; -> $CD9B
$85FD: 20 90 CF     JSR $CF90      ; -> $CF90
$8600: 20 94 A4     JSR $A494      ; -> $A494
$8603: 20 B1 80     JSR $80B1      ; -> $80B1
$8606: A9 51        LDA #51
$8608: 8D 00 01     STA $0100
$860B: A9 03        LDA #03
$860D: 8D 01 01     STA $0101
$8610: 20 21 06     JSR $0621
$8613: A5 E1        LDA $E1
$8615: F0 26        BEQ $863D
$8617: C9 1B        CMP #1B
$8619: F0 13        BEQ $862E
$861B: C9 53        CMP #53
$861D: F0 15        BEQ $8634
$861F: C9 73        CMP #73
$8621: F0 11        BEQ $8634
$8623: C9 52        CMP #52
$8625: F0 13        BEQ $863A
$8627: C9 72        CMP #72
$8629: F0 0F        BEQ $863A
$862B: 4C 3D 86     JMP $863D      ; -> $863D
$862E: 20 79 B1     JSR $B179      ; -> $B179
$8631: 4C E6 82     JMP $82E6      ; -> $82E6
$8634: 20 4C D0     JSR $D04C      ; -> $D04C
$8637: 4C 37 86     JMP $8637      ; -> $8637
$863A: 4C 80 81     JMP $8180      ; -> $8180
$863D: 20 EC 80     JSR $80EC      ; -> $80EC
$8640: AD 39 05     LDA $0539
$8643: 8D 03 02     STA $0203
$8646: 8D 07 02     STA $0207
$8649: AD 3A 05     LDA $053A
$864C: 8D 00 02     STA $0200
$864F: 18           CLC
$8650: 69 08        ADC #08
$8652: 8D 04 02     STA $0204
$8655: AD 44 05     LDA $0544
$8658: F0 AC        BEQ $8606
$865A: AD 3A 05     LDA $053A
$865D: C9 50        CMP #50
$865F: 90 A5        BCC $8606
$8661: C9 60        CMP #60
$8663: 90 13        BCC $8678
$8665: C9 88        CMP #88
$8667: 90 9D        BCC $8606
$8669: C9 98        CMP #98
$866B: 90 19        BCC $8686
$866D: C9 A8        CMP #A8
$866F: 90 95        BCC $8606
$8671: C9 B8        CMP #B8
$8673: 90 1F        BCC $8694
$8675: 4C 06 86     JMP $8606      ; -> $8606
$8678: AD 39 05     LDA $0539
$867B: C9 D0        CMP #D0
$867D: 90 23        BCC $86A2
$867F: C9 E0        CMP #E0
$8681: 90 AB        BCC $862E
$8683: 4C 06 86     JMP $8606      ; -> $8606
$8686: AD 39 05     LDA $0539
$8689: C9 60        CMP #60
$868B: 90 15        BCC $86A2
$868D: C9 D0        CMP #D0
$868F: 90 A3        BCC $8634
$8691: 4C 06 86     JMP $8606      ; -> $8606
$8694: AD 39 05     LDA $0539
$8697: C9 60        CMP #60
$8699: 90 07        BCC $86A2
$869B: C9 D0        CMP #D0
$869D: 90 9B        BCC $863A
$869F: 4C 06 86     JMP $8606      ; -> $8606
$86A2: 4C 06 86     JMP $8606      ; -> $8606
$86A5: 20 67 C8     JSR $C867      ; -> $C867
$86A8: 20 E9 CC     JSR $CCE9      ; -> $CCE9
$86AB: 20 54 80     JSR $8054      ; -> $8054
$86AE: A9 61        LDA #61
$86B0: 8D 39 01     STA $0139
$86B3: A9 CD        LDA #CD
$86B5: 8D 3A 01     STA $013A
$86B8: 20 62 80     JSR $8062      ; -> $8062
$86BB: A9 00        LDA #00
$86BD: 85 12        STA $12
$86BF: 85 0B        STA $0B
$86C1: 20 48 CD     JSR $CD48      ; -> $CD48
$86C4: A9 51        LDA #51
$86C6: 8D 00 01     STA $0100
$86C9: A9 03        LDA #03
$86CB: 8D 01 01     STA $0101
$86CE: 20 21 06     JSR $0621
$86D1: A5 E1        LDA $E1
$86D3: F0 7D        BEQ $8752
$86D5: C9 0D        CMP #0D
$86D7: F0 27        BEQ $8700
$86D9: C9 1B        CMP #1B
$86DB: F0 44        BEQ $8721
$86DD: C9 08        CMP #08
$86DF: F0 5E        BEQ $873F
$86E1: C9 20        CMP #20
$86E3: 90 6D        BCC $8752
$86E5: C9 7F        CMP #7F
$86E7: B0 69        BCS $8752
$86E9: A5 12        LDA $12
$86EB: C9 08        CMP #08
$86ED: F0 D5        BEQ $86C4
$86EF: A6 12        LDX $12
$86F1: A5 E1        LDA $E1
$86F3: 95 40        STA $40,X
$86F5: 20 95 CC     JSR $CC95      ; -> $CC95
$86F8: E6 12        INC $12
$86FA: 20 48 CD     JSR $CD48      ; -> $CD48
$86FD: 4C C4 86     JMP $86C4      ; -> $86C4
$8700: 20 8A E4     JSR $E48A      ; -> $E48A
$8703: A9 00        LDA #00
$8705: 85 14        STA $14
$8707: 20 D3 E4     JSR $E4D3      ; -> $E4D3
$870A: F0 06        BEQ $8712
$870C: 4C AB 87     JMP $87AB      ; -> $87AB
$870F: 4C C4 86     JMP $86C4      ; -> $86C4
$8712: A5 14        LDA $14
$8714: C9 09        CMP #09
$8716: B0 06        BCS $871E
$8718: 4C AB 87     JMP $87AB      ; -> $87AB
$871B: 4C C4 86     JMP $86C4      ; -> $86C4
$871E: 4C 95 87     JMP $8795      ; -> $8795
$8721: A9 FF        LDA #FF
$8723: 8D 08 02     STA $0208
$8726: 8D 0C 02     STA $020C
$8729: 20 54 80     JSR $8054      ; -> $8054
$872C: 20 79 B1     JSR $B179      ; -> $B179
$872F: A9 C0        LDA #C0
$8731: 8D 39 01     STA $0139
$8734: A9 A7        LDA #A7
$8736: 8D 3A 01     STA $013A
$8739: 20 62 80     JSR $8062      ; -> $8062
$873C: 4C E6 82     JMP $82E6      ; -> $82E6
$873F: A5 12        LDA $12
$8741: F0 81        BEQ $86C4
$8743: C6 12        DEC $12
$8745: 20 48 CD     JSR $CD48      ; -> $CD48
$8748: A6 12        LDX $12
$874A: A9 20        LDA #20
$874C: 20 95 CC     JSR $CC95      ; -> $CC95
$874F: 4C C4 86     JMP $86C4      ; -> $86C4
$8752: 20 EC 80     JSR $80EC      ; -> $80EC
$8755: AD 44 05     LDA $0544
$8758: F0 38        BEQ $8792
$875A: AD 3A 05     LDA $053A
$875D: C9 50        CMP #50
$875F: 90 31        BCC $8792
$8761: C9 60        CMP #60
$8763: B0 0D        BCS $8772
$8765: AD 39 05     LDA $0539
$8768: C9 E0        CMP #E0
$876A: 90 26        BCC $8792
$876C: C9 F0        CMP #F0
$876E: B0 22        BCS $8792
$8770: 90 AF        BCC $8721
$8772: C9 A0        CMP #A0
$8774: 90 1C        BCC $8792
$8776: C9 B0        CMP #B0
$8778: B0 18        BCS $8792
$877A: AD 39 05     LDA $0539
$877D: C9 68        CMP #68
$877F: 90 11        BCC $8792
$8781: C9 98        CMP #98
$8783: B0 03        BCS $8788
$8785: 4C 00 87     JMP $8700      ; -> $8700
$8788: C9 B0        CMP #B0
$878A: 90 06        BCC $8792
$878C: C9 E0        CMP #E0
$878E: B0 02        BCS $8792
$8790: 90 8F        BCC $8721
$8792: 4C C4 86     JMP $86C4      ; -> $86C4
$8795: A5 14        LDA $14
$8797: C9 25        CMP #25
$8799: F0 07        BEQ $87A2
$879B: C9 26        CMP #26
$879D: F0 03        BEQ $87A2
$879F: 4C 1E D2     JMP $D21E      ; -> $D21E
$87A2: 20 54 80     JSR $8054      ; -> $8054
$87A5: 20 92 80     JSR $8092      ; -> $8092
$87A8: 4C F4 8F     JMP $8FF4      ; -> $8FF4
$87AB: 20 54 80     JSR $8054      ; -> $8054
$87AE: 20 83 CD     JSR $CD83      ; -> $CD83
$87B1: 20 BD C7     JSR $C7BD      ; -> $C7BD
$87B4: A9 51        LDA #51
$87B6: 8D 00 01     STA $0100
$87B9: A9 03        LDA #03
$87BB: 8D 01 01     STA $0101
$87BE: 20 21 06     JSR $0621
$87C1: A5 E1        LDA $E1
$87C3: F0 08        BEQ $87CD
$87C5: C9 0D        CMP #0D
$87C7: F0 37        BEQ $8800
$87C9: C9 1B        CMP #1B
$87CB: F0 33        BEQ $8800
$87CD: 20 EC 80     JSR $80EC      ; -> $80EC
$87D0: AD 39 05     LDA $0539
$87D3: 8D 03 02     STA $0203
$87D6: 8D 07 02     STA $0207
$87D9: AD 3A 05     LDA $053A
$87DC: 8D 00 02     STA $0200
$87DF: 18           CLC
$87E0: 69 08        ADC #08
$87E2: 8D 04 02     STA $0204
$87E5: AD 44 05     LDA $0544
$87E8: F0 CA        BEQ $87B4
$87EA: AD 39 05     LDA $0539
$87ED: C9 88        CMP #88
$87EF: 90 C3        BCC $87B4
$87F1: C9 B8        CMP #B8
$87F3: B0 BF        BCS $87B4
$87F5: AD 3A 05     LDA $053A
$87F8: C9 88        CMP #88
$87FA: 90 B8        BCC $87B4
$87FC: C9 98        CMP #98
$87FE: B0 B4        BCS $87B4
$8800: 20 79 B1     JSR $B179      ; -> $B179
$8803: 4C A5 86     JMP $86A5      ; -> $86A5
$8806: A9 D0        LDA #D0
$8808: 8D 00 01     STA $0100
$880B: A9 03        LDA #03
$880D: 8D 01 01     STA $0101
$8810: A5 C0        LDA $C0
$8812: 85 C1        STA $C1
$8814: A9 41        LDA #41
$8816: 85 C2        STA $C2
$8818: A9 88        LDA #88
$881A: 85 C3        STA $C3
$881C: 20 21 06     JSR $0621
$881F: A9 78        LDA #78
$8821: 85 CD        STA $CD
$8823: A9 D0        LDA #D0
$8825: 8D 00 01     STA $0100
$8828: A9 00        LDA #00
$882A: 8D 01 01     STA $0101
$882D: A5 C0        LDA $C0
$882F: 85 C1        STA $C1
$8831: A9 41        LDA #41
$8833: 85 C2        STA $C2
$8835: A9 88        LDA #88
$8837: 85 C3        STA $C3
$8839: A9 5A        LDA #5A
$883B: 85 CD        STA $CD
$883D: 20 21 06     JSR $0621
$8840: 60           RTS
$8841: 20 1E 6F     JSR $6F1E
$8844: 04          .byte $04
$8845: 89          .byte $89
$8846: 04          .byte $04
$8847: C9 04        CMP #04
$8849: 7E 05 FF     ROR $FF05,X
$884C: 00           BRK
$884D: 80          .byte $80
$884E: 01 7F        ORA ($7F,X)
$8850: FE E0 F0     INC $F0E0,X
$8853: F7          .byte $F7
$8854: 3F          .byte $3F
$8855: 7E FB A0     ROR $A0FB,X
$8858: FC          .byte $FC
$8859: 03          .byte $03
$885A: 06 C0        ASL $C0
$885C: 40           RTI
$885D: D3          .byte $D3
$885E: F0 EF        BEQ $884F
$8860: E8           INX
$8861: E5 EB        SBC $EB
$8863: D1 F0        CMP ($F0),Y
$8865: 26 E5        ROL $E5
$8867: E3          .byte $E3
$8868: D4          .byte $D4
$8869: 00           BRK
$886A: FF          .byte $FF
$886B: 00           BRK
$886C: FF          .byte $FF
$886D: 23          .byte $23
$886E: D2          .byte $D2
$886F: 7D 40 31     ADC $3140,X
$8872: D1 FF        CMP ($FF),Y
$8874: 33          .byte $33
$8875: 21 D3        AND ($D3,X)
$8877: FC          .byte $FC
$8878: 00           BRK
$8879: C0 E3        CPY #E3
$887B: D0 D5        BNE $8852
$887D: 50 00        BVC $887F
$887F: 02          .byte $02
$8880: 0E DE E3     ASL $E3DE      ; -> $E3DE
$8883: CE D1 4E     DEC $4ED1
$8886: 40           RTI
$8887: D2          .byte $D2
$8888: FC          .byte $FC
$8889: F1 27        SBC ($27),Y
$888B: 40           RTI
$888C: D4          .byte $D4
$888D: FC          .byte $FC
$888E: F0 F4        BEQ $8884
$8890: F7          .byte $F7
$8891: 20 D2 CF     JSR $CFD2      ; -> $CFD2
$8894: 11 27        ORA ($27),Y
$8896: D2          .byte $D2
$8897: 70 00        BVS $8899
$8899: 20 D3 CF     JSR $CFD3      ; -> $CFD3
$889C: 01 0E        ORA ($0E,X)
$889E: E2          .byte $E2
$889F: 0F          .byte $0F
$88A0: D1 8F        CMP ($8F),Y
$88A2: 40           RTI
$88A3: D4          .byte $D4
$88A4: 3F          .byte $3F
$88A5: 07          .byte $07
$88A6: 01 00        ORA ($00,X)
$88A8: 40           RTI
$88A9: D4          .byte $D4
$88AA: 3F          .byte $3F
$88AB: C7          .byte $C7
$88AC: F9 FE E4     SBC $E4FE,Y
$88AF: EB          .byte $EB
$88B0: D2          .byte $D2
$88B1: E8           INX
$88B2: EF          .byte $EF
$88B3: 26 E4        ROL $E4
$88B5: E3          .byte $E3
$88B6: 26 D8        ROL $D8
$88B8: EF          .byte $EF
$88B9: E0 00        CPX #00
$88BB: DF          .byte $DF
$88BC: C0 FF        CPY #FF
$88BE: 00           BRK
$88BF: FF          .byte $FF
$88C0: 31 E2        AND ($E2),Y
$88C2: C0 D1        CPY #D1
$88C4: FF          .byte $FF
$88C5: 21 D2        AND ($D2,X)
$88C7: FF          .byte $FF
$88C8: 00           BRK
$88C9: E3          .byte $E3
$88CA: 50 D3        BVC $889F
$88CC: D0 10        BNE $88DE
$88CE: F0 21        BEQ $88F1
$88D0: E3          .byte $E3
$88D1: 4E D6 CE     LSR $CED6      ; -> $CED6
$88D4: 0E 0C FA     ASL $FA0C      ; -> $FA0C
$88D7: 06 F0        ASL $F0
$88D9: E3          .byte $E3
$88DA: F8           SED
$88DB: 3D D2 FE     AND $FED2,X
$88DE: F7          .byte $F7
$88DF: 3B          .byte $3B
$88E0: E3          .byte $E3
$88E1: FD D1 FE     SBC $FED1,X
$88E4: 21 D8        AND ($D8,X)
$88E6: 38           SEC
$88E7: 47          .byte $47
$88E8: 0F          .byte $0F
$88E9: 43          .byte $43
$88EA: 60           RTS
$88EB: 70 F1        BVS $88DE
$88ED: FE 60 D2     INC $D260,X
$88F0: 00           BRK
$88F1: 02          .byte $02
$88F2: E2          .byte $E2
$88F3: 0E E3 0D     ASL $0DE3
$88F6: D5 8D        CMP $8D,X
$88F8: FC          .byte $FC
$88F9: 30 C0        BMI $88BB
$88FB: E0 E4        CPX #E4
$88FD: E1 E3        SBC ($E3,X)
$88FF: EF          .byte $EF
$8900: D3          .byte $D3
$8901: E0 C0        CPX #C0
$8903: 80          .byte $80
$8904: 21 26        AND ($26,X)
$8906: D6 E3        DEC $E3,X
$8908: E0 D5        CPX #D5
$890A: AA           TAX
$890B: 55 00        EOR $00,X
$890D: 30 61        BMI $8970
$890F: D1 05        CMP ($05),Y
$8911: 21 D4        AND ($D4,X)
$8913: 55 AA        EOR $AA,X
$8915: 55 00        EOR $00,X
$8917: 27          .byte $27
$8918: D1 F1        CMP ($F1),Y
$891A: 31 DA        AND ($DA),Y
$891C: 01 03        ORA ($03,X)
$891E: 06 C6        ASL $C6
$8920: 05 00        ORA $00
$8922: 54          .byte $54
$8923: A8           TAY
$8924: 51 03        EOR ($03),Y
$8926: 25 60        AND $60
$8928: 25 60        AND $60
$892A: D7          .byte $D7
$892B: 22          .byte $22
$892C: 17          .byte $17
$892D: 07          .byte $07
$892E: 00           BRK
$892F: 80          .byte $80
$8930: F0 FE        BEQ $8930
$8932: 30 24        BMI $8958
$8934: D5 8F        CMP $8F,X
$8936: F1 FE        SBC ($FE),Y
$8938: FF          .byte $FF
$8939: 9D E3 1B     STA $1BE3,X
$893C: D5 13        CMP $13,X
$893E: 0F          .byte $0F
$893F: 3F          .byte $3F
$8940: FF          .byte $FF
$8941: C1 E4        CMP ($E4,X)
$8943: C3          .byte $C3
$8944: D2          .byte $D2
$8945: CF          .byte $CF
$8946: 3F          .byte $3F
$8947: C0 D5        CPY #D5
$8949: EA           NOP
$894A: 1B          .byte $1B
$894B: DB          .byte $DB
$894C: 00           BRK
$894D: DB          .byte $DB
$894E: B0 D5        BCS $8925
$8950: F7          .byte $F7
$8951: 6E C2 59     ROR $59C2
$8954: DB          .byte $DB
$8955: B0 D5        BCS $892C
$8957: 7E FE 10     ROR $10FE,X
$895A: D6 D0        DEC $D0,X
$895C: C0 D4        CPY #D4
$895E: FC          .byte $FC
$895F: 0D EC 0D     ORA $0DEC
$8962: B0 D5        BCS $8939
$8964: F7          .byte $F7
$8965: 7B          .byte $7B
$8966: 40           RTI
$8967: 7D 5A B0     ADC $B05A,X
$896A: D3          .byte $D3
$896B: 80          .byte $80
$896C: BF          .byte $BF
$896D: A0 E2        LDY #E2
$896F: AE B0 D2     LDX $D2B0      ; -> $D2B0
$8972: 2B          .byte $2B
$8973: AB          .byte $AB
$8974: E2          .byte $E2
$8975: AA           TAX
$8976: D1 A1        CMP ($A1),Y
$8978: B0 D5        BCS $894F
$897A: 7E 07 AF     ROR $AF07,X
$897D: AC AF B0     LDY $B0AF      ; -> $B0AF
$8980: D5 F7        CMP $F7,X
$8982: 71 77        ADC ($77),Y
$8984: 17          .byte $17
$8985: E1 80        SBC ($80,X)
$8987: D5 CA        CMP $CA,X
$8989: 19 D3 DD     ORA $DDD3,Y
$898C: 3E B0 D1     ROL $D1B0,X
$898F: C2          .byte $C2
$8990: E2          .byte $E2
$8991: DB          .byte $DB
$8992: D2          .byte $D2
$8993: 5B          .byte $5B
$8994: 43          .byte $43
$8995: B0 D5        BCS $896C
$8997: D6 56        DEC $56,X
$8999: D0 DE        BNE $8979
$899B: 3E B0 D5     ROL $D5B0,X
$899E: ED EC 0D     SBC $0DEC
$89A1: FD 0B B0     SBC $B00B,X
$89A4: D5 4A        CMP $4A,X
$89A6: 56 48        LSR $48,X
$89A8: 5E 40 B0     LSR $B040,X
$89AB: D1 A0        CMP ($A0),Y
$89AD: E2          .byte $E2
$89AE: BF          .byte $BF
$89AF: D2          .byte $D2
$89B0: 80          .byte $80
$89B1: BF          .byte $BF
$89B2: B0 D1        BCS $8985
$89B4: AB          .byte $AB
$89B5: E2          .byte $E2
$89B6: BB          .byte $BB
$89B7: D2          .byte $D2
$89B8: 3B          .byte $3B
$89B9: BA           TSX
$89BA: B0 D5        BCS $8991
$89BC: AE DE DF     LDX $DFDE      ; -> $DFDE
$89BF: AF          .byte $AF
$89C0: 74          .byte $74
$89C1: B0 E2        BCS $89A5
$89C3: AD D3 6D     LDA $6DD3
$89C6: 0D E1 B0     ORA $B0E1      ; -> $B0E1
$89C9: 81 50        STA ($50,X)
$89CB: D3          .byte $D3
$89CC: E0 8F        CPX #8F
$89CE: 30 61        BMI $8A31
$89D0: D2          .byte $D2
$89D1: 1F          .byte $1F
$89D2: 71 50        ADC ($50),Y
$89D4: D3          .byte $D3
$89D5: F0 33        BEQ $8A0A
$89D7: D2          .byte $D2
$89D8: 61 D2        ADC ($D2,X)
$89DA: 07          .byte $07
$89DB: C6 50        DEC $50
$89DD: D3          .byte $D3
$89DE: 0F          .byte $0F
$89DF: F3          .byte $F3
$89E0: 1D 61 D2     ORA $D261,X
$89E3: F0 1C        BEQ $8A01
$89E5: E2          .byte $E2
$89E6: 2E D6 31     ROL $31D6
$89E9: 9E          .byte $9E
$89EA: E3          .byte $E3
$89EB: 1D 2E 30     ORA $302E,X
$89EE: E2          .byte $E2
$89EF: 60           RTS
$89F0: D0 70        BNE $8A62
$89F2: 1E 03 01     ASL $0103,X
$89F5: 60           RTS
$89F6: 71 D2        ADC ($D2),Y
$89F8: 12          .byte $12
$89F9: F2          .byte $F2
$89FA: 73          .byte $73
$89FB: B2          .byte $B2
$89FC: D2          .byte $D2
$89FD: 52          .byte $52
$89FE: D2          .byte $D2
$89FF: C6 06        DEC $06
$8A01: D3          .byte $D3
$8A02: 06 07        ASL $07
$8A04: 86 E3        STX $E3
$8A06: C6 E2        DEC $E2
$8A08: E5 D6        SBC $D6
$8A0A: 1B          .byte $1B
$8A0B: F7          .byte $F7
$8A0C: 1B          .byte $1B
$8A0D: ED E5 0D     SBC $0DE5
$8A10: E2          .byte $E2
$8A11: 0C          .byte $0C
$8A12: D3          .byte $D3
$8A13: 18           CLC
$8A14: F0 18        BEQ $8A2E
$8A16: E2          .byte $E2
$8A17: 0C          .byte $0C
$8A18: D0 1C        BNE $8A36
$8A1A: BF          .byte $BF
$8A1B: 00           BRK
$8A1C: 3E 3D 3C     ROL $3C3D,X
$8A1F: 21 2A        AND ($2A,X)
$8A21: 29 3F        AND #3F
$8A23: 00           BRK
$8A24: 7E 7C 7D     ROR $7D7C,X
$8A27: 62          .byte $62
$8A28: 61 D0        ADC ($D0,X)
$8A2A: 62          .byte $62
$8A2B: 37          .byte $37
$8A2C: 80          .byte $80
$8A2D: AA           TAX
$8A2E: 55 81        EOR $81,X
$8A30: 35 B5        AND $B5,X
$8A32: 36 07        ROL $07,X
$8A34: 00           BRK
$8A35: 54          .byte $54
$8A36: A9 41        LDA #41
$8A38: B1 31        LDA ($31),Y
$8A3A: D4          .byte $D4
$8A3B: B0 FB        BCS $8A38
$8A3D: 01 80        ORA ($80,X)
$8A3F: 21 DB        AND ($DB,X)
$8A41: 2A           ROL
$8A42: 13          .byte $13
$8A43: A9 F8        LDA #F8
$8A45: 00           BRK
$8A46: FE FF C1     INC $C1FF,X
$8A49: 90 A8        BCC $89F3
$8A4B: 90 30        BCC $8A7D
$8A4D: 49 D1        EOR #D1
$8A4F: FF          .byte $FF
$8A50: 31 32        AND ($32),Y
$8A52: 21 D4        AND ($D4,X)
$8A54: 2A           ROL
$8A55: 29 2C        AND #2C
$8A57: 20 39 D5     JSR $D539      ; -> $D539
$8A5A: 00           BRK
$8A5B: 61 62        ADC ($62,X)
$8A5D: 61 60        ADC ($60,X)
$8A5F: 34          .byte $34
$8A60: D9 00 B7     CMP $B700,Y
$8A63: 34          .byte $34
$8A64: 71 F5        ADC ($F5),Y
$8A66: EA           NOP
$8A67: D5 AA        CMP $AA,X
$8A69: 40           RTI
$8A6A: E2          .byte $E2
$8A6B: 30 D8        BMI $8A45
$8A6D: 71 F1        ADC ($F1),Y
$8A6F: E4 CA        CPX $CA
$8A71: 95 00        STA $00,X
$8A73: 10 08        BPL $8A7D
$8A75: E2          .byte $E2
$8A76: 04          .byte $04
$8A77: DE 80 40     DEC $4080,X
$8A7A: A0 41        LDY #41
$8A7C: 2A           ROL
$8A7D: D3          .byte $D3
$8A7E: E1 F1        SBC ($F1,X)
$8A80: F3          .byte $F3
$8A81: 7F          .byte $7F
$8A82: 3E 00 FF     ROL $FF00,X
$8A85: 7F          .byte $7F
$8A86: 39 D1 7F     AND $7FD1,Y
$8A89: 20 21 32     JSR $3221
$8A8C: 31 C0        AND ($C0),Y
$8A8E: D2          .byte $D2
$8A8F: FF          .byte $FF
$8A90: FC          .byte $FC
$8A91: 2B          .byte $2B
$8A92: C0 D4        CPY #D4
$8A94: FF          .byte $FF
$8A95: 61 6E        ADC ($6E,X)
$8A97: EE C0 D4     INC $D4C0      ; -> $D4C0
$8A9A: FF          .byte $FF
$8A9B: F8           SED
$8A9C: FD CD C0     SBC $C0CD,X
$8A9F: D2          .byte $D2
$8AA0: FF          .byte $FF
$8AA1: 71 E2        ADC ($E2),Y
$8AA3: AE C0 D4     LDX $D4C0      ; -> $D4C0
$8AA6: FF          .byte $FF
$8AA7: C7          .byte $C7
$8AA8: B7          .byte $B7
$8AA9: BF          .byte $BF
$8AAA: 80          .byte $80
$8AAB: D1 FC        CMP ($FC),Y
$8AAD: 20 D2 FB     JSR $FBD2      ; -> $FBD2
$8AB0: F8           SED
$8AB1: B0 D1        BCS $8A84
$8AB3: E1 E3        SBC ($E3,X)
$8AB5: 6E D1 E1     ROR $E1D1      ; -> $E1D1
$8AB8: B0 E4        BCS $8A9E
$8ABA: FD D1 F8     SBC $F8D1,X
$8ABD: B0 E4        BCS $8AA3
$8ABF: AE D1 71     LDX $71D1
$8AC2: B0 D1        BCS $8A95
$8AC4: CF          .byte $CF
$8AC5: 28           PLP
$8AC6: D2          .byte $D2
$8AC7: B7          .byte $B7
$8AC8: 8F          .byte $8F
$8AC9: 80          .byte $80
$8ACA: D3          .byte $D3
$8ACB: 80          .byte $80
$8ACC: BF          .byte $BF
$8ACD: A0 50        LDY #50
$8ACF: 32          .byte $32
$8AD0: 50 D3        BVC $8AA5
$8AD2: 01 FC        ORA ($FC,X)
$8AD4: 08           PHP
$8AD5: 50 D4        BVC $8AAB
$8AD7: 01 02        ORA ($02,X)
$8AD9: 06 A0        ASL $A0
$8ADB: E2          .byte $E2
$8ADC: A1 D1        LDA ($D1,X)
$8ADE: A0 E4        LDY #E4
$8AE0: A1 D1        LDA ($D1,X)
$8AE2: 8F          .byte $8F
$8AE3: E3          .byte $E3
$8AE4: 8E E3 8C     STX $8CE3      ; -> $8CE3
$8AE7: D2          .byte $D2
$8AE8: 80          .byte $80
$8AE9: 08           PHP
$8AEA: E2          .byte $E2
$8AEB: 48           PHA
$8AEC: D3          .byte $D3
$8AED: 00           BRK
$8AEE: FF          .byte $FF
$8AEF: 00           BRK
$8AF0: 24 D1        BIT $D1
$8AF2: E6 E2        INC $E2
$8AF4: A6 31        LDX $31
$8AF6: D2          .byte $D2
$8AF7: 7F          .byte $7F
$8AF8: 7E 30 D3     ROR $D330,X
$8AFB: 01 FC        ORA ($FC,X)
$8AFD: 00           BRK
$8AFE: E2          .byte $E2
$8AFF: E8           INX
$8B00: 30 D6        BMI $8AD8
$8B02: 01 02        ORA ($02,X)
$8B04: 06 E6        ASL $E6
$8B06: A6 BD        LDX $BD
$8B08: E2          .byte $E2
$8B09: 81 E2        STA ($E2,X)
$8B0B: 7D DB 65     ADC $65DB,X
$8B0E: 01 00        ORA ($00,X)
$8B10: 80          .byte $80
$8B11: BC 80 00     LDY $0080,X
$8B14: 18           CLC
$8B15: 00           BRK
$8B16: 7C          .byte $7C
$8B17: 01 54        ORA ($54,X)
$8B19: D3          .byte $D3
$8B1A: 00           BRK
$8B1B: FF          .byte $FF
$8B1C: 00           BRK
$8B1D: 2A           ROL
$8B1E: 34          .byte $34
$8B1F: 21 D1        AND ($D1,X)
$8B21: FF          .byte $FF
$8B22: E5 E8        SBC $E8
$8B24: D4          .byte $D4
$8B25: 08           PHP
$8B26: F8           SED
$8B27: 01 A6        ORA ($A6,X)
$8B29: E4 E6        CPX $E6
$8B2B: 2F          .byte $2F
$8B2C: D9 FD E0     CMP $E0FD,Y
$8B2F: E1 81        SBC ($81,X)
$8B31: 01 7D        ORA ($7D,X)
$8B33: 78           SEI
$8B34: 80          .byte $80
$8B35: FC          .byte $FC
$8B36: E2          .byte $E2
$8B37: EC D2 8C     CPX $8CD2      ; -> $8CD2
$8B3A: 6C 21 D3     JMP $D321      ; -> $D321
$8B3D: 83          .byte $83
$8B3E: FC          .byte $FC
$8B3F: 00           BRK
$8B40: 30 D1        BMI $8B13
$8B42: 3F          .byte $3F
$8B43: 61 D1        ADC ($D1,X)
$8B45: C0 21        CPY #21
$8B47: D1 FF        CMP ($FF),Y
$8B49: 21 D4        AND ($D4,X)
$8B4B: FE FA 02     INC $02FA,X
$8B4E: F8           SED
$8B4F: 21 D1        AND ($D1,X)
$8B51: 01 31        ORA ($31,X)
$8B53: D5 A8        CMP $A8,X
$8B55: 00           BRK
$8B56: 02          .byte $02
$8B57: FE 01 C0     INC $C001,X
$8B5A: D1 00        CMP ($00),Y
$8B5C: 2A           ROL
$8B5D: D1 24        CMP ($24),Y
$8B5F: C0 38        CPY #38
$8B61: D1 F0        CMP ($F0),Y
$8B63: C0 D4        CPY #D4
$8B65: FB          .byte $FB
$8B66: F5 EE        SBC $EE,X
$8B68: 97          .byte $97
$8B69: C0 D4        CPY #D4
$8B6B: 84 B5        STY $B5
$8B6D: 8C 35 C0     STY $C035      ; -> $C035
$8B70: D4          .byte $D4
$8B71: 03          .byte $03
$8B72: FB          .byte $FB
$8B73: 03          .byte $03
$8B74: DF          .byte $DF
$8B75: 80          .byte $80
$8B76: D2          .byte $D2
$8B77: 5A          .byte $5A
$8B78: 24 3A        BIT $3A
$8B7A: D1 7C        CMP ($7C),Y
$8B7C: A0 58        LDY #58
$8B7E: D1 80        CMP ($80),Y
$8B80: A0 D6        LDY #D6
$8B82: FB          .byte $FB
$8B83: E0 FB        CPX #FB
$8B85: E7          .byte $E7
$8B86: F7          .byte $F7
$8B87: 79 A0 D2     ADC $D2A0,Y
$8B8A: B4 8D        LDY $8D,X
$8B8C: E3          .byte $E3
$8B8D: BA           TSX
$8B8E: D1 B6        CMP ($B6),Y
$8B90: A0 D3        LDY #D3
$8B92: 03          .byte $03
$8B93: DF          .byte $DF
$8B94: 03          .byte $03
$8B95: 2B          .byte $2B
$8B96: D1 03        CMP ($03),Y
$8B98: 50 D5        BVC $8B6F
$8B9A: FE C1 83     INC $83C1,X
$8B9D: 87          .byte $87
$8B9E: 8E 30 D0     STX $D030      ; -> $D030
$8BA1: FE C0 B8     INC $B8C0,X
$8BA4: B0 A0        BCS $8B46
$8BA6: CF          .byte $CF
$8BA7: B7          .byte $B7
$8BA8: 7B          .byte $7B
$8BA9: ED DA B7     SBC $B7DA      ; -> $B7DA
$8BAC: 6D DB CF     ADC $CFDB      ; -> $CFDB
$8BAF: 87          .byte $87
$8BB0: 03          .byte $03
$8BB1: D1 01        CMP ($01),Y
$8BB3: 41 40        EOR ($40,X)
$8BB5: D4          .byte $D4
$8BB6: 07          .byte $07
$8BB7: 03          .byte $03
$8BB8: 83          .byte $83
$8BB9: C3          .byte $C3
$8BBA: 40           RTI
$8BBB: D5 07        CMP $07,X
$8BBD: 7B          .byte $7B
$8BBE: 3B          .byte $3B
$8BBF: 1B          .byte $1B
$8BC0: 80          .byte $80
$8BC1: 21 D2        AND ($D2,X)
$8BC3: 7F          .byte $7F
$8BC4: 60           RTS
$8BC5: 3C          .byte $3C
$8BC6: D2          .byte $D2
$8BC7: 80          .byte $80
$8BC8: 7F          .byte $7F
$8BC9: 21 D1        AND ($D1,X)
$8BCB: 1F          .byte $1F
$8BCC: E3          .byte $E3
$8BCD: 9F          .byte $9F
$8BCE: 31 D1        AND ($D1),Y
$8BD0: FF          .byte $FF
$8BD1: 51 D1        EOR ($D1),Y
$8BD3: FF          .byte $FF
$8BD4: 21 40        AND ($40,X)
$8BD6: DC 23 13     CPY $1323,X
$8BD9: 1B          .byte $1B
$8BDA: 95 0E        STA $0E,X
$8BDC: 0A           ASL
$8BDD: 0D 01 0B     ORA $0B01
$8BE0: C3          .byte $C3
$8BE1: 43          .byte $43
$8BE2: 41 26        EOR ($26,X)
$8BE4: D2          .byte $D2
$8BE5: E1 F1        SBC ($F1,X)
$8BE7: 4C E3 D0     JMP $D0E3      ; -> $D0E3
$8BEA: D1 C0        CMP ($C0),Y
$8BEC: E4 9F        CPX $9F
$8BEE: E3          .byte $E3
$8BEF: CF          .byte $CF
$8BF0: D1 C0        CMP ($C0),Y
$8BF2: 81 70        STA ($70,X)
$8BF4: D1 00        CMP ($00),Y
$8BF6: 53          .byte $53
$8BF7: 2E D1 07     ROL $07D1
$8BFA: E2          .byte $E2
$8BFB: F5 D1        SBC $D1,X
$8BFD: F1 E2        SBC ($E2),Y
$8BFF: F9 2B D1     SBC $D12B,Y
$8C02: 07          .byte $07
$8C03: B0 D3        BCS $8BD8
$8C05: 7E FF 10     ROR $10FF,X
$8C08: E2          .byte $E2
$8C09: DD C0 D4     CMP $D4C0,X
$8C0C: 7F          .byte $7F
$8C0D: 07          .byte $07
$8C0E: DC BF B0     CPY $B0BF,X
$8C11: E2          .byte $E2
$8C12: 7B          .byte $7B
$8C13: D3          .byte $D3
$8C14: 6A           ROR
$8C15: 31 60        AND ($60),Y
$8C17: 80          .byte $80
$8C18: D5 DE        CMP $DE,X
$8C1A: 5E DF DC     LSR $DCDF,X
$8C1D: 33          .byte $33
$8C1E: B0 D5        BCS $8BF5
$8C20: BE 7E 7D     LDX $7D7E,Y
$8C23: 9F          .byte $9F
$8C24: E7          .byte $E7
$8C25: B0 D2        BCS $8BF9
$8C27: 3E 60 2A     ROL $2A60,X
$8C2A: D1 60        CMP ($60),Y
$8C2C: 40           RTI
$8C2D: 81 80        STA ($80,X)
$8C2F: D2          .byte $D2
$8C30: 00           BRK
$8C31: FF          .byte $FF
$8C32: 42          .byte $42
$8C33: DC 90 00     CPY $0090,X
$8C36: FF          .byte $FF
$8C37: 00           BRK
$8C38: 7F          .byte $7F
$8C39: 6F          .byte $6F
$8C3A: 6A           ROR
$8C3B: 78           SEI
$8C3C: 7F          .byte $7F
$8C3D: FF          .byte $FF
$8C3E: 00           BRK
$8C3F: FF          .byte $FF
$8C40: 21 DE        AND ($DE,X)
$8C42: 09 19        ORA #19
$8C44: 10 00        BPL $8C46
$8C46: FF          .byte $FF
$8C47: 00           BRK
$8C48: F0 C0        BEQ $8C0A
$8C4A: 08           PHP
$8C4B: 18           CLC
$8C4C: 90 FF        BCC $8C4D
$8C4E: 00           BRK
$8C4F: FF          .byte $FF
$8C50: 31 22        AND ($22),Y
$8C52: D5 00        CMP $00,X
$8C54: FF          .byte $FF
$8C55: 00           BRK
$8C56: 7F          .byte $7F
$8C57: 38           SEC
$8C58: E3          .byte $E3
$8C59: 1E D3 FF     ASL $FFD3,X
$8C5C: 00           BRK
$8C5D: FF          .byte $FF
$8C5E: 61 D4        ADC ($D4,X)
$8C60: FF          .byte $FF
$8C61: 00           BRK
$8C62: F9 00 E3     SBC $E300,Y
$8C65: 67          .byte $67
$8C66: D3          .byte $D3
$8C67: FF          .byte $FF
$8C68: 00           BRK
$8C69: FF          .byte $FF
$8C6A: 61 D2        ADC ($D2,X)
$8C6C: FF          .byte $FF
$8C6D: 00           BRK
$8C6E: E2          .byte $E2
$8C6F: E7          .byte $E7
$8C70: D6 82        DEC $82,X
$8C72: CA           DEX
$8C73: C8           INY
$8C74: FF          .byte $FF
$8C75: 00           BRK
$8C76: FE 61 D2     INC $D261,X
$8C79: FF          .byte $FF
$8C7A: 00           BRK
$8C7B: E2          .byte $E2
$8C7C: 3E D3 4E     ROL $4ED3,X
$8C7F: E6 06        INC $06
$8C81: 81 80        STA ($80,X)
$8C83: D2          .byte $D2
$8C84: 95 87        STA $87,X
$8C86: 32          .byte $32
$8C87: D3          .byte $D3
$8C88: 90 95        BCC $8C1F
$8C8A: 80          .byte $80
$8C8B: 24 DA        BIT $DA
$8C8D: 6F          .byte $6F
$8C8E: 6A           ROR
$8C8F: 78           SEI
$8C90: 6F          .byte $6F
$8C91: 6A           ROR
$8C92: 00           BRK
$8C93: 80          .byte $80
$8C94: 89          .byte $89
$8C95: 19 10 21     ORA $2110,Y
$8C98: D3          .byte $D3
$8C99: 80          .byte $80
$8C9A: 00           BRK
$8C9B: 80          .byte $80
$8C9C: E2          .byte $E2
$8C9D: 81 21        STA ($21,X)
$8C9F: D2          .byte $D2
$8CA0: 86 1F        STX $1F
$8CA2: 31 22        AND ($22),Y
$8CA4: 41 D2        EOR ($D2,X)
$8CA6: 10 1E        BPL $8CC6
$8CA8: E2          .byte $E2
$8CA9: 9E          .byte $9E
$8CAA: D3          .byte $D3
$8CAB: 1C          .byte $1C
$8CAC: 11 FF        ORA ($FF),Y
$8CAE: A1 E3        LDA ($E3,X)
$8CB0: 67          .byte $67
$8CB1: E2          .byte $E2
$8CB2: E7          .byte $E7
$8CB3: D1 FF        CMP ($FF),Y
$8CB5: 91 D7        STA ($D7),Y
$8CB7: 93          .byte $93
$8CB8: 96 C6        STX $C6,Y
$8CBA: E2          .byte $E2
$8CBB: C8           INY
$8CBC: 9E          .byte $9E
$8CBD: FF          .byte $FF
$8CBE: 91 D2        STA ($D2),Y
$8CC0: FE 06 E2     INC $E206,X
$8CC3: 66 D4        ROR $D4
$8CC5: 06 66        ASL $66
$8CC7: FE 00 00     INC $0000,X
$8CCA: 00           BRK
$8CCB: 00           BRK
$8CCC: 00           BRK
$8CCD: 00           BRK
$8CCE: 00           BRK
$8CCF: 00           BRK
$8CD0: 00           BRK
$8CD1: 00           BRK
$8CD2: 00           BRK
$8CD3: 00           BRK
$8CD4: 00           BRK
$8CD5: 00           BRK
$8CD6: 00           BRK
$8CD7: 00           BRK
$8CD8: 00           BRK
$8CD9: 00           BRK
$8CDA: 44          .byte $44
$8CDB: 51 00        EOR ($00),Y
$8CDD: 00           BRK
$8CDE: 00           BRK
$8CDF: 00           BRK
$8CE0: 00           BRK
$8CE1: 00           BRK
$8CE2: 00           BRK
$8CE3: 00           BRK
$8CE4: 00           BRK
$8CE5: 00           BRK
$8CE6: 00           BRK
$8CE7: 00           BRK
$8CE8: 00           BRK
$8CE9: 00           BRK
$8CEA: 00           BRK
$8CEB: 00           BRK
$8CEC: 00           BRK
$8CED: 00           BRK
$8CEE: 00           BRK
$8CEF: 00           BRK
$8CF0: 00           BRK
$8CF1: 00           BRK
$8CF2: 88           DEY
$8CF3: 22          .byte $22
$8CF4: 00           BRK
$8CF5: 00           BRK
$8CF6: 00           BRK
$8CF7: 00           BRK
$8CF8: 00           BRK
$8CF9: 00           BRK
$8CFA: 00           BRK
$8CFB: 00           BRK
$8CFC: 00           BRK
$8CFD: 00           BRK
$8CFE: 00           BRK
$8CFF: 00           BRK
$8D00: 00           BRK
$8D01: 00           BRK
$8D02: 80          .byte $80
$8D03: E0 10        CPX #10
$8D05: 00           BRK
$8D06: F0 C0        BEQ $8CC8
$8D08: 60           RTS
$8D09: 40           RTI
$8D0A: 00           BRK
$8D0B: 62          .byte $62
$8D0C: 69 25        ADC #25
$8D0E: 13          .byte $13
$8D0F: 14          .byte $14
$8D10: 1C          .byte $1C
$8D11: 1D 01 02     ORA $0201,X
$8D14: 03          .byte $03
$8D15: 04          .byte $04
$8D16: 05 06        ORA $06
$8D18: 07          .byte $07
$8D19: 08           PHP
$8D1A: C0 C0        CPY #C0
$8D1C: C0 C0        CPY #C0
$8D1E: C0 C0        CPY #C0
$8D20: C0 C0        CPY #C0
$8D22: 30 F3        BMI $8D17
$8D24: 01 50        ORA ($50,X)
$8D26: F3          .byte $F3
$8D27: 04          .byte $04
$8D28: C0 90        CPY #90
$8D2A: F3          .byte $F3
$8D2B: 07          .byte $07
$8D2C: 50 F3        BVC $8D21
$8D2E: 0A           ASL
$8D2F: C0 90        CPY #90
$8D31: F3          .byte $F3
$8D32: 0D 50 F3     ORA $F350      ; -> $F350
$8D35: 10 C0        BPL $8CF7
$8D37: 80          .byte $80
$8D38: F5 13        SBC $13,X
$8D3A: 40           RTI
$8D3B: F4          .byte $F4
$8D3C: 18           CLC
$8D3D: C0 70        CPY #70
$8D3F: F5 1C        SBC $1C,X
$8D41: 40           RTI
$8D42: F4          .byte $F4
$8D43: 21 C0        AND ($C0,X)
$8D45: 70 F4        BVS $8D3B
$8D47: 25 C0        AND $C0
$8D49: C0 40        CPY #40
$8D4B: D1 25        CMP ($25),Y
$8D4D: F3          .byte $F3
$8D4E: 29 C0        AND #C0
$8D50: C0 40        CPY #40
$8D52: D1 25        CMP ($25),Y
$8D54: F4          .byte $F4
$8D55: 2C D1 25     BIT $25D1
$8D58: C0 C0        CPY #C0
$8D5A: 20 D1 25     JSR $25D1
$8D5D: F4          .byte $F4
$8D5E: 30 D1        BMI $8D31
$8D60: 25 C0        AND $C0
$8D62: C0 20        CPY #20
$8D64: F5 34        SBC $34,X
$8D66: C0 C0        CPY #C0
$8D68: 30 F5        BMI $8D5F
$8D6A: 39 C0 C0     AND $C0C0,Y
$8D6D: 40           RTI
$8D6E: D2          .byte $D2
$8D6F: 3E 3F C0     ROL $C03F,X
$8D72: C0 60        CPY #60
$8D74: F3          .byte $F3
$8D75: 40           RTI
$8D76: C0 C0        CPY #C0
$8D78: 50 F3        BVC $8D6D
$8D7A: 43          .byte $43
$8D7B: C0 C0        CPY #C0
$8D7D: 50 F3        BVC $8D72
$8D7F: 46 C0        LSR $C0
$8D81: C0 40        CPY #40
$8D83: F5 49        SBC $49,X
$8D85: C0 C0        CPY #C0
$8D87: 30 F5        BMI $8D7E
$8D89: 4E C0 C0     LSR $C0C0      ; -> $C0C0
$8D8C: C0 C0        CPY #C0
$8D8E: C0 F3        CPY #F3
$8D90: 53          .byte $53
$8D91: C0 C0        CPY #C0
$8D93: 50 F3        BVC $8D88
$8D95: 56 C0        LSR $C0,X
$8D97: C0 50        CPY #50
$8D99: F3          .byte $F3
$8D9A: 59 C0 C0     EOR $C0C0,Y
$8D9D: 40           RTI
$8D9E: D2          .byte $D2
$8D9F: 13          .byte $13
$8DA0: 14          .byte $14
$8DA1: F3          .byte $F3
$8DA2: 5C          .byte $5C
$8DA3: C0 C0        CPY #C0
$8DA5: 30 D2        BMI $8D79
$8DA7: 1C          .byte $1C
$8DA8: 1D F3 5F     ORA $5FF3,X
$8DAB: C0 C0        CPY #C0
$8DAD: C0 C0        CPY #C0
$8DAF: C0 C0        CPY #C0
$8DB1: C0 50        CPY #50
$8DB3: F7          .byte $F7
$8DB4: 62          .byte $62
$8DB5: C1 C1        CMP ($C1,X)
$8DB7: D1 62        CMP ($62),Y
$8DB9: F7          .byte $F7
$8DBA: 69 C2        ADC #C2
$8DBC: C2          .byte $C2
$8DBD: 12          .byte $12
$8DBE: 00           BRK
$8DBF: 0F          .byte $0F
$8DC0: 30 10        BMI $8DD2
$8DC2: 1C          .byte $1C
$8DC3: 0F          .byte $0F
$8DC4: 1C          .byte $1C
$8DC5: 38           SEC
$8DC6: 16 0F        ASL $0F,X
$8DC8: 30 38        BMI $8E02
$8DCA: 1C          .byte $1C
$8DCB: 0F          .byte $0F
$8DCC: 30 11        BMI $8DDF
$8DCE: 02          .byte $02
$8DCF: A9 40        LDA #40
$8DD1: 8D 00 01     STA $0100
$8DD4: A5 C0        LDA $C0
$8DD6: 85 C1        STA $C1
$8DD8: A9 F6        LDA #F6
$8DDA: 85 C2        STA $C2
$8DDC: A9 8D        LDA #8D
$8DDE: 85 C3        STA $C3
$8DE0: A9 00        LDA #00
$8DE2: 8D 0F 01     STA $010F
$8DE5: 8D 07 01     STA $0107
$8DE8: A9 10        LDA #10
$8DEA: 8D 0E 01     STA $010E
$8DED: A9 3F        LDA #3F
$8DEF: 8D 06 01     STA $0106
$8DF2: 20 21 06     JSR $0621
$8DF5: 60           RTS
$8DF6: 0F          .byte $0F
$8DF7: 30 10        BMI $8E09
$8DF9: 1C          .byte $1C
$8DFA: 0F          .byte $0F
$8DFB: 1C          .byte $1C
$8DFC: 38           SEC
$8DFD: 16 0F        ASL $0F,X
$8DFF: 30 38        BMI $8E39
$8E01: 1C          .byte $1C
$8E02: 0F          .byte $0F
$8E03: 30 11        BMI $8E16
$8E05: 02          .byte $02
$8E06: 20 D6 A7     JSR $A7D6      ; -> $A7D6
$8E09: 20 B1 80     JSR $80B1      ; -> $80B1
$8E0C: A9 51        LDA #51
$8E0E: 8D 00 01     STA $0100
$8E11: A9 03        LDA #03
$8E13: 8D 01 01     STA $0101
$8E16: 20 21 06     JSR $0621
$8E19: A5 E1        LDA $E1
$8E1B: D0 03        BNE $8E20
$8E1D: 4C 72 8E     JMP $8E72      ; -> $8E72
$8E20: C9 0D        CMP #0D
$8E22: D0 03        BNE $8E27
$8E24: 4C FA 8E     JMP $8EFA      ; -> $8EFA
$8E27: C9 84        CMP #84
$8E29: D0 09        BNE $8E34
$8E2B: A5 04        LDA $04
$8E2D: F0 DD        BEQ $8E0C
$8E2F: C6 04        DEC $04
$8E31: 4C 62 8E     JMP $8E62      ; -> $8E62
$8E34: C9 86        CMP #86
$8E36: D0 0B        BNE $8E43
$8E38: A5 04        LDA $04
$8E3A: C9 04        CMP #04
$8E3C: F0 CE        BEQ $8E0C
$8E3E: E6 04        INC $04
$8E40: 4C 62 8E     JMP $8E62      ; -> $8E62
$8E43: C9 88        CMP #88
$8E45: D0 0D        BNE $8E54
$8E47: A5 04        LDA $04
$8E49: C9 03        CMP #03
$8E4B: 90 BF        BCC $8E0C
$8E4D: E9 03        SBC #03
$8E4F: 85 04        STA $04
$8E51: 4C 62 8E     JMP $8E62      ; -> $8E62
$8E54: C9 82        CMP #82
$8E56: D0 10        BNE $8E68
$8E58: A5 04        LDA $04
$8E5A: C9 03        CMP #03
$8E5C: B0 AE        BCS $8E0C
$8E5E: 69 03        ADC #03
$8E60: 85 04        STA $04
$8E62: 20 BD AB     JSR $ABBD      ; -> $ABBD
$8E65: 4C 0C 8E     JMP $8E0C      ; -> $8E0C
$8E68: C9 1B        CMP #1B
$8E6A: D0 06        BNE $8E72
$8E6C: 20 79 B1     JSR $B179      ; -> $B179
$8E6F: 4C E6 82     JMP $82E6      ; -> $82E6
$8E72: 20 EC 80     JSR $80EC      ; -> $80EC
$8E75: AD 44 05     LDA $0544
$8E78: F0 92        BEQ $8E0C
$8E7A: AD 3A 05     LDA $053A
$8E7D: C9 50        CMP #50
$8E7F: 90 8B        BCC $8E0C
$8E81: C9 60        CMP #60
$8E83: B0 0E        BCS $8E93
$8E85: AD 39 05     LDA $0539
$8E88: C9 DE        CMP #DE
$8E8A: 90 80        BCC $8E0C
$8E8C: C9 EB        CMP #EB
$8E8E: B0 61        BCS $8EF1
$8E90: 4C 6C 8E     JMP $8E6C      ; -> $8E6C
$8E93: C9 78        CMP #78
$8E95: 90 5A        BCC $8EF1
$8E97: C9 A8        CMP #A8
$8E99: 90 07        BCC $8EA2
$8E9B: C9 D8        CMP #D8
$8E9D: 90 09        BCC $8EA8
$8E9F: 4C 0C 8E     JMP $8E0C      ; -> $8E0C
$8EA2: A9 00        LDA #00
$8EA4: 85 05        STA $05
$8EA6: F0 04        BEQ $8EAC
$8EA8: A9 03        LDA #03
$8EAA: 85 05        STA $05
$8EAC: AD 39 05     LDA $0539
$8EAF: C9 60        CMP #60
$8EB1: 90 3E        BCC $8EF1
$8EB3: C9 80        CMP #80
$8EB5: B0 07        BCS $8EBE
$8EB7: A9 00        LDA #00
$8EB9: 85 04        STA $04
$8EBB: 4C E2 8E     JMP $8EE2      ; -> $8EE2
$8EBE: C9 90        CMP #90
$8EC0: 90 2F        BCC $8EF1
$8EC2: C9 B0        CMP #B0
$8EC4: B0 07        BCS $8ECD
$8EC6: A9 01        LDA #01
$8EC8: 85 04        STA $04
$8ECA: 4C E2 8E     JMP $8EE2      ; -> $8EE2
$8ECD: C9 C0        CMP #C0
$8ECF: 90 20        BCC $8EF1
$8ED1: C9 E0        CMP #E0
$8ED3: B0 1C        BCS $8EF1
$8ED5: A5 05        LDA $05
$8ED7: C9 03        CMP #03
$8ED9: 90 03        BCC $8EDE
$8EDB: 4C 0C 8E     JMP $8E0C      ; -> $8E0C
$8EDE: A9 02        LDA #02
$8EE0: 85 04        STA $04
$8EE2: A5 04        LDA $04
$8EE4: 18           CLC
$8EE5: 65 05        ADC $05
$8EE7: 85 04        STA $04
$8EE9: 20 BD AB     JSR $ABBD      ; -> $ABBD
$8EEC: AD 48 05     LDA $0548
$8EEF: D0 09        BNE $8EFA
$8EF1: 4C 0C 8E     JMP $8E0C      ; -> $8E0C
$8EF4: 4C 78 90     JMP $9078      ; -> $9078
$8EF7: 4C B7 90     JMP $90B7      ; -> $90B7
$8EFA: A5 04        LDA $04
$8EFC: F0 F6        BEQ $8EF4
$8EFE: C9 04        CMP #04
$8F00: F0 F5        BEQ $8EF7
$8F02: 20 0F 80     JSR $800F      ; -> $800F
$8F05: A9 78        LDA #78
$8F07: 85 CD        STA $CD
$8F09: 20 07 C2     JSR $C207      ; -> $C207
$8F0C: A5 04        LDA $04
$8F0E: 18           CLC
$8F0F: 69 02        ADC #02
$8F11: 85 1F        STA $1F
$8F13: C9 03        CMP #03
$8F15: F0 08        BEQ $8F1F
$8F17: C9 04        CMP #04
$8F19: F0 0E        BEQ $8F29
$8F1B: C9 05        CMP #05
$8F1D: F0 14        BEQ $8F33
$8F1F: 20 09 B2     JSR $B209      ; -> $B209
$8F22: A9 07        LDA #07
$8F24: 85 06        STA $06
$8F26: 4C 3A 8F     JMP $8F3A      ; -> $8F3A
$8F29: 20 1E B2     JSR $B21E      ; -> $B21E
$8F2C: A9 07        LDA #07
$8F2E: 85 06        STA $06
$8F30: 4C 3A 8F     JMP $8F3A      ; -> $8F3A
$8F33: 20 33 B2     JSR $B233      ; -> $B233
$8F36: A9 06        LDA #06
$8F38: 85 06        STA $06
$8F3A: A9 18        LDA #18
$8F3C: 8D 00 01     STA $0100
$8F3F: 20 21 06     JSR $0621
$8F42: 20 18 80     JSR $8018      ; -> $8018
$8F45: A9 5A        LDA #5A
$8F47: 85 CD        STA $CD
$8F49: 20 19 C4     JSR $C419      ; -> $C419
$8F4C: A5 04        LDA $04
$8F4E: 85 1F        STA $1F
$8F50: C6 1F        DEC $1F
$8F52: 4C 54 92     JMP $9254      ; -> $9254
$8F55: 20 61 AC     JSR $AC61      ; -> $AC61
$8F58: A9 00        LDA #00
$8F5A: 85 04        STA $04
$8F5C: A9 51        LDA #51
$8F5E: 8D 00 01     STA $0100
$8F61: A9 03        LDA #03
$8F63: 8D 01 01     STA $0101
$8F66: 20 21 06     JSR $0621
$8F69: A5 E1        LDA $E1
$8F6B: F0 10        BEQ $8F7D
$8F6D: C9 0D        CMP #0D
$8F6F: F0 5E        BEQ $8FCF
$8F71: C9 84        CMP #84
$8F73: F0 67        BEQ $8FDC
$8F75: C9 86        CMP #86
$8F77: F0 6F        BEQ $8FE8
$8F79: C9 1B        CMP #1B
$8F7B: F0 59        BEQ $8FD6
$8F7D: 20 EC 80     JSR $80EC      ; -> $80EC
$8F80: AD 44 05     LDA $0544
$8F83: F0 D7        BEQ $8F5C
$8F85: AD 3A 05     LDA $053A
$8F88: C9 50        CMP #50
$8F8A: 90 D0        BCC $8F5C
$8F8C: C9 60        CMP #60
$8F8E: B0 0E        BCS $8F9E
$8F90: AD 39 05     LDA $0539
$8F93: C9 DE        CMP #DE
$8F95: 90 C5        BCC $8F5C
$8F97: C9 EB        CMP #EB
$8F99: B0 C1        BCS $8F5C
$8F9B: 4C D6 8F     JMP $8FD6      ; -> $8FD6
$8F9E: C9 70        CMP #70
$8FA0: 90 BA        BCC $8F5C
$8FA2: C9 A0        CMP #A0
$8FA4: B0 B6        BCS $8F5C
$8FA6: AD 39 05     LDA $0539
$8FA9: C9 70        CMP #70
$8FAB: 90 AF        BCC $8F5C
$8FAD: C9 90        CMP #90
$8FAF: B0 07        BCS $8FB8
$8FB1: A9 00        LDA #00
$8FB3: 85 04        STA $04
$8FB5: 4C C4 8F     JMP $8FC4      ; -> $8FC4
$8FB8: C9 B0        CMP #B0
$8FBA: 90 A0        BCC $8F5C
$8FBC: C9 D0        CMP #D0
$8FBE: B0 9C        BCS $8F5C
$8FC0: A9 01        LDA #01
$8FC2: 85 04        STA $04
$8FC4: 20 38 B1     JSR $B138      ; -> $B138
$8FC7: AD 48 05     LDA $0548
$8FCA: F0 90        BEQ $8F5C
$8FCC: 4C CF 8F     JMP $8FCF      ; -> $8FCF
$8FCF: A5 04        LDA $04
$8FD1: F0 21        BEQ $8FF4
$8FD3: 4C 1F EE     JMP $EE1F      ; -> $EE1F
$8FD6: 20 79 B1     JSR $B179      ; -> $B179
$8FD9: 4C E6 82     JMP $82E6      ; -> $82E6
$8FDC: A5 04        LDA $04
$8FDE: F0 11        BEQ $8FF1
$8FE0: C6 04        DEC $04
$8FE2: 20 38 B1     JSR $B138      ; -> $B138
$8FE5: 4C 5C 8F     JMP $8F5C      ; -> $8F5C
$8FE8: A5 04        LDA $04
$8FEA: D0 05        BNE $8FF1
$8FEC: E6 04        INC $04
$8FEE: 20 38 B1     JSR $B138      ; -> $B138
$8FF1: 4C 5C 8F     JMP $8F5C      ; -> $8F5C
$8FF4: 20 79 B1     JSR $B179      ; -> $B179
$8FF7: 4C AE E6     JMP $E6AE      ; -> $E6AE
$8FFA: 20 94 A4     JSR $A494      ; -> $A494
$8FFD: 20 75 AC     JSR $AC75      ; -> $AC75
$9000: A9 1B        LDA #1B
$9002: 85 C2        STA $C2
$9004: A9 90        LDA #90
$9006: 85 C3        STA $C3
$9008: A9 23        LDA #23
$900A: 85 C5        STA $C5
$900C: A9 90        LDA #90
$900E: 85 C6        STA $C6
$9010: A9 30        LDA #30
$9012: 85 CF        STA $CF
$9014: A9 90        LDA #90
$9016: 85 D0        STA $D0
$9018: 4C F6 90     JMP $90F6      ; -> $90F6
$901B: CD F8 C9     CMP $C9F8      ; -> $C9F8
$901E: CF          .byte $CF
$901F: C1 DA        CMP ($DA,X)
$9021: BE D3 CE     LDX $CED3,Y
$9024: B4 BD        LDY $BD,X
$9026: D3          .byte $D3
$9027: CD F8 C2     CMP $C2F8      ; -> $C2F8
$902A: E7          .byte $E7
$902B: C9 E8        CMP #E8
$902D: B1 B8        LDA ($B8),Y
$902F: 2C CE DE     BIT $DECE      ; -> $DECE
$9032: B7          .byte $B7
$9033: A8           TAY
$9034: C1 AC        CMP ($AC,X)
$9036: BD D3 2E     LDA $2ED3,X
$9039: 20 94 A4     JSR $A494      ; -> $A494
$903C: 20 75 AC     JSR $AC75      ; -> $AC75
$903F: A9 5A        LDA #5A
$9041: 85 C2        STA $C2
$9043: A9 90        LDA #90
$9045: 85 C3        STA $C3
$9047: A9 62        LDA #62
$9049: 85 C5        STA $C5
$904B: A9 90        LDA #90
$904D: 85 C6        STA $C6
$904F: A9 6F        LDA #6F
$9051: 85 CF        STA $CF
$9053: A9 90        LDA #90
$9055: 85 D0        STA $D0
$9057: 4C F6 90     JMP $90F6      ; -> $90F6
$905A: BB          .byte $BB
$905B: D8           CLD
$905C: CA           DEX
$905D: D5 D5        CMP $D5,X
$905F: BE 20 20     LDX $2020,Y
$9062: BB          .byte $BB
$9063: D8           CLD
$9064: CA           DEX
$9065: D5 D5        CMP $D5,X
$9067: BE D2 D1     LDX $D1D2,Y
$906A: C7          .byte $C7
$906B: E5 BF        SBC $BF
$906D: D5 2C        CMP $2C,X
$906F: C3          .byte $C3
$9070: BB          .byte $BB
$9071: D3          .byte $D3
$9072: D0 C4        BNE $9038
$9074: DA          .byte $DA
$9075: C8           INY
$9076: DD 2E 20     CMP $202E,X
$9079: 94 A4        STY $A4,X
$907B: 20 75 AC     JSR $AC75      ; -> $AC75
$907E: A9 99        LDA #99
$9080: 85 C2        STA $C2
$9082: A9 90        LDA #90
$9084: 85 C3        STA $C3
$9086: A9 A1        LDA #A1
$9088: 85 C5        STA $C5
$908A: A9 90        LDA #90
$908C: 85 C6        STA $C6
$908E: A9 AE        LDA #AE
$9090: 85 CF        STA $CF
$9092: A9 90        LDA #90
$9094: 85 D0        STA $D0
$9096: 4C F6 90     JMP $90F6      ; -> $90F6
$9099: 28           PLP
$909A: 41 3A        EOR ($3A,X)
$909C: 29 20        AND #20
$909E: 20 20 20     JSR $2020
$90A1: CF          .byte $CF
$90A2: B5 CD        LDA $CD,X
$90A4: B3          .byte $B3
$90A5: CE B4 BD     DEC $BDB4      ; -> $BDB4
$90A8: D3          .byte $D3
$90A9: C8           INY
$90AA: ED C7 FD     SBC $FDC7      ; -> $FDC7
$90AD: 2C CE DE     BIT $DECE      ; -> $DECE
$90B0: B7          .byte $B7
$90B1: A8           TAY
$90B2: B7          .byte $B7
$90B3: C3          .byte $C3
$90B4: CE CA 2E     DEC $2ECA
$90B7: 20 94 A4     JSR $A494      ; -> $A494
$90BA: 20 75 AC     JSR $AC75      ; -> $AC75
$90BD: A9 D8        LDA #D8
$90BF: 85 C2        STA $C2
$90C1: A9 90        LDA #90
$90C3: 85 C3        STA $C3
$90C5: A9 E0        LDA #E0
$90C7: 85 C5        STA $C5
$90C9: A9 90        LDA #90
$90CB: 85 C6        STA $C6
$90CD: A9 ED        LDA #ED
$90CF: 85 CF        STA $CF
$90D1: A9 90        LDA #90
$90D3: 85 D0        STA $D0
$90D5: 4C F6 90     JMP $90F6      ; -> $90F6
$90D8: 28           PLP
$90D9: 46 3A        LSR $3A
$90DB: 29 20        AND #20
$90DD: 20 20 20     JSR $2020
$90E0: CF          .byte $CF
$90E1: B5 CD        LDA $CD,X
$90E3: B3          .byte $B3
$90E4: CE B4 BD     DEC $BDB4      ; -> $BDB4
$90E7: D3          .byte $D3
$90E8: B9 E2 C7     LDA $C7E2,Y
$90EB: FD 2C CE     SBC $CE2C,X
$90EE: DE B7 A8     DEC $A8B7,X
$90F1: B7          .byte $B7
$90F2: C3          .byte $C3
$90F3: CE CA 2E     DEC $2ECA
$90F6: A5 C5        LDA $C5
$90F8: 48           PHA
$90F9: A5 C6        LDA $C6
$90FB: 48           PHA
$90FC: A9 28        LDA #28
$90FE: 8D 00 01     STA $0100
$9101: A9 00        LDA #00
$9103: 8D 01 01     STA $0101
$9106: A9 31        LDA #31
$9108: 8D 0D 01     STA $010D
$910B: A9 8F        LDA #8F
$910D: 8D 0C 01     STA $010C
$9110: A5 C0        LDA $C0
$9112: 85 C1        STA $C1
$9114: A9 08        LDA #08
$9116: 8D 09 03     STA $0309
$9119: 20 21 06     JSR $0621
$911C: A9 3B        LDA #3B
$911E: 8D 00 01     STA $0100
$9121: A9 00        LDA #00
$9123: 8D 01 01     STA $0101
$9126: A9 0C        LDA #0C
$9128: 8D 08 01     STA $0108
$912B: A9 0A        LDA #0A
$912D: 8D 09 01     STA $0109
$9130: A9 5A        LDA #5A
$9132: 8D 10 01     STA $0110
$9135: A9 8F        LDA #8F
$9137: 8D 0C 01     STA $010C
$913A: A9 08        LDA #08
$913C: 8D 0E 01     STA $010E
$913F: 20 21 06     JSR $0621
$9142: 20 94 A4     JSR $A494      ; -> $A494
$9145: 68           PLA
$9146: 85 C3        STA $C3
$9148: 68           PLA
$9149: 85 C2        STA $C2
$914B: A9 28        LDA #28
$914D: 8D 00 01     STA $0100
$9150: A9 00        LDA #00
$9152: 8D 01 01     STA $0101
$9155: A9 10        LDA #10
$9157: 8D 0D 01     STA $010D
$915A: A9 AA        LDA #AA
$915C: 8D 0C 01     STA $010C
$915F: A5 C0        LDA $C0
$9161: 85 C1        STA $C1
$9163: A9 0D        LDA #0D
$9165: 8D 09 03     STA $0309
$9168: 20 21 06     JSR $0621
$916B: A9 3B        LDA #3B
$916D: 8D 00 01     STA $0100
$9170: A9 00        LDA #00
$9172: 8D 01 01     STA $0101
$9175: A9 0F        LDA #0F
$9177: 8D 08 01     STA $0108
$917A: A9 10        LDA #10
$917C: 8D 09 01     STA $0109
$917F: A9 5A        LDA #5A
$9181: 8D 10 01     STA $0110
$9184: A9 AA        LDA #AA
$9186: 8D 0C 01     STA $010C
$9189: A9 0D        LDA #0D
$918B: 8D 0E 01     STA $010E
$918E: 20 21 06     JSR $0621
$9191: A5 CF        LDA $CF
$9193: 85 C2        STA $C2
$9195: A5 D0        LDA $D0
$9197: 85 C3        STA $C3
$9199: A9 28        LDA #28
$919B: 8D 00 01     STA $0100
$919E: A9 00        LDA #00
$91A0: 8D 01 01     STA $0101
$91A3: A9 10        LDA #10
$91A5: 8D 0D 01     STA $010D
$91A8: A9 DC        LDA #DC
$91AA: 8D 0C 01     STA $010C
$91AD: A5 C0        LDA $C0
$91AF: 85 C1        STA $C1
$91B1: A9 09        LDA #09
$91B3: 8D 09 03     STA $0309
$91B6: 20 21 06     JSR $0621
$91B9: A9 3B        LDA #3B
$91BB: 8D 00 01     STA $0100
$91BE: A9 00        LDA #00
$91C0: 8D 01 01     STA $0101
$91C3: A9 0B        LDA #0B
$91C5: 8D 08 01     STA $0108
$91C8: A9 13        LDA #13
$91CA: 8D 09 01     STA $0109
$91CD: A9 5A        LDA #5A
$91CF: 8D 10 01     STA $0110
$91D2: A9 DC        LDA #DC
$91D4: 8D 0C 01     STA $010C
$91D7: A9 09        LDA #09
$91D9: 8D 0E 01     STA $010E
$91DC: 20 21 06     JSR $0621
$91DF: 20 B1 80     JSR $80B1      ; -> $80B1
$91E2: A9 51        LDA #51
$91E4: 8D 00 01     STA $0100
$91E7: A9 03        LDA #03
$91E9: 8D 01 01     STA $0101
$91EC: 20 21 06     JSR $0621
$91EF: A5 E1        LDA $E1
$91F1: C9 1B        CMP #1B
$91F3: D0 03        BNE $91F8
$91F5: 4C 6C 8E     JMP $8E6C      ; -> $8E6C
$91F8: 20 EC 80     JSR $80EC      ; -> $80EC
$91FB: AD 39 05     LDA $0539
$91FE: 8D 03 02     STA $0203
$9201: 8D 07 02     STA $0207
$9204: AD 3A 05     LDA $053A
$9207: 8D 00 02     STA $0200
$920A: 18           CLC
$920B: 69 08        ADC #08
$920D: 8D 04 02     STA $0204
$9210: AD 44 05     LDA $0544
$9213: F0 CD        BEQ $91E2
$9215: AD 3A 05     LDA $053A
$9218: C9 50        CMP #50
$921A: 90 C6        BCC $91E2
$921C: C9 60        CMP #60
$921E: B0 C2        BCS $91E2
$9220: AD 39 05     LDA $0539
$9223: C9 DE        CMP #DE
$9225: 90 BB        BCC $91E2
$9227: C9 EB        CMP #EB
$9229: B0 B7        BCS $91E2
$922B: 90 C8        BCC $91F5
$922D: A9 00        LDA #00
$922F: 85 1F        STA $1F
$9231: 20 09 B2     JSR $B209      ; -> $B209
$9234: A9 07        LDA #07
$9236: 85 06        STA $06
$9238: 4C 54 92     JMP $9254      ; -> $9254
$923B: A9 01        LDA #01
$923D: 85 1F        STA $1F
$923F: 20 1E B2     JSR $B21E      ; -> $B21E
$9242: A9 07        LDA #07
$9244: 85 06        STA $06
$9246: 4C 54 92     JMP $9254      ; -> $9254
$9249: A9 02        LDA #02
$924B: 85 1F        STA $1F
$924D: 20 33 B2     JSR $B233      ; -> $B233
$9250: A9 06        LDA #06
$9252: 85 06        STA $06
$9254: 20 54 80     JSR $8054      ; -> $8054
$9257: A9 02        LDA #02
$9259: 85 07        STA $07
$925B: A9 12        LDA #12
$925D: 85 08        STA $08
$925F: A9 22        LDA #22
$9261: 85 09        STA $09
$9263: A9 00        LDA #00
$9265: 85 0B        STA $0B
$9267: A9 5D        LDA #5D
$9269: 8D 39 01     STA $0139
$926C: A9 C7        LDA #C7
$926E: 8D 3A 01     STA $013A
$9271: 20 62 80     JSR $8062      ; -> $8062
$9274: 20 C2 C4     JSR $C4C2      ; -> $C4C2
$9277: A9 00        LDA #00
$9279: 85 04        STA $04
$927B: 85 03        STA $03
$927D: 20 8C C5     JSR $C58C      ; -> $C58C
$9280: A9 51        LDA #51
$9282: 8D 00 01     STA $0100
$9285: A9 03        LDA #03
$9287: 8D 01 01     STA $0101
$928A: 20 21 06     JSR $0621
$928D: A5 E1        LDA $E1
$928F: D0 03        BNE $9294
$9291: 4C 14 93     JMP $9314      ; -> $9314
$9294: C9 84        CMP #84
$9296: F0 14        BEQ $92AC
$9298: C9 86        CMP #86
$929A: F0 28        BEQ $92C4
$929C: C9 88        CMP #88
$929E: F0 42        BEQ $92E2
$92A0: C9 82        CMP #82
$92A2: F0 50        BEQ $92F4
$92A4: C9 1B        CMP #1B
$92A6: F0 5F        BEQ $9307
$92A8: C9 0D        CMP #0D
$92AA: F0 65        BEQ $9311
$92AC: A5 04        LDA $04
$92AE: F0 64        BEQ $9314
$92B0: C9 04        CMP #04
$92B2: F0 60        BEQ $9314
$92B4: C9 08        CMP #08
$92B6: F0 5C        BEQ $9314
$92B8: C6 04        DEC $04
$92BA: A5 04        LDA $04
$92BC: 85 03        STA $03
$92BE: 20 8C C5     JSR $C58C      ; -> $C58C
$92C1: 4C 80 92     JMP $9280      ; -> $9280
$92C4: A5 04        LDA $04
$92C6: C9 03        CMP #03
$92C8: F0 4A        BEQ $9314
$92CA: C9 07        CMP #07
$92CC: F0 46        BEQ $9314
$92CE: C9 0B        CMP #0B
$92D0: F0 42        BEQ $9314
$92D2: 69 01        ADC #01
$92D4: C5 06        CMP $06
$92D6: B0 3C        BCS $9314
$92D8: 85 04        STA $04
$92DA: 85 03        STA $03
$92DC: 20 8C C5     JSR $C58C      ; -> $C58C
$92DF: 4C 80 92     JMP $9280      ; -> $9280
$92E2: A5 04        LDA $04
$92E4: C9 04        CMP #04
$92E6: 90 2C        BCC $9314
$92E8: E9 04        SBC #04
$92EA: 85 04        STA $04
$92EC: 85 03        STA $03
$92EE: 20 8C C5     JSR $C58C      ; -> $C58C
$92F1: 4C 80 92     JMP $9280      ; -> $9280
$92F4: A5 04        LDA $04
$92F6: 18           CLC
$92F7: 69 04        ADC #04
$92F9: C5 06        CMP $06
$92FB: B0 17        BCS $9314
$92FD: 85 04        STA $04
$92FF: 85 03        STA $03
$9301: 20 8C C5     JSR $C58C      ; -> $C58C
$9304: 4C 80 92     JMP $9280      ; -> $9280
$9307: 20 92 80     JSR $8092      ; -> $8092
$930A: A9 01        LDA #01
$930C: 85 00        STA $00
$930E: 4C 53 82     JMP $8253      ; -> $8253
$9311: 4C 97 93     JMP $9397      ; -> $9397
$9314: 20 EC 80     JSR $80EC      ; -> $80EC
$9317: AD 44 05     LDA $0544
$931A: F0 46        BEQ $9362
$931C: AD 3A 05     LDA $053A
$931F: C9 01        CMP #01
$9321: 90 3F        BCC $9362
$9323: C9 0F        CMP #0F
$9325: B0 0E        BCS $9335
$9327: AD 39 05     LDA $0539
$932A: C9 F0        CMP #F0
$932C: 90 34        BCC $9362
$932E: C9 FC        CMP #FC
$9330: B0 30        BCS $9362
$9332: 4C 07 93     JMP $9307      ; -> $9307
$9335: C9 30        CMP #30
$9337: 90 29        BCC $9362
$9339: C9 50        CMP #50
$933B: B0 07        BCS $9344
$933D: A9 00        LDA #00
$933F: 85 05        STA $05
$9341: 4C 65 93     JMP $9365      ; -> $9365
$9344: C9 60        CMP #60
$9346: 90 1A        BCC $9362
$9348: C9 80        CMP #80
$934A: B0 07        BCS $9353
$934C: A9 04        LDA #04
$934E: 85 05        STA $05
$9350: 4C 65 93     JMP $9365      ; -> $9365
$9353: C9 90        CMP #90
$9355: 90 0B        BCC $9362
$9357: C9 B0        CMP #B0
$9359: B0 07        BCS $9362
$935B: A9 08        LDA #08
$935D: 85 05        STA $05
$935F: 4C 65 93     JMP $9365      ; -> $9365
$9362: 4C 80 92     JMP $9280      ; -> $9280
$9365: A2 00        LDX #00
$9367: A9 20        LDA #20
$9369: CD 39 05     CMP $0539
$936C: B0 0E        BCS $937C
$936E: 69 20        ADC #20
$9370: CD 39 05     CMP $0539
$9373: B0 0A        BCS $937F
$9375: 69 18        ADC #18
$9377: E8           INX
$9378: E0 04        CPX #04
$937A: 90 ED        BCC $9369
$937C: 4C 80 92     JMP $9280      ; -> $9280
$937F: 8A           TXA
$9380: 18           CLC
$9381: 65 05        ADC $05
$9383: C5 06        CMP $06
$9385: B0 F5        BCS $937C
$9387: 85 04        STA $04
$9389: C5 03        CMP $03
$938B: F0 05        BEQ $9392
$938D: 85 03        STA $03
$938F: 20 8C C5     JSR $C58C      ; -> $C58C
$9392: AD 48 05     LDA $0548
$9395: F0 CB        BEQ $9362
$9397: A5 1F        LDA $1F
$9399: F0 06        BEQ $93A1
$939B: C9 01        CMP #01
$939D: F0 13        BEQ $93B2
$939F: D0 22        BNE $93C3
$93A1: A5 04        LDA $04
$93A3: 0A           ASL
$93A4: A8           TAY
$93A5: B9 D4 93     LDA $93D4,Y
$93A8: 85 C8        STA $C8
$93AA: B9 D5 93     LDA $93D5,Y
$93AD: 85 C9        STA $C9
$93AF: 6C C8 00     JMP $00C8
$93B2: A5 04        LDA $04
$93B4: 0A           ASL
$93B5: A8           TAY
$93B6: B9 E2 93     LDA $93E2,Y
$93B9: 85 C8        STA $C8
$93BB: B9 E3 93     LDA $93E3,Y
$93BE: 85 C9        STA $C9
$93C0: 6C C8 00     JMP $00C8
$93C3: A5 04        LDA $04
$93C5: 0A           ASL
$93C6: A8           TAY
$93C7: B9 F0 93     LDA $93F0,Y
$93CA: 85 C8        STA $C8
$93CC: B9 F1 93     LDA $93F1,Y
$93CF: 85 C9        STA $C9
$93D1: 6C C8 00     JMP $00C8
$93D4: EB          .byte $EB
$93D5: D2          .byte $D2
$93D6: F4          .byte $F4
$93D7: D2          .byte $D2
$93D8: 14          .byte $14
$93D9: D3          .byte $D3
$93DA: 75 D3        ADC $D3,X
$93DC: 7B          .byte $7B
$93DD: D3          .byte $D3
$93DE: 27          .byte $27
$93DF: D3          .byte $D3
$93E0: 93          .byte $93
$93E1: D3          .byte $D3
$93E2: 00           BRK
$93E3: D6 13        DEC $13,X
$93E5: D6 26        DEC $26,X
$93E7: D6 39        DEC $39,X
$93E9: D6 4C        DEC $4C,X
$93EB: D6 3A        DEC $3A,X
$93ED: D3          .byte $D3
$93EE: 62          .byte $62
$93EF: D3          .byte $D3
$93F0: 06 D3        ASL $D3
$93F2: 9C          .byte $9C
$93F3: D3          .byte $D3
$93F4: 81 D3        STA ($D3,X)
$93F6: 8A           TXA
$93F7: D3          .byte $D3
$93F8: 5F          .byte $5F
$93F9: D6 94        DEC $94,X
$93FB: E6 A9        INC $A9
$93FD: D0 8D        BNE $938C
$93FF: 00           BRK
$9400: 01 A9        ORA ($A9,X)
$9402: 00           BRK
$9403: 8D 01 01     STA $0101
$9406: A9 2F        LDA #2F
$9408: 85 C2        STA $C2
$940A: A9 94        LDA #94
$940C: 85 C3        STA $C3
$940E: A5 C0        LDA $C0
$9410: 85 C1        STA $C1
$9412: 20 21 06     JSR $0621
$9415: A9 D0        LDA #D0
$9417: 8D 00 01     STA $0100
$941A: A9 03        LDA #03
$941C: 8D 01 01     STA $0101
$941F: A9 2F        LDA #2F
$9421: 85 C2        STA $C2
$9423: A9 94        LDA #94
$9425: 85 C3        STA $C3
$9427: A5 C0        LDA $C0
$9429: 85 C1        STA $C1
$942B: 20 21 06     JSR $0621
$942E: 60           RTS
$942F: 20 1E FB     JSR $FB1E      ; -> $FB1E
$9432: 04          .byte $04
$9433: 6B          .byte $6B
$9434: 07          .byte $07
$9435: AB          .byte $AB
$9436: 07          .byte $07
$9437: 9D 08 00     STA $0008,X
$943A: FF          .byte $FF
$943B: C0 FC        CPY #FC
$943D: 01 3F        ORA ($3F,X)
$943F: 80          .byte $80
$9440: FE 03 7F     INC $7F03,X
$9443: 07          .byte $07
$9444: E0 F8        CPX #F8
$9446: 0F          .byte $0F
$9447: 1F          .byte $1F
$9448: F0 81        BEQ $93CB
$944A: 80          .byte $80
$944B: 71 D1        ADC ($D1),Y
$944D: 3F          .byte $3F
$944E: 70 D1        BVS $9421
$9450: C0 71        CPY #71
$9452: D1 FC        CMP ($FC),Y
$9454: 70 D1        BVS $9427
$9456: 03          .byte $03
$9457: 71 80        ADC ($80),Y
$9459: 81 D1        STA ($D1,X)
$945B: 0F          .byte $0F
$945C: 70 D1        BVS $942F
$945E: F0 31        BEQ $9491
$9460: D5 F1        CMP $F1,X
$9462: EA           NOP
$9463: E8           INX
$9464: EA           NOP
$9465: F1 30        SBC ($30),Y
$9467: D5 0E        CMP $0E,X
$9469: 15 17        ORA $17,X
$946B: 15 0E        ORA $0E,X
$946D: 41 D4        EOR ($D4,X)
$946F: E3          .byte $E3
$9470: E7          .byte $E7
$9471: C7          .byte $C7
$9472: CF          .byte $CF
$9473: 40           RTI
$9474: D4          .byte $D4
$9475: 1C          .byte $1C
$9476: 18           CLC
$9477: 38           SEC
$9478: 30 45        BMI $94BF
$947A: E2          .byte $E2
$947B: 31 D2        AND ($D2),Y
$947D: 38           SEC
$947E: 3C          .byte $3C
$947F: 42          .byte $42
$9480: E2          .byte $E2
$9481: CE D4 C7     DEC $C7D4      ; -> $C7D4
$9484: C3          .byte $C3
$9485: FF          .byte $FF
$9486: F8           SED
$9487: E2          .byte $E2
$9488: F9 D6 FF     SBC $FFD6,Y
$948B: FC          .byte $FC
$948C: F8           SED
$948D: FC          .byte $FC
$948E: 00           BRK
$948F: 07          .byte $07
$9490: E2          .byte $E2
$9491: 06 D0        ASL $D0
$9493: 00           BRK
$9494: 03          .byte $03
$9495: 07          .byte $07
$9496: 03          .byte $03
$9497: F3          .byte $F3
$9498: 00           BRK
$9499: 12          .byte $12
$949A: F3          .byte $F3
$949B: 12          .byte $12
$949C: CF          .byte $CF
$949D: 04          .byte $04
$949E: CC 0C FF     CPY $FF0C      ; -> $FF0C
$94A1: ED 0C D0     SBC $D00C      ; -> $D00C
$94A4: ED 30 FB     SBC $FB30      ; -> $FB30
$94A7: 33          .byte $33
$94A8: FF          .byte $FF
$94A9: 07          .byte $07
$94AA: 27          .byte $27
$94AB: E7          .byte $E7
$94AC: 3F          .byte $3F
$94AD: FF          .byte $FF
$94AE: 0F          .byte $0F
$94AF: CF          .byte $CF
$94B0: 00           BRK
$94B1: F8           SED
$94B2: D8           CLD
$94B3: 18           CLC
$94B4: D4          .byte $D4
$94B5: C0 00        CPY #00
$94B7: F0 30        BEQ $94E9
$94B9: 26 47        ROL $47
$94BB: 26 29        ROL $29
$94BD: 44          .byte $44
$94BE: 29 24        AND #24
$94C0: 49 24        EOR #24
$94C2: 27          .byte $27
$94C3: 46 27        LSR $27
$94C5: E2          .byte $E2
$94C6: 8F          .byte $8F
$94C7: D1 1F        CMP ($1F),Y
$94C9: 31 23        AND ($23),Y
$94CB: E2          .byte $E2
$94CC: 70 D1        BVS $949F
$94CE: E0 30        CPX #30
$94D0: 28           PLP
$94D1: E2          .byte $E2
$94D2: 3C          .byte $3C
$94D3: D1 3E        CMP ($3E),Y
$94D5: 45 D1        EOR $D1
$94D7: 7F          .byte $7F
$94D8: E2          .byte $E2
$94D9: C3          .byte $C3
$94DA: D1 C1        CMP ($C1),Y
$94DC: 42          .byte $42
$94DD: D0 80        BNE $945F
$94DF: 7C          .byte $7C
$94E0: 7F          .byte $7F
$94E1: 38           SEC
$94E2: F9 F8 FF     SBC $FFF8,Y
$94E5: F8           SED
$94E6: FF          .byte $FF
$94E7: 83          .byte $83
$94E8: 80          .byte $80
$94E9: C7          .byte $C7
$94EA: 06 07        ASL $07
$94EC: 00           BRK
$94ED: 07          .byte $07
$94EE: D0 00        BNE $94F0
$94F0: 0C          .byte $0C
$94F1: 3C          .byte $3C
$94F2: 04          .byte $04
$94F3: 24 04        BIT $04
$94F5: 3C          .byte $3C
$94F6: 09 39        ORA #39
$94F8: F3          .byte $F3
$94F9: C3          .byte $C3
$94FA: FB          .byte $FB
$94FB: DB          .byte $DB
$94FC: FB          .byte $FB
$94FD: C3          .byte $C3
$94FE: F6 D5        INC $D5,X
$9500: C6 CF        DEC $CF
$9502: 0F          .byte $0F
$9503: CF          .byte $CF
$9504: 0F          .byte $0F
$9505: E2          .byte $E2
$9506: CF          .byte $CF
$9507: D6 0F        DEC $0F,X
$9509: 9F          .byte $9F
$950A: 30 F0        BMI $94FC
$950C: 30 F0        BMI $94FE
$950E: E2          .byte $E2
$950F: 30 D2        BMI $94E3
$9511: F0 60        BEQ $9573
$9513: 57          .byte $57
$9514: 20 D1 FF     JSR $FFD1      ; -> $FFD1
$9517: 54          .byte $54
$9518: 21 D1        AND ($D1,X)
$951A: 00           BRK
$951B: 59 20 D1     EOR $D120,Y
$951E: FF          .byte $FF
$951F: 56 21        LSR $21,X
$9521: D4          .byte $D4
$9522: 00           BRK
$9523: E7          .byte $E7
$9524: C7          .byte $C7
$9525: CF          .byte $CF
$9526: 51 80        EOR ($80),Y
$9528: 31 E2        AND ($E2),Y
$952A: C3          .byte $C3
$952B: D3          .byte $D3
$952C: 83          .byte $83
$952D: 87          .byte $87
$952E: FF          .byte $FF
$952F: 80          .byte $80
$9530: 51 80        EOR ($80),Y
$9532: 31 D3        AND ($D3),Y
$9534: 9F          .byte $9F
$9535: 1F          .byte $1F
$9536: 3F          .byte $3F
$9537: 41 D4        EOR ($D4,X)
$9539: FE 60 E0     INC $E060,X
$953C: C0 40        CPY #40
$953E: D1 01        CMP ($01),Y
$9540: 31 27        AND ($27),Y
$9542: 23          .byte $23
$9543: D1 1F        CMP ($1F),Y
$9545: 70 D1        BVS $9518
$9547: E0 21        CPX #21
$9549: 28           PLP
$954A: 2A           ROL
$954B: D2          .byte $D2
$954C: 0E FC 80     ASL $80FC      ; -> $80FC
$954F: 61 24        ADC ($24,X)
$9551: B0 81        BCS $94D4
$9553: 80          .byte $80
$9554: 52          .byte $52
$9555: 31 55        AND ($55),Y
$9557: 21 D3        AND ($D3,X)
$9559: F8           SED
$955A: F0 F1        BEQ $954D
$955C: 31 20        AND ($20),Y
$955E: D3          .byte $D3
$955F: 07          .byte $07
$9560: 0F          .byte $0F
$9561: 0E 30 23     ASL $2330
$9564: 61 28        ADC ($28,X)
$9566: 60           RTS
$9567: 25 31        AND $31
$9569: D1 F8        CMP ($F8),Y
$956B: 2F          .byte $2F
$956C: 22          .byte $22
$956D: 30 D1        BMI $9540
$956F: 07          .byte $07
$9570: 2D D1 FC     AND $FCD1      ; -> $FCD1
$9573: 2C 21 25     BIT $2521
$9576: D1 7F        CMP ($7F),Y
$9578: 50 22        BVC $959C
$957A: D1 80        CMP ($80),Y
$957C: 28           PLP
$957D: D2          .byte $D2
$957E: 06 FE        ASL $FE
$9580: 33          .byte $33
$9581: D1 F8        CMP ($F8),Y
$9583: 80          .byte $80
$9584: D1 FF        CMP ($FF),Y
$9586: 20 34 28     JSR $2834
$9589: 80          .byte $80
$958A: 21 D1        AND ($D1,X)
$958C: C0 26        CPY #26
$958E: B0 D3        BCS $9563
$9590: FF          .byte $FF
$9591: F8           SED
$9592: 18           CLC
$9593: E2          .byte $E2
$9594: 30 D1        BMI $9567
$9596: 20 E2 60     JSR $60E2
$9599: 80          .byte $80
$959A: D2          .byte $D2
$959B: FF          .byte $FF
$959C: 0F          .byte $0F
$959D: C0 20        CPY #20
$959F: 31 D2        AND ($D2),Y
$95A1: 0F          .byte $0F
$95A2: 01 B0        ORA ($B0,X)
$95A4: 51 D3        EOR ($D3),Y
$95A6: 3F          .byte $3F
$95A7: 0F          .byte $0F
$95A8: 03          .byte $03
$95A9: 80          .byte $80
$95AA: 82          .byte $82
$95AB: 85 81        STA $81
$95AD: 83          .byte $83
$95AE: 61 D2        ADC ($D2,X)
$95B0: 8F          .byte $8F
$95B1: 0F          .byte $0F
$95B2: 80          .byte $80
$95B3: D4          .byte $D4
$95B4: FF          .byte $FF
$95B5: E1 C1        SBC ($C1,X)
$95B7: C3          .byte $C3
$95B8: 41 D4        EOR ($D4,X)
$95BA: 00           BRK
$95BB: 1E 3E 3C     ASL $3C3E,X
$95BE: 40           RTI
$95BF: 71 D1        ADC ($D1),Y
$95C1: 83          .byte $83
$95C2: 70 D2        BVS $9596
$95C4: 7C          .byte $7C
$95C5: FF          .byte $FF
$95C6: 2B          .byte $2B
$95C7: 22          .byte $22
$95C8: 31 D1        AND ($D1),Y
$95CA: 00           BRK
$95CB: 2E 25 30     ROL $3025
$95CE: D1 F8        CMP ($F8),Y
$95D0: 25 D3        AND $D3
$95D2: 7F          .byte $7F
$95D3: 70 F0        BVS $95C5
$95D5: 2B          .byte $2B
$95D6: D1 00        CMP ($00),Y
$95D8: 22          .byte $22
$95D9: D3          .byte $D3
$95DA: 80          .byte $80
$95DB: 8F          .byte $8F
$95DC: 0F          .byte $0F
$95DD: 2E D1 06     ROL $06D1
$95E0: 27          .byte $27
$95E1: D2          .byte $D2
$95E2: FC          .byte $FC
$95E3: 1F          .byte $1F
$95E4: E2          .byte $E2
$95E5: 1C          .byte $1C
$95E6: D1 38        CMP ($38),Y
$95E8: 40           RTI
$95E9: 3B          .byte $3B
$95EA: D1 C0        CMP ($C0),Y
$95EC: 30 D3        BMI $95C1
$95EE: 01 FF        ORA ($FF,X)
$95F0: 01 28        ORA ($28,X)
$95F2: 80          .byte $80
$95F3: 42          .byte $42
$95F4: 36 40        ROL $40,X
$95F6: D1 3F        CMP ($3F),Y
$95F8: 39 D1 FF     AND $FFD1,Y
$95FB: B0 D3        BCS $95D0
$95FD: 80          .byte $80
$95FE: FC          .byte $FC
$95FF: FF          .byte $FF
$9600: 27          .byte $27
$9601: C0 40        CPY #40
$9603: D6 FF        DEC $FF,X
$9605: 3F          .byte $3F
$9606: 1F          .byte $1F
$9607: 0F          .byte $0F
$9608: 03          .byte $03
$9609: 01 A0        ORA ($A0,X)
$960B: D1 1F        CMP ($1F),Y
$960D: 21 27        AND ($27,X)
$960F: 23          .byte $23
$9610: D1 FF        CMP ($FF),Y
$9612: 80          .byte $80
$9613: 31 2D        AND ($2D),Y
$9615: 2E D1 FF     ROL $FFD1      ; -> $FFD1
$9618: 80          .byte $80
$9619: D1 83        CMP ($83),Y
$961B: 2A           ROL
$961C: 31 27        AND ($27),Y
$961E: D1 7C        CMP ($7C),Y
$9620: 2C 30 24     BIT $2430
$9623: 31 D2        AND ($D2),Y
$9625: 81 01        STA ($01,X)
$9627: 28           PLP
$9628: D1 07        CMP ($07),Y
$962A: 30 D2        BMI $95FE
$962C: 7E FE 23     ROR $23FE,X
$962F: D1 F8        CMP ($F8),Y
$9631: 32          .byte $32
$9632: 41 D1        EOR ($D1,X)
$9634: 00           BRK
$9635: 35 40        AND $40,X
$9637: D2          .byte $D2
$9638: FF          .byte $FF
$9639: 38           SEC
$963A: E2          .byte $E2
$963B: 70 3B        BVS $9678
$963D: D3          .byte $D3
$963E: C0 FF        CPY #FF
$9640: C0 26        CPY #26
$9642: 50 D2        BVC $9616
$9644: 03          .byte $03
$9645: 07          .byte $07
$9646: E2          .byte $E2
$9647: 06 D1        ASL $D1
$9649: 0E E2 0C     ASL $0CE2
$964C: D1 FC        CMP ($FC),Y
$964E: 20 34 38     JSR $3834
$9651: 80          .byte $80
$9652: 81 80        STA ($80,X)
$9654: D1 FE        CMP ($FE),Y
$9656: 33          .byte $33
$9657: 2C 2F 24     BIT $242F
$965A: 38           SEC
$965B: 3A          .byte $3A
$965C: 24 38        BIT $38
$965E: 3A          .byte $3A
$965F: D4          .byte $D4
$9660: 80          .byte $80
$9661: E0 F8        CPX #F8
$9663: FE 41 D4     INC $D441,X
$9666: 80          .byte $80
$9667: E0 F8        CPX #F8
$9669: FE 41 50     INC $5041,X
$966C: D3          .byte $D3
$966D: 80          .byte $80
$966E: C0 E0        CPY #E0
$9670: 50 D6        BVC $9648
$9672: 80          .byte $80
$9673: C0 E0        CPY #E0
$9675: 3F          .byte $3F
$9676: 1F          .byte $1F
$9677: 0F          .byte $0F
$9678: 2A           ROL
$9679: 28           PLP
$967A: D1 01        CMP ($01),Y
$967C: 80          .byte $80
$967D: D0 D4        BNE $9653
$967F: E9 C4        SBC #C4
$9681: D1 EA        CMP ($EA),Y
$9683: EE D5 EA     INC $EAD5      ; -> $EAD5
$9686: 2B          .byte $2B
$9687: 16 3B        ASL $3B,X
$9689: 2E 15 11     ROL $1115
$968C: 2A           ROL
$968D: 15 D4        ORA $D4,X
$968F: FF          .byte $FF
$9690: F8           SED
$9691: F0 F1        BEQ $9684
$9693: 41 D4        EOR ($D4,X)
$9695: 00           BRK
$9696: 07          .byte $07
$9697: 0F          .byte $0F
$9698: 0E 40 61     ASL $6140
$969B: D2          .byte $D2
$969C: E1 C1        SBC ($C1,X)
$969E: 60           RTS
$969F: D3          .byte $D3
$96A0: 1E 3E FF     ASL $FF3E,X
$96A3: 2C 3F 21     BIT $213F
$96A6: 80          .byte $80
$96A7: D1 FF        CMP ($FF),Y
$96A9: 3E D4 3F     ROL $3FD4,X
$96AC: 30 F0        BMI $969E
$96AE: E0 80        CPX #80
$96B0: D1 FF        CMP ($FF),Y
$96B2: 27          .byte $27
$96B3: 23          .byte $23
$96B4: 2E D2 3F     ROL $3FD2
$96B7: 00           BRK
$96B8: 24 28        BIT $28
$96BA: 40           RTI
$96BB: 24 28        BIT $28
$96BD: 21 D2        AND ($D2,X)
$96BF: FE FF 27     INC $27FF,X
$96C2: 23          .byte $23
$96C3: 30 D1        BMI $9696
$96C5: C0 36        CPY #36
$96C7: C0 E2        CPY #E2
$96C9: 18           CLC
$96CA: D1 38        CMP ($38),Y
$96CC: E2          .byte $E2
$96CD: 30 E3        BMI $96B2
$96CF: 60           RTS
$96D0: 3A          .byte $3A
$96D1: 2D 3E 80     AND $803E      ; -> $803E
$96D4: D1 F0        CMP ($F0),Y
$96D6: 3B          .byte $3B
$96D7: 32          .byte $32
$96D8: D1 80        CMP ($80),Y
$96DA: 3D 3E 25     AND $253E,X
$96DD: 3D 3E 25     AND $253E,X
$96E0: C1 41        CMP ($41,X)
$96E2: 4B          .byte $4B
$96E3: 32          .byte $32
$96E4: D1 80        CMP ($80),Y
$96E6: 4B          .byte $4B
$96E7: 32          .byte $32
$96E8: D2          .byte $D2
$96E9: 80          .byte $80
$96EA: 01 38        ORA ($38,X)
$96EC: 3A          .byte $3A
$96ED: D1 0F        CMP ($0F),Y
$96EF: 80          .byte $80
$96F0: D4          .byte $D4
$96F1: DE F5 DF     DEC $DFF5,X
$96F4: FE 31 D5     INC $D531,X
$96F7: F7          .byte $F7
$96F8: 21 0A        AND ($0A,X)
$96FA: 20 01 30     JSR $3001
$96FD: D1 08        CMP ($08),Y
$96FF: 21 D3        AND ($D3,X)
$9701: C7          .byte $C7
$9702: 87          .byte $87
$9703: 8F          .byte $8F
$9704: 31 20        AND ($20),Y
$9706: D3          .byte $D3
$9707: 38           SEC
$9708: 78           SEI
$9709: 70 30        BVS $973B
$970B: D1 C3        CMP ($C3),Y
$970D: 71 D1        ADC ($D1),Y
$970F: 3C          .byte $3C
$9710: 70 41        BVS $9753
$9712: E2          .byte $E2
$9713: 83          .byte $83
$9714: 2A           ROL
$9715: 40           RTI
$9716: E2          .byte $E2
$9717: 7C          .byte $7C
$9718: 2C D1 E0     BIT $E0D1      ; -> $E0D1
$971B: 22          .byte $22
$971C: 51 80        EOR ($80),Y
$971E: D3          .byte $D3
$971F: 30 70        BMI $9791
$9721: 60           RTS
$9722: 2B          .byte $2B
$9723: 32          .byte $32
$9724: 80          .byte $80
$9725: D6 02        DEC $02,X
$9727: 07          .byte $07
$9728: 06 04        ASL $04
$972A: 0C          .byte $0C
$972B: 08           PHP
$972C: E2          .byte $E2
$972D: 18           CLC
$972E: 90 D1        BCC $9701
$9730: FF          .byte $FF
$9731: 34          .byte $34
$9732: 38           SEC
$9733: 80          .byte $80
$9734: 22          .byte $22
$9735: 36 30        ROL $30,X
$9737: 25 D1        AND $D1
$9739: 70 C0        BVS $96FB
$973B: D1 00        CMP ($00),Y
$973D: 21 D2        AND ($D2,X)
$973F: 3F          .byte $3F
$9740: 07          .byte $07
$9741: C0 26        CPY #26
$9743: 60           RTS
$9744: 39 31 D2     AND $D231,Y
$9747: 7F          .byte $7F
$9748: 0F          .byte $0F
$9749: 39 31 D2     AND $D231,Y
$974C: 7F          .byte $7F
$974D: 0F          .byte $0F
$974E: 51 27        EOR ($27),Y
$9750: D1 FC        CMP ($FC),Y
$9752: 51 27        EOR ($27),Y
$9754: D1 FC        CMP ($FC),Y
$9756: 26 60        ROL $60
$9758: 26 60        ROL $60
$975A: 2D 2E 35     AND $352E
$975D: D1 7F        CMP ($7F),Y
$975F: 80          .byte $80
$9760: D0 DA        BNE $973C
$9762: DF          .byte $DF
$9763: F4          .byte $F4
$9764: C9 D2        CMP #D2
$9766: C9 EA        CMP #EA
$9768: D5 25        CMP $25,X
$976A: 20 0B 36     JSR $360B
$976D: 2D 36 15     AND $1536
$9770: 2A           ROL
$9771: 51 D1        EOR ($D1),Y
$9773: FC          .byte $FC
$9774: 2C 80 21     BIT $2180
$9777: 27          .byte $27
$9778: D1 FF        CMP ($FF),Y
$977A: 29 D1        AND #D1
$977C: FF          .byte $FF
$977D: 20 24 40     JSR $4024
$9780: D1 FF        CMP ($FF),Y
$9782: 2E D1 3F     ROL $3FD1
$9785: 31 D2        AND ($D2),Y
$9787: FC          .byte $FC
$9788: 00           BRK
$9789: 2B          .byte $2B
$978A: D1 C0        CMP ($C0),Y
$978C: 30 D1        BMI $975F
$978E: 03          .byte $03
$978F: 41 27        EOR ($27,X)
$9791: D2          .byte $D2
$9792: FF          .byte $FF
$9793: 1F          .byte $1F
$9794: 40           RTI
$9795: 24 D2        BIT $D2
$9797: 00           BRK
$9798: E0 E2        CPX #E2
$979A: 81 28        STA ($28,X)
$979C: 2A           ROL
$979D: 21 E2        AND ($E2,X)
$979F: 7E 23 2C     ROR $2C23,X
$97A2: 20 41 26     JSR $2641
$97A5: 60           RTS
$97A6: 29 21        AND #21
$97A8: 3F          .byte $3F
$97A9: D1 FF        CMP ($FF),Y
$97AB: E2          .byte $E2
$97AC: 60           RTS
$97AD: D2          .byte $D2
$97AE: 40           RTI
$97AF: C0 40        CPY #40
$97B1: 36 D1        ROL $D1,X
$97B3: 00           BRK
$97B4: E3          .byte $E3
$97B5: 06 D1        ASL $D1
$97B7: FC          .byte $FC
$97B8: E2          .byte $E2
$97B9: 0C          .byte $0C
$97BA: E2          .byte $E2
$97BB: 18           CLC
$97BC: 20 D1 01     JSR $01D1
$97BF: 38           SEC
$97C0: 2A           ROL
$97C1: 90 D1        BCC $9794
$97C3: 7E 61 A0     ROR $A061,X
$97C6: D1 C0        CMP ($C0),Y
$97C8: 2C 3F 60     BIT $603F
$97CB: D2          .byte $D2
$97CC: 0C          .byte $0C
$97CD: 0F          .byte $0F
$97CE: 60           RTS
$97CF: D2          .byte $D2
$97D0: 0C          .byte $0C
$97D1: 0F          .byte $0F
$97D2: 70 D1        BVS $97A5
$97D4: 80          .byte $80
$97D5: 70 D5        BVS $97AC
$97D7: 80          .byte $80
$97D8: FC          .byte $FC
$97D9: 3C          .byte $3C
$97DA: 18           CLC
$97DB: 08           PHP
$97DC: 40           RTI
$97DD: D4          .byte $D4
$97DE: FC          .byte $FC
$97DF: 3C          .byte $3C
$97E0: 18           CLC
$97E1: 08           PHP
$97E2: 90 34        BCC $9818
$97E4: 80          .byte $80
$97E5: 29 61        AND #61
$97E7: 80          .byte $80
$97E8: D8           CLD
$97E9: FF          .byte $FF
$97EA: B7          .byte $B7
$97EB: FF          .byte $FF
$97EC: DF          .byte $DF
$97ED: E7          .byte $E7
$97EE: 2F          .byte $2F
$97EF: 13          .byte $13
$97F0: 87          .byte $87
$97F1: 83          .byte $83
$97F2: 31 2F        AND ($2F),Y
$97F4: E2          .byte $E2
$97F5: E1 D1        SBC ($D1,X)
$97F7: FF          .byte $FF
$97F8: 80          .byte $80
$97F9: D1 FC        CMP ($FC),Y
$97FB: 2C 51 D1     BIT $D151      ; -> $D151
$97FE: 03          .byte $03
$97FF: 2A           ROL
$9800: 50 D1        BVC $97D3
$9802: 1F          .byte $1F
$9803: 25 2C        AND $2C
$9805: 2F          .byte $2F
$9806: D2          .byte $D2
$9807: FF          .byte $FF
$9808: E0 22        CPX #22
$980A: 2A           ROL
$980B: 2D D1 00     AND $00D1
$980E: 37          .byte $37
$980F: 2D 2E D1     AND $D12E      ; -> $D12E
$9812: FC          .byte $FC
$9813: 34          .byte $34
$9814: 2F          .byte $2F
$9815: 2B          .byte $2B
$9816: D2          .byte $D2
$9817: 03          .byte $03
$9818: 00           BRK
$9819: 24 41        BIT $41
$981B: D2          .byte $D2
$981C: 06 FF        ASL $FF
$981E: 27          .byte $27
$981F: 40           RTI
$9820: D1 F8        CMP ($F8),Y
$9822: 36 30        ROL $30,X
$9824: D1 FF        CMP ($FF),Y
$9826: 90 D1        BCC $97F9
$9828: 18           CLC
$9829: E3          .byte $E3
$982A: 30 E2        BMI $980E
$982C: 60           RTS
$982D: 22          .byte $22
$982E: D1 07        CMP ($07),Y
$9830: 3D 2E 25     AND $252E,X
$9833: 80          .byte $80
$9834: 3B          .byte $3B
$9835: 22          .byte $22
$9836: 36 D1        ROL $D1,X
$9838: 0F          .byte $0F
$9839: 3E 35 D2     ROL $D235,X
$983C: 7F          .byte $7F
$983D: 0F          .byte $0F
$983E: 3E 35 D5     ROL $D535,X
$9841: 7F          .byte $7F
$9842: E0 F8        CPX #F8
$9844: FC          .byte $FC
$9845: FE 41 D4     INC $D441,X
$9848: E0 F8        CPX #F8
$984A: FC          .byte $FC
$984B: FE 41 28     INC $2841,X
$984E: 3A          .byte $3A
$984F: 3D 80 DD     AND $DD80,X
$9852: BF          .byte $BF
$9853: 5F          .byte $5F
$9854: CB          .byte $CB
$9855: 5B          .byte $5B
$9856: 7B          .byte $7B
$9857: 93          .byte $93
$9858: F7          .byte $F7
$9859: FF          .byte $FF
$985A: 64          .byte $64
$985B: AC B4 A4     LDY $A4B4      ; -> $A4B4
$985E: 84 23        STY $23
$9860: D2          .byte $D2
$9861: 58           CLI
$9862: FF          .byte $FF
$9863: E2          .byte $E2
$9864: C1 E2        CMP ($E2,X)
$9866: 83          .byte $83
$9867: 31 80        AND ($80),Y
$9869: 51 22        EOR ($22),Y
$986B: D1 80        CMP ($80),Y
$986D: 80          .byte $80
$986E: 2C 3F 29     BIT $293F
$9871: D1 FF        CMP ($FF),Y
$9873: 2A           ROL
$9874: 3D 30 D1     AND $D130,X
$9877: 0E E2 0C     ASL $0CE2
$987A: D2          .byte $D2
$987B: 1C          .byte $1C
$987C: 18           CLC
$987D: 2C 4F 2B     BIT $2B4F
$9880: 50 34        BVC $98B6
$9882: D3          .byte $D3
$9883: 03          .byte $03
$9884: 02          .byte $02
$9885: 06 60        ASL $60
$9887: 24 D1        BIT $D1
$9889: C0 26        CPY #26
$988B: 50 D1        BVC $985E
$988D: 3F          .byte $3F
$988E: 29 51        AND #51
$9890: 80          .byte $80
$9891: 31 37        AND ($37),Y
$9893: 23          .byte $23
$9894: 50 34        BVC $98CA
$9896: 50 34        BVC $98CC
$9898: 29 61        AND #61
$989A: 29 61        AND #61
$989C: 47          .byte $47
$989D: 43          .byte $43
$989E: 47          .byte $47
$989F: 43          .byte $43
$98A0: 3E 35 29     ROL $2935,X
$98A3: 80          .byte $80
$98A4: D6 BF        DEC $BF,X
$98A6: B7          .byte $B7
$98A7: DF          .byte $DF
$98A8: B7          .byte $B7
$98A9: FF          .byte $FF
$98AA: DF          .byte $DF
$98AB: 21 D1        AND ($D1,X)
$98AD: EC 73 D1     CPX $D173      ; -> $D173
$98B0: 80          .byte $80
$98B1: 24 21        BIT $21
$98B3: 37          .byte $37
$98B4: 80          .byte $80
$98B5: 36 C0        ROL $C0,X
$98B7: D3          .byte $D3
$98B8: 00           BRK
$98B9: 3F          .byte $3F
$98BA: 30 E3        BMI $989F
$98BC: 60           RTS
$98BD: 32          .byte $32
$98BE: 80          .byte $80
$98BF: D1 FE        CMP ($FE),Y
$98C1: E2          .byte $E2
$98C2: 04          .byte $04
$98C3: D2          .byte $D2
$98C4: 0C          .byte $0C
$98C5: 08           PHP
$98C6: E2          .byte $E2
$98C7: 18           CLC
$98C8: D3          .byte $D3
$98C9: 10 01        BPL $98CC
$98CB: 03          .byte $03
$98CC: C0 20        CPY #20
$98CE: D2          .byte $D2
$98CF: FF          .byte $FF
$98D0: 83          .byte $83
$98D1: C0 20        CPY #20
$98D3: D3          .byte $D3
$98D4: FC          .byte $FC
$98D5: F8           SED
$98D6: 78           SEI
$98D7: 50 38        BVC $9911
$98D9: 4A           LSR
$98DA: D1 01        CMP ($01),Y
$98DC: 38           SEC
$98DD: 4A           LSR
$98DE: D1 01        CMP ($01),Y
$98E0: 3C          .byte $3C
$98E1: 3F          .byte $3F
$98E2: 2B          .byte $2B
$98E3: 3C          .byte $3C
$98E4: 3F          .byte $3F
$98E5: 2B          .byte $2B
$98E6: 30 34        BMI $991C
$98E8: 28           PLP
$98E9: 80          .byte $80
$98EA: 26 D1        ROL $D1
$98EC: 00           BRK
$98ED: 51 80        EOR ($80),Y
$98EF: D1 30        CMP ($30),Y
$98F1: E2          .byte $E2
$98F2: 20 51 B0     JSR $B051      ; -> $B051
$98F5: D2          .byte $D2
$98F6: 80          .byte $80
$98F7: F8           SED
$98F8: 31 C0        AND ($C0),Y
$98FA: 20 D2 F0     JSR $F0D2      ; -> $F0D2
$98FD: FE 80 D4     INC $D480,X
$9900: 3F          .byte $3F
$9901: 0F          .byte $0F
$9902: 03          .byte $03
$9903: 01 40        ORA ($40,X)
$9905: D4          .byte $D4
$9906: 3F          .byte $3F
$9907: 0F          .byte $0F
$9908: 03          .byte $03
$9909: 01 40        ORA ($40,X)
$990B: 2B          .byte $2B
$990C: 32          .byte $32
$990D: 30 2B        BMI $993A
$990F: 32          .byte $32
$9910: 30 D1        BMI $98E3
$9912: 03          .byte $03
$9913: 3A          .byte $3A
$9914: 2D 2E 80     AND $802E      ; -> $802E
$9917: 86 89        STX $89
$9919: D4          .byte $D4
$991A: 80          .byte $80
$991B: E0 F8        CPX #F8
$991D: FE 41 C0     INC $C041,X
$9920: D4          .byte $D4
$9921: 80          .byte $80
$9922: C0 E0        CPY #E0
$9924: F8           SED
$9925: 80          .byte $80
$9926: D1 1F        CMP ($1F),Y
$9928: 35 39        AND $39,X
$992A: D1 FF        CMP ($FF),Y
$992C: 80          .byte $80
$992D: D2          .byte $D2
$992E: FC          .byte $FC
$992F: FE 61 A0     INC $A061,X
$9932: D6 01        DEC $01,X
$9934: 81 C3        STA ($C3,X)
$9936: E3          .byte $E3
$9937: E7          .byte $E7
$9938: F7          .byte $F7
$9939: 80          .byte $80
$993A: 21 80        AND ($80,X)
$993C: 61 22        ADC ($22,X)
$993E: 60           RTS
$993F: 25 C1        AND $C1
$9941: 81 20        STA ($20,X)
$9943: 81 63        STA ($63,X)
$9945: 20 61 D2     JSR $D261      ; -> $D261
$9948: E1 CE        SBC ($CE,X)
$994A: 80          .byte $80
$994B: 61 E2        ADC ($E2,X)
$994D: E7          .byte $E7
$994E: 80          .byte $80
$994F: 61 D2        ADC ($D2,X)
$9951: 30 33        BMI $9986
$9953: 80          .byte $80
$9954: 61 D2        ADC ($D2,X)
$9956: 3C          .byte $3C
$9957: 99 80 61     STA $6180,Y
$995A: D2          .byte $D2
$995B: 3C          .byte $3C
$995C: 9C          .byte $9C
$995D: 80          .byte $80
$995E: 61 D2        ADC ($D2,X)
$9960: 0F          .byte $0F
$9961: E7          .byte $E7
$9962: 80          .byte $80
$9963: D4          .byte $D4
$9964: CE C1 E0     DEC $E0C1      ; -> $E0C1
$9967: F8           SED
$9968: E2          .byte $E2
$9969: CE D2 E0     DEC $E0D2      ; -> $E0D2
$996C: FF          .byte $FF
$996D: 80          .byte $80
$996E: D2          .byte $D2
$996F: 67          .byte $67
$9970: E7          .byte $E7
$9971: E4 67        CPX $67
$9973: D2          .byte $D2
$9974: F0 FF        BEQ $9975
$9976: 80          .byte $80
$9977: E2          .byte $E2
$9978: 33          .byte $33
$9979: D1 30        CMP ($30),Y
$997B: E3          .byte $E3
$997C: 33          .byte $33
$997D: D2          .byte $D2
$997E: 70 FF        BVS $997F
$9980: 80          .byte $80
$9981: E2          .byte $E2
$9982: 93          .byte $93
$9983: D1 33        CMP ($33),Y
$9985: E2          .byte $E2
$9986: 93          .byte $93
$9987: D3          .byte $D3
$9988: 99 3C FF     STA $FF3C,Y
$998B: 80          .byte $80
$998C: E5 CC        SBC $CC
$998E: D3          .byte $D3
$998F: 9C          .byte $9C
$9990: 3C          .byte $3C
$9991: FF          .byte $FF
$9992: 80          .byte $80
$9993: E3          .byte $E3
$9994: E7          .byte $E7
$9995: D1 0F        CMP ($0F),Y
$9997: E3          .byte $E3
$9998: E7          .byte $E7
$9999: D1 FF        CMP ($FF),Y
$999B: 80          .byte $80
$999C: 21 D1        AND ($D1,X)
$999E: F8           SED
$999F: 33          .byte $33
$99A0: 27          .byte $27
$99A1: 80          .byte $80
$99A2: 21 E3        AND ($E3,X)
$99A4: 38           SEC
$99A5: D1 18        CMP ($18),Y
$99A7: E2          .byte $E2
$99A8: 10 80        BPL $992A
$99AA: 21 E3        AND ($E3,X)
$99AC: 38           SEC
$99AD: D1 30        CMP ($30),Y
$99AF: E2          .byte $E2
$99B0: 10 80        BPL $9932
$99B2: 21 D2        AND ($D2,X)
$99B4: 21 61        AND ($61,X)
$99B6: 29 E2        AND #E2
$99B8: E1 80        SBC ($80,X)
$99BA: 61 22        ADC ($22,X)
$99BC: 80          .byte $80
$99BD: 61 D2        ADC ($D2,X)
$99BF: 1F          .byte $1F
$99C0: 0F          .byte $0F
$99C1: 80          .byte $80
$99C2: 21 47        AND ($47,X)
$99C4: D1 80        CMP ($80),Y
$99C6: 90 21        BCC $99E9
$99C8: 5E D1 1C     LSR $1CD1,X
$99CB: 80          .byte $80
$99CC: 61 D1        ADC ($D1,X)
$99CE: 03          .byte $03
$99CF: 90 61        BCC $9A32
$99D1: D2          .byte $D2
$99D2: E1 F1        SBC ($F1,X)
$99D4: 80          .byte $80
$99D5: 61 E2        ADC ($E2,X)
$99D7: 81 80        STA ($80,X)
$99D9: 61 D2        ADC ($D2,X)
$99DB: 0C          .byte $0C
$99DC: 08           PHP
$99DD: 80          .byte $80
$99DE: 61 D2        ADC ($D2,X)
$99E0: 07          .byte $07
$99E1: 03          .byte $03
$99E2: 80          .byte $80
$99E3: 21 D3        AND ($D3,X)
$99E5: C0 80        CPY #80
$99E7: 04          .byte $04
$99E8: E2          .byte $E2
$99E9: 0E D1 FE     ASL $FED1      ; -> $FED1
$99EC: 80          .byte $80
$99ED: 31 E2        AND ($E2),Y
$99EF: 3C          .byte $3C
$99F0: E3          .byte $E3
$99F1: 18           CLC
$99F2: 80          .byte $80
$99F3: 21 D3        AND ($D3,X)
$99F5: 07          .byte $07
$99F6: 01 21        ORA ($21,X)
$99F8: E3          .byte $E3
$99F9: 70 80        BVS $997B
$99FB: 21 D3        AND ($D3,X)
$99FD: F8           SED
$99FE: E0 E1        CPX #E1
$9A00: E3          .byte $E3
$9A01: C3          .byte $C3
$9A02: 80          .byte $80
$9A03: 21 D3        AND ($D3,X)
$9A05: 3F          .byte $3F
$9A06: 0F          .byte $0F
$9A07: 0E E2 86     ASL $86E2      ; -> $86E2
$9A0A: D1 87        CMP ($87),Y
$9A0C: 80          .byte $80
$9A0D: 21 D3        AND ($D3,X)
$9A0F: 81 00        STA ($00,X)
$9A11: 08           PHP
$9A12: E2          .byte $E2
$9A13: 1C          .byte $1C
$9A14: D1 FC        CMP ($FC),Y
$9A16: 80          .byte $80
$9A17: 31 29        AND ($29),Y
$9A19: 35 80        AND $80,X
$9A1B: 27          .byte $27
$9A1C: 61 80        ADC ($80,X)
$9A1E: E2          .byte $E2
$9A1F: 11 24        ORA ($24),Y
$9A21: D1 03        CMP ($03),Y
$9A23: E3          .byte $E3
$9A24: 83          .byte $83
$9A25: 80          .byte $80
$9A26: D2          .byte $D2
$9A27: 10 11        BPL $9A3A
$9A29: 34          .byte $34
$9A2A: E3          .byte $E3
$9A2B: 83          .byte $83
$9A2C: 80          .byte $80
$9A2D: E8           INX
$9A2E: E1 80        SBC ($80,X)
$9A30: D1 C1        CMP ($C1),Y
$9A32: E7          .byte $E7
$9A33: C3          .byte $C3
$9A34: 80          .byte $80
$9A35: E6 86        INC $86
$9A37: E2          .byte $E2
$9A38: 87          .byte $87
$9A39: 80          .byte $80
$9A3A: D1 0C        CMP ($0C),Y
$9A3C: E5 1E        SBC $1E
$9A3E: D1 0C        CMP ($0C),Y
$9A40: 90 D1        BCC $9A13
$9A42: 1C          .byte $1C
$9A43: E5 18        SBC $18
$9A45: E2          .byte $E2
$9A46: 1C          .byte $1C
$9A47: 80          .byte $80
$9A48: D1 30        CMP ($30),Y
$9A4A: E5 78        SBC $78
$9A4C: D1 30        CMP ($30),Y
$9A4E: 90 D1        BCC $9A21
$9A50: F0 E2        BEQ $9A34
$9A52: 70 E3        BVS $9A37
$9A54: 78           SEI
$9A55: 23          .byte $23
$9A56: 80          .byte $80
$9A57: D1 81        CMP ($81),Y
$9A59: 20 E4 10     JSR $10E4
$9A5C: D1 18        CMP ($18),Y
$9A5E: 80          .byte $80
$9A5F: E3          .byte $E3
$9A60: 10 D2        BPL $9A34
$9A62: 18           CLC
$9A63: 3E E2 30     ROL $30E2,X
$9A66: D1 78        CMP ($78),Y
$9A68: 80          .byte $80
$9A69: D8           CLD
$9A6A: C1 E1        CMP ($E1,X)
$9A6C: 0F          .byte $0F
$9A6D: 03          .byte $03
$9A6E: 01 E1        ORA ($E1,X)
$9A70: 61 03        ADC ($03,X)
$9A72: 80          .byte $80
$9A73: D7          .byte $D7
$9A74: FC          .byte $FC
$9A75: F8           SED
$9A76: F0 E0        BEQ $9A58
$9A78: C1 83        CMP ($83,X)
$9A7A: 07          .byte $07
$9A7B: 90 D1        BCC $9A4E
$9A7D: 18           CLC
$9A7E: E2          .byte $E2
$9A7F: 38           SEC
$9A80: D1 78        CMP ($78),Y
$9A82: 2C D2 FC     BIT $FCD2      ; -> $FCD2
$9A85: 1C          .byte $1C
$9A86: 80          .byte $80
$9A87: E6 70        INC $70
$9A89: D2          .byte $D2
$9A8A: 21 01        AND ($01,X)
$9A8C: 80          .byte $80
$9A8D: E6 C3        INC $C3
$9A8F: D2          .byte $D2
$9A90: E1 E0        SBC ($E0,X)
$9A92: 80          .byte $80
$9A93: E6 87        INC $87
$9A95: E2          .byte $E2
$9A96: 0E 80 D7     ASL $D780      ; -> $D780
$9A99: F8           SED
$9A9A: F0 E0        BEQ $9A7C
$9A9C: C0 83        CPY #83
$9A9E: 07          .byte $07
$9A9F: 0F          .byte $0F
$9AA0: 90 D1        BCC $9A73
$9AA2: 3F          .byte $3F
$9AA3: 29 41        AND #41
$9AA5: D1 3F        CMP ($3F),Y
$9AA7: 80          .byte $80
$9AA8: D1 83        CMP ($83),Y
$9AAA: 71 80        ADC ($80),Y
$9AAC: D1 87        CMP ($87),Y
$9AAE: 71 80        ADC ($80),Y
$9AB0: D1 E1        CMP ($E1),Y
$9AB2: 71 80        ADC ($80),Y
$9AB4: D1 C3        CMP ($C3),Y
$9AB6: 71 80        ADC ($80),Y
$9AB8: D1 C0        CMP ($C0),Y
$9ABA: 71 70        ADC ($70),Y
$9ABC: D2          .byte $D2
$9ABD: 01 1F        ORA ($1F,X)
$9ABF: 71 70        ADC ($70),Y
$9AC1: D2          .byte $D2
$9AC2: E0 03        CPX #03
$9AC4: 71 80        ADC ($80),Y
$9AC6: D1 FC        CMP ($FC),Y
$9AC8: 71 80        ADC ($80),Y
$9ACA: D1 38        CMP ($38),Y
$9ACC: 71 70        ADC ($70),Y
$9ACE: D2          .byte $D2
$9ACF: 02          .byte $02
$9AD0: 7C          .byte $7C
$9AD1: 71 80        ADC ($80),Y
$9AD3: D1 07        CMP ($07),Y
$9AD5: 71 70        ADC ($70),Y
$9AD7: D1 C0        CMP ($C0),Y
$9AD9: 81 70        STA ($70,X)
$9ADB: D2          .byte $D2
$9ADC: 01 00        ORA ($00,X)
$9ADE: 71 70        ADC ($70),Y
$9AE0: D2          .byte $D2
$9AE1: C0 1F        CPY #1F
$9AE3: 71 70        ADC ($70),Y
$9AE5: D2          .byte $D2
$9AE6: 71 07        ADC ($07),Y
$9AE8: 71 70        ADC ($70),Y
$9AEA: D2          .byte $D2
$9AEB: C7          .byte $C7
$9AEC: F8           SED
$9AED: 71 70        ADC ($70),Y
$9AEF: D2          .byte $D2
$9AF0: 1C          .byte $1C
$9AF1: 3E 71 70     ROL $7071,X
$9AF4: D2          .byte $D2
$9AF5: 01 00        ORA ($00,X)
$9AF7: 71 70        ADC ($70),Y
$9AF9: D2          .byte $D2
$9AFA: C7          .byte $C7
$9AFB: 3F          .byte $3F
$9AFC: 71 70        ADC ($70),Y
$9AFE: D1 1C        CMP ($1C),Y
$9B00: 81 70        STA ($70,X)
$9B02: D1 70        CMP ($70),Y
$9B04: 81 E6        STA ($E6,X)
$9B06: 02          .byte $02
$9B07: D2          .byte $D2
$9B08: 01 00        ORA ($00,X)
$9B0A: 81 D3        STA ($D3,X)
$9B0C: 20 00 03     JSR $0300
$9B0F: E2          .byte $E2
$9B10: 04          .byte $04
$9B11: D3          .byte $D3
$9B12: 24 C3        BIT $C3
$9B14: 00           BRK
$9B15: 81 20        STA ($20,X)
$9B17: D1 3C        CMP ($3C),Y
$9B19: E3          .byte $E3
$9B1A: 92          .byte $92
$9B1B: D2          .byte $D2
$9B1C: 1C          .byte $1C
$9B1D: 10 81        BPL $9AA0
$9B1F: 20 D6 EF     JSR $EFD6      ; -> $EFD6
$9B22: 49 51        EOR #51
$9B24: 31 23        AND ($23),Y
$9B26: 20 81 20     JSR $2081
$9B29: D2          .byte $D2
$9B2A: 66 82        ROR $82
$9B2C: E2          .byte $E2
$9B2D: 02          .byte $02
$9B2E: D2          .byte $D2
$9B2F: 87          .byte $87
$9B30: 00           BRK
$9B31: 81 20        STA ($20,X)
$9B33: D6 0F        DEC $0F,X
$9B35: 12          .byte $12
$9B36: 0C          .byte $0C
$9B37: 10 1E        BPL $9B57
$9B39: 11 81        ORA ($81),Y
$9B3B: E2          .byte $E2
$9B3C: 40           RTI
$9B3D: D1 71        CMP ($71),Y
$9B3F: E3          .byte $E3
$9B40: 48           PHA
$9B41: D2          .byte $D2
$9B42: EC 00 81     CPX $8100      ; -> $8100
$9B45: D8           CLD
$9B46: 82          .byte $82
$9B47: 84 C5        STY $C5
$9B49: 85 84        STA $84
$9B4B: 82          .byte $82
$9B4C: 61 00        ADC ($00,X)
$9B4E: 81 D2        STA ($D2,X)
$9B50: 20 90 E2     JSR $E290      ; -> $E290
$9B53: 10 D4        BPL $9B29
$9B55: 90 20        BCC $9B77
$9B57: C0 00        CPY #00
$9B59: 81 E2        STA ($E2,X)
$9B5B: 8A           TXA
$9B5C: D6 12        DEC $12,X
$9B5E: 22          .byte $22
$9B5F: 42          .byte $42
$9B60: 82          .byte $82
$9B61: F9 00 81     SBC $8100,Y
$9B64: E6 28        INC $28
$9B66: D2          .byte $D2
$9B67: C7          .byte $C7
$9B68: 00           BRK
$9B69: 81 E6        STA ($E6,X)
$9B6B: A2 D2        LDX #D2
$9B6D: 1C          .byte $1C
$9B6E: 00           BRK
$9B6F: 81 E2        STA ($E2,X)
$9B71: 02          .byte $02
$9B72: D1 F8        CMP ($F8),Y
$9B74: F4          .byte $F4
$9B75: 00           BRK
$9B76: D1 00        CMP ($00),Y
$9B78: 81 E2        STA ($E2,X)
$9B7A: 28           PLP
$9B7B: D2          .byte $D2
$9B7C: 48           PHA
$9B7D: 88           DEY
$9B7E: E2          .byte $E2
$9B7F: 08           PHP
$9B80: D2          .byte $D2
$9B81: E7          .byte $E7
$9B82: 00           BRK
$9B83: 81 E2        STA ($E2,X)
$9B85: 88           DEY
$9B86: D6 10        DEC $10,X
$9B88: 20 40 80     JSR $8040      ; -> $8040
$9B8B: F8           SED
$9B8C: 00           BRK
$9B8D: 81 D1        STA ($D1,X)
$9B8F: 38           SEC
$9B90: 70 81        BVS $9B13
$9B92: D1 C0        CMP ($C0),Y
$9B94: 70 81        BVS $9B17
$9B96: D1 0E        CMP ($0E),Y
$9B98: 70 00        BVS $9B9A
$9B9A: 00           BRK
$9B9B: 00           BRK
$9B9C: 00           BRK
$9B9D: 00           BRK
$9B9E: 00           BRK
$9B9F: 00           BRK
$9BA0: 00           BRK
$9BA1: 00           BRK
$9BA2: 00           BRK
$9BA3: 00           BRK
$9BA4: 00           BRK
$9BA5: 00           BRK
$9BA6: 00           BRK
$9BA7: 55 11        EOR $11,X
$9BA9: 00           BRK
$9BAA: 00           BRK
$9BAB: 00           BRK
$9BAC: A0 00        LDY #00
$9BAE: 00           BRK
$9BAF: 44          .byte $44
$9BB0: 11 00        ORA ($00),Y
$9BB2: 00           BRK
$9BB3: 00           BRK
$9BB4: AA           TAX
$9BB5: AA           TAX
$9BB6: AA           TAX
$9BB7: 44          .byte $44
$9BB8: 11 00        ORA ($00),Y
$9BBA: 00           BRK
$9BBB: 44          .byte $44
$9BBC: 50 50        BVC $9C0E
$9BBE: 58           CLI
$9BBF: 54          .byte $54
$9BC0: 11 00        ORA ($00),Y
$9BC2: 00           BRK
$9BC3: 00           BRK
$9BC4: 05 05        ORA $05
$9BC6: 05 05        ORA $05
$9BC8: 01 00        ORA ($00,X)
$9BCA: 00           BRK
$9BCB: 00           BRK
$9BCC: 00           BRK
$9BCD: 00           BRK
$9BCE: 00           BRK
$9BCF: 00           BRK
$9BD0: 00           BRK
$9BD1: 00           BRK
$9BD2: 8A           TXA
$9BD3: EA           NOP
$9BD4: 1A          .byte $1A
$9BD5: 0A           ASL
$9BD6: FA          .byte $FA
$9BD7: CA           DEX
$9BD8: 6A           ROR
$9BD9: 4A           LSR
$9BDA: 00           BRK
$9BDB: 3C          .byte $3C
$9BDC: 9E          .byte $9E
$9BDD: A0 29        LDY #29
$9BDF: 28           PLP
$9BE0: 33          .byte $33
$9BE1: 16 98        ASL $98,X
$9BE3: 1B          .byte $1B
$9BE4: 4D D7 F5     EOR $F5D7      ; -> $F5D7
$9BE7: 01 02        ORA ($02,X)
$9BE9: 03          .byte $03
$9BEA: C0 C0        CPY #C0
$9BEC: B0 F4        BCS $9BE2
$9BEE: 01 20        ORA ($20,X)
$9BF0: D1 05        CMP ($05),Y
$9BF2: C0 C0        CPY #C0
$9BF4: F7          .byte $F7
$9BF5: 06 C0        ASL $C0
$9BF7: C0 D1        CPY #D1
$9BF9: 00           BRK
$9BFA: F7          .byte $F7
$9BFB: 0D C0 C0     ORA $C0C0      ; -> $C0C0
$9BFE: C0 C0        CPY #C0
$9C00: C0 60        CPY #60
$9C02: D2          .byte $D2
$9C03: 14          .byte $14
$9C04: 15 80        ORA $80,X
$9C06: 37          .byte $37
$9C07: C0 70        CPY #70
$9C09: F4          .byte $F4
$9C0A: 17          .byte $17
$9C0B: 60           RTS
$9C0C: 29 D1        AND #D1
$9C0E: 1C          .byte $1C
$9C0F: C0 60        CPY #60
$9C11: FB          .byte $FB
$9C12: 1D 20 D2     ORA $D220,X
$9C15: 28           PLP
$9C16: 29 C0        AND #C0
$9C18: 50 FA        BVC $9C14
$9C1A: 2A           ROL
$9C1B: D5 33        CMP $33,X
$9C1D: 34          .byte $34
$9C1E: 00           BRK
$9C1F: 28           PLP
$9C20: 29 C0        AND #C0
$9C22: 50 FE        BVC $9C22
$9C24: 35 D1        AND $D1,X
$9C26: 29 C0        AND #C0
$9C28: 40           RTI
$9C29: F8           SED
$9C2A: 43          .byte $43
$9C2B: D1 3C        CMP ($3C),Y
$9C2D: F6 4B        INC $4B,X
$9C2F: D1 29        CMP ($29),Y
$9C31: C0 40        CPY #40
$9C33: FF          .byte $FF
$9C34: 51 D1        EOR ($D1),Y
$9C36: 29 C0        AND #C0
$9C38: 30 FF        BMI $9C39
$9C3A: 60           RTS
$9C3B: D2          .byte $D2
$9C3C: 28           PLP
$9C3D: 6F          .byte $6F
$9C3E: C0 40        CPY #40
$9C40: F7          .byte $F7
$9C41: 70 D1        BVS $9C14
$9C43: 3C          .byte $3C
$9C44: F3          .byte $F3
$9C45: 77          .byte $77
$9C46: D5 33        CMP $33,X
$9C48: 7A          .byte $7A
$9C49: 00           BRK
$9C4A: 28           PLP
$9C4B: 7B          .byte $7B
$9C4C: C0 50        CPY #50
$9C4E: FA          .byte $FA
$9C4F: 7C          .byte $7C
$9C50: D5 33        CMP $33,X
$9C52: 86 00        STX $00
$9C54: 28           PLP
$9C55: 87          .byte $87
$9C56: C0 60        CPY #60
$9C58: F7          .byte $F7
$9C59: 88           DEY
$9C5A: D3          .byte $D3
$9C5B: 4D 8F 90     EOR $908F      ; -> $908F
$9C5E: 20 D2 28     JSR $28D2
$9C61: 29 C0        AND #C0
$9C63: 80          .byte $80
$9C64: F4          .byte $F4
$9C65: 91 D1        STA ($D1),Y
$9C67: 33          .byte $33
$9C68: F3          .byte $F3
$9C69: 95 20        STA $20,X
$9C6B: D2          .byte $D2
$9C6C: 28           PLP
$9C6D: 29 C0        AND #C0
$9C6F: 20 D1 98     JSR $98D1      ; -> $98D1
$9C72: 90 D4        BCC $9C48
$9C74: 99 9A 33     STA $339A,Y
$9C77: 9B          .byte $9B
$9C78: 20 D2 28     JSR $28D2
$9C7B: 29 C0        AND #C0
$9C7D: 20 D1 98     JSR $98D1      ; -> $98D1
$9C80: A0 D2        LDY #D2
$9C82: 9C          .byte $9C
$9C83: 9D 30 D2     STA $D230,X
$9C86: 28           PLP
$9C87: 29 C0        AND #C0
$9C89: 20 D1 98     JSR $98D1      ; -> $98D1
$9C8C: C2          .byte $C2
$9C8D: 32          .byte $32
$9C8E: D2          .byte $D2
$9C8F: 9F          .byte $9F
$9C90: 29 C0        AND #C0
$9C92: 40           RTI
$9C93: C3          .byte $C3
$9C94: 33          .byte $33
$9C95: D1 A1        CMP ($A1),Y
$9C97: C0 F6        CPY #F6
$9C99: A2 C0        LDX #C0
$9C9B: C0 20        CPY #20
$9C9D: F6 A8        INC $A8,X
$9C9F: C0 C0        CPY #C0
$9CA1: 40           RTI
$9CA2: FD AE D1     SBC $D1AE,X
$9CA5: 00           BRK
$9CA6: F7          .byte $F7
$9CA7: BB          .byte $BB
$9CA8: B0 FD        BCS $9CA7
$9CAA: C2          .byte $C2
$9CAB: D1 00        CMP ($00),Y
$9CAD: F7          .byte $F7
$9CAE: CF          .byte $CF
$9CAF: C0 F4        CPY #F4
$9CB1: D6 D1        DEC $D1,X
$9CB3: D7          .byte $D7
$9CB4: F0 DA        BEQ $9C90
$9CB6: C0 40        CPY #40
$9CB8: FE EA D2     INC $D2EA,X
$9CBB: F5 F8        SBC $F8,X
$9CBD: C0 60        CPY #60
$9CBF: D4          .byte $D4
$9CC0: F9 FA 00     SBC $00FA,Y
$9CC3: FB          .byte $FB
$9CC4: C0 C0        CPY #C0
$9CC6: C0 90        CPY #90
$9CC8: C1 C1        CMP ($C1,X)
$9CCA: 81 00        STA ($00,X)
$9CCC: 0F          .byte $0F
$9CCD: 20 16 1A     JSR $1A16
$9CD0: 0F          .byte $0F
$9CD1: 20 27 17     JSR $1727
$9CD4: 0F          .byte $0F
$9CD5: 20 02 38     JSR $3802
$9CD8: 0F          .byte $0F
$9CD9: 0C          .byte $0C
$9CDA: 0F          .byte $0F
$9CDB: 0F          .byte $0F
$9CDC: EE 0B 02     INC $020B
$9CDF: EE 0F 02     INC $020F
$9CE2: EE 13 02     INC $0213
$9CE5: EE 17 02     INC $0217
$9CE8: EE 1B 02     INC $021B
$9CEB: EE 1F 02     INC $021F
$9CEE: EE 23 02     INC $0223
$9CF1: A5 02        LDA $02
$9CF3: D0 26        BNE $9D1B
$9CF5: AD 27 02     LDA $0227
$9CF8: C9 C8        CMP #C8
$9CFA: 90 02        BCC $9CFE
$9CFC: E6 02        INC $02
$9CFE: AD 27 02     LDA $0227
$9D01: 18           CLC
$9D02: 69 02        ADC #02
$9D04: 8D 27 02     STA $0227
$9D07: 8D 2F 02     STA $022F
$9D0A: 69 08        ADC #08
$9D0C: 8D A3 02     STA $02A3
$9D0F: 8D A7 02     STA $02A7
$9D12: 69 08        ADC #08
$9D14: 8D 2B 02     STA $022B
$9D17: 8D 33 02     STA $0233
$9D1A: 60           RTS
$9D1B: AD 27 02     LDA $0227
$9D1E: C9 3C        CMP #3C
$9D20: B0 02        BCS $9D24
$9D22: C6 02        DEC $02
$9D24: AD 27 02     LDA $0227
$9D27: 38           SEC
$9D28: E9 02        SBC #02
$9D2A: 8D 27 02     STA $0227
$9D2D: 8D 2F 02     STA $022F
$9D30: 18           CLC
$9D31: 69 08        ADC #08
$9D33: 8D A3 02     STA $02A3
$9D36: 8D A7 02     STA $02A7
$9D39: 69 08        ADC #08
$9D3B: 8D 2B 02     STA $022B
$9D3E: 8D 33 02     STA $0233
$9D41: 60           RTS
$9D42: A9 40        LDA #40
$9D44: 8D 00 01     STA $0100
$9D47: A5 C0        LDA $C0
$9D49: 85 C1        STA $C1
$9D4B: A9 AD        LDA #AD
$9D4D: 85 C2        STA $C2
$9D4F: A9 9D        LDA #9D
$9D51: 85 C3        STA $C3
$9D53: A9 00        LDA #00
$9D55: 8D 0F 01     STA $010F
$9D58: A9 40        LDA #40
$9D5A: 8D 0E 01     STA $010E
$9D5D: A9 1F        LDA #1F
$9D5F: 8D 06 01     STA $0106
$9D62: A9 A0        LDA #A0
$9D64: 8D 07 01     STA $0107
$9D67: 20 21 06     JSR $0621
$9D6A: A9 40        LDA #40
$9D6C: 8D 00 01     STA $0100
$9D6F: A5 C0        LDA $C0
$9D71: 85 C1        STA $C1
$9D73: A9 ED        LDA #ED
$9D75: 85 C2        STA $C2
$9D77: A9 9D        LDA #9D
$9D79: 85 C3        STA $C3
$9D7B: A9 00        LDA #00
$9D7D: 8D 0F 01     STA $010F
$9D80: A9 03        LDA #03
$9D82: 8D 0E 01     STA $010E
$9D85: A9 3F        LDA #3F
$9D87: 8D 06 01     STA $0106
$9D8A: A9 1D        LDA #1D
$9D8C: 8D 07 01     STA $0107
$9D8F: 20 21 06     JSR $0621
$9D92: A9 18        LDA #18
$9D94: 8D 00 01     STA $0100
$9D97: 20 21 06     JSR $0621
$9D9A: A9 03        LDA #03
$9D9C: 8D 02 02     STA $0202
$9D9F: 8D 06 02     STA $0206
$9DA2: A9 FA        LDA #FA
$9DA4: 8D 01 02     STA $0201
$9DA7: A9 FB        LDA #FB
$9DA9: 8D 05 02     STA $0205
$9DAC: 60           RTS
$9DAD: 00           BRK
$9DAE: 00           BRK
$9DAF: 40           RTI
$9DB0: 60           RTS
$9DB1: 70 78        BVS $9E2B
$9DB3: 7C          .byte $7C
$9DB4: 78           SEI
$9DB5: 80          .byte $80
$9DB6: C0 A0        CPY #A0
$9DB8: 90 88        BCC $9D42
$9DBA: 84 82        STY $82
$9DBC: 87          .byte $87
$9DBD: 70 10        BVS $9DCF
$9DBF: 08           PHP
$9DC0: 00           BRK
$9DC1: 04          .byte $04
$9DC2: 00           BRK
$9DC3: 02          .byte $02
$9DC4: 00           BRK
$9DC5: 88           DEY
$9DC6: E8           INX
$9DC7: 94 0C        STY $0C,X
$9DC9: 0A           ASL
$9DCA: 06 04        ASL $04
$9DCC: 00           BRK
$9DCD: 00           BRK
$9DCE: 00           BRK
$9DCF: 18           CLC
$9DD0: 18           CLC
$9DD1: 3C          .byte $3C
$9DD2: 3C          .byte $3C
$9DD3: 7E 7E 18     ROR $187E,X
$9DD6: 18           CLC
$9DD7: 24 24        BIT $24
$9DD9: 42          .byte $42
$9DDA: 42          .byte $42
$9DDB: 81 81        STA ($81,X)
$9DDD: 18           CLC
$9DDE: 18           CLC
$9DDF: 18           CLC
$9DE0: 18           CLC
$9DE1: 18           CLC
$9DE2: 18           CLC
$9DE3: 18           CLC
$9DE4: 00           BRK
$9DE5: E7          .byte $E7
$9DE6: 24 24        BIT $24
$9DE8: 24 24        BIT $24
$9DEA: 24 24        BIT $24
$9DEC: 3C          .byte $3C
$9DED: 30 0E        BMI $9DFD
$9DEF: 10 A9        BPL $9D9A
$9DF1: 40           RTI
$9DF2: 8D 00 01     STA $0100
$9DF5: A5 C0        LDA $C0
$9DF7: 85 C1        STA $C1
$9DF9: A9 D4        LDA #D4
$9DFB: 85 C2        STA $C2
$9DFD: A9 9E        LDA #9E
$9DFF: 85 C3        STA $C3
$9E01: A9 00        LDA #00
$9E03: 8D 0F 01     STA $010F
$9E06: A9 A0        LDA #A0
$9E08: 8D 0E 01     STA $010E
$9E0B: A9 10        LDA #10
$9E0D: 8D 06 01     STA $0106
$9E10: A9 00        LDA #00
$9E12: 8D 07 01     STA $0107
$9E15: 20 21 06     JSR $0621
$9E18: A9 40        LDA #40
$9E1A: 8D 00 01     STA $0100
$9E1D: A5 C0        LDA $C0
$9E1F: 85 C1        STA $C1
$9E21: A9 74        LDA #74
$9E23: 85 C2        STA $C2
$9E25: A9 9F        LDA #9F
$9E27: 85 C3        STA $C3
$9E29: A9 00        LDA #00
$9E2B: 8D 0F 01     STA $010F
$9E2E: A9 07        LDA #07
$9E30: 8D 0E 01     STA $010E
$9E33: A9 3F        LDA #3F
$9E35: 8D 06 01     STA $0106
$9E38: A9 11        LDA #11
$9E3A: 8D 07 01     STA $0107
$9E3D: 20 21 06     JSR $0621
$9E40: A9 18        LDA #18
$9E42: 8D 00 01     STA $0100
$9E45: 20 21 06     JSR $0621
$9E48: A9 00        LDA #00
$9E4A: 8D 08 01     STA $0108
$9E4D: 8D 12 01     STA $0112
$9E50: A2 00        LDX #00
$9E52: A9 E7        LDA #E7
$9E54: 9D 08 02     STA $0208,X
$9E57: AD 12 01     LDA $0112
$9E5A: 9D 09 02     STA $0209,X
$9E5D: EE 12 01     INC $0112
$9E60: A9 00        LDA #00
$9E62: 9D 0A 02     STA $020A,X
$9E65: AD 08 01     LDA $0108
$9E68: 9D 0B 02     STA $020B,X
$9E6B: 18           CLC
$9E6C: 69 08        ADC #08
$9E6E: 8D 08 01     STA $0108
$9E71: E8           INX
$9E72: E8           INX
$9E73: E8           INX
$9E74: E8           INX
$9E75: E0 1C        CPX #1C
$9E77: 90 D9        BCC $9E52
$9E79: A2 07        LDX #07
$9E7B: 8E 25 02     STX $0225
$9E7E: 8E 2D 02     STX $022D
$9E81: A2 08        LDX #08
$9E83: 8E 29 02     STX $0229
$9E86: 8E 31 02     STX $0231
$9E89: A2 09        LDX #09
$9E8B: 8E A1 02     STX $02A1
$9E8E: 8E A5 02     STX $02A5
$9E91: A9 B8        LDA #B8
$9E93: 8D 24 02     STA $0224
$9E96: 8D 28 02     STA $0228
$9E99: 8D A0 02     STA $02A0
$9E9C: A9 C0        LDA #C0
$9E9E: 8D 2C 02     STA $022C
$9EA1: 8D 30 02     STA $0230
$9EA4: 8D A4 02     STA $02A4
$9EA7: A9 00        LDA #00
$9EA9: 8D 27 02     STA $0227
$9EAC: 8D 2F 02     STA $022F
$9EAF: A9 08        LDA #08
$9EB1: 8D A3 02     STA $02A3
$9EB4: 8D A7 02     STA $02A7
$9EB7: A9 10        LDA #10
$9EB9: 8D 2B 02     STA $022B
$9EBC: 8D 33 02     STA $0233
$9EBF: A9 21        LDA #21
$9EC1: 8D 26 02     STA $0226
$9EC4: 8D 2A 02     STA $022A
$9EC7: 8D 2E 02     STA $022E
$9ECA: 8D 32 02     STA $0232
$9ECD: 8D A2 02     STA $02A2
$9ED0: 8D A6 02     STA $02A6
$9ED3: 60           RTS
$9ED4: B7          .byte $B7
$9ED5: 7D 6F BA     ADC $BA6F,X
$9ED8: 7F          .byte $7F
$9ED9: AB          .byte $AB
$9EDA: FD 77 BF     SBC $BF77,X
$9EDD: 7F          .byte $7F
$9EDE: 7F          .byte $7F
$9EDF: BF          .byte $BF
$9EE0: 7F          .byte $7F
$9EE1: BF          .byte $BF
$9EE2: FF          .byte $FF
$9EE3: 7F          .byte $7F
$9EE4: A0 01        LDY #01
$9EE6: 40           RTI
$9EE7: 00           BRK
$9EE8: A0 01        LDY #01
$9EEA: 20 41 FF     JSR $FF41      ; -> $FF41
$9EED: FE FF FF     INC $FFFF,X
$9EF0: FF          .byte $FF
$9EF1: FE FF FE     INC $FEFF,X
$9EF4: 1F          .byte $1F
$9EF5: 57          .byte $57
$9EF6: 1B          .byte $1B
$9EF7: 9F          .byte $9F
$9EF8: 0B          .byte $0B
$9EF9: 1F          .byte $1F
$9EFA: 57          .byte $57
$9EFB: 1D E0 A8     ORA $A8E0,X
$9EFE: E4 60        CPX $60
$9F00: F4          .byte $F4
$9F01: E0 A8        CPX #A8
$9F03: E2          .byte $E2
$9F04: FF          .byte $FF
$9F05: FF          .byte $FF
$9F06: FF          .byte $FF
$9F07: FF          .byte $FF
$9F08: FF          .byte $FF
$9F09: FF          .byte $FF
$9F0A: FF          .byte $FF
$9F0B: FF          .byte $FF
$9F0C: 00           BRK
$9F0D: 00           BRK
$9F0E: 00           BRK
$9F0F: 00           BRK
$9F10: 00           BRK
$9F11: 00           BRK
$9F12: 00           BRK
$9F13: 00           BRK
$9F14: B9 F2 B8     LDA $B8F2,Y
$9F17: ED BA F8     SBC $F8BA      ; -> $F8BA
$9F1A: ED B8 46     SBC $46B8
$9F1D: 0D 47 12     ORA $1247
$9F20: 45 07        EOR $07
$9F22: 12          .byte $12
$9F23: 47          .byte $47
$9F24: 05 80        ORA $80
$9F26: 02          .byte $02
$9F27: 00           BRK
$9F28: 05 80        ORA $80
$9F2A: 04          .byte $04
$9F2B: 82          .byte $82
$9F2C: FF          .byte $FF
$9F2D: 7F          .byte $7F
$9F2E: FF          .byte $FF
$9F2F: FF          .byte $FF
$9F30: FF          .byte $FF
$9F31: 7F          .byte $7F
$9F32: FF          .byte $FF
$9F33: 7F          .byte $7F
$9F34: EF          .byte $EF
$9F35: BE F5 5E     LDX $5EF5,Y
$9F38: FF          .byte $FF
$9F39: D5 BE        CMP $BE,X
$9F3B: EF          .byte $EF
$9F3C: FF          .byte $FF
$9F3D: FE FD FE     INC $FEFD,X
$9F40: FF          .byte $FF
$9F41: FD FE FF     SBC $FFFE,X
$9F44: C7          .byte $C7
$9F45: C7          .byte $C7
$9F46: C7          .byte $C7
$9F47: C7          .byte $C7
$9F48: C7          .byte $C7
$9F49: C7          .byte $C7
$9F4A: C7          .byte $C7
$9F4B: C7          .byte $C7
$9F4C: F8           SED
$9F4D: F8           SED
$9F4E: F8           SED
$9F4F: F8           SED
$9F50: F8           SED
$9F51: F8           SED
$9F52: F8           SED
$9F53: F8           SED
$9F54: E3          .byte $E3
$9F55: E3          .byte $E3
$9F56: E3          .byte $E3
$9F57: E3          .byte $E3
$9F58: E3          .byte $E3
$9F59: E3          .byte $E3
$9F5A: E3          .byte $E3
$9F5B: E3          .byte $E3
$9F5C: 1F          .byte $1F
$9F5D: 1F          .byte $1F
$9F5E: 1F          .byte $1F
$9F5F: 1F          .byte $1F
$9F60: 1F          .byte $1F
$9F61: 1F          .byte $1F
$9F62: 1F          .byte $1F
$9F63: 1F          .byte $1F
$9F64: FF          .byte $FF
$9F65: FF          .byte $FF
$9F66: FF          .byte $FF
$9F67: FF          .byte $FF
$9F68: FF          .byte $FF
$9F69: FF          .byte $FF
$9F6A: FF          .byte $FF
$9F6B: FF          .byte $FF
$9F6C: 00           BRK
$9F6D: 00           BRK
$9F6E: 00           BRK
$9F6F: 00           BRK
$9F70: 00           BRK
$9F71: 00           BRK
$9F72: 00           BRK
$9F73: 00           BRK
$9F74: 32          .byte $32
$9F75: 22          .byte $22
$9F76: 12          .byte $12
$9F77: 0F          .byte $0F
$9F78: 27          .byte $27
$9F79: 17          .byte $17
$9F7A: 07          .byte $07
$9F7B: A5 02        LDA $02
$9F7D: C5 03        CMP $03
$9F7F: F0 4B        BEQ $9FCC
$9F81: A5 03        LDA $03
$9F83: 0A           ASL
$9F84: AA           TAX
$9F85: 18           CLC
$9F86: 69 CD        ADC #CD
$9F88: 85 C2        STA $C2
$9F8A: A9 9F        LDA #9F
$9F8C: 69 00        ADC #00
$9F8E: 85 C3        STA $C3
$9F90: 20 A2 9F     JSR $9FA2      ; -> $9FA2
$9F93: A5 02        LDA $02
$9F95: 0A           ASL
$9F96: AA           TAX
$9F97: 18           CLC
$9F98: 69 D7        ADC #D7
$9F9A: 85 C2        STA $C2
$9F9C: A9 9F        LDA #9F
$9F9E: 69 00        ADC #00
$9FA0: 85 C3        STA $C3
$9FA2: BD E1 9F     LDA $9FE1,X
$9FA5: 8D 08 01     STA $0108
$9FA8: BD E2 9F     LDA $9FE2,X
$9FAB: 8D 09 01     STA $0109
$9FAE: A9 CC        LDA #CC
$9FB0: 8D 00 01     STA $0100
$9FB3: A9 00        LDA #00
$9FB5: 8D 01 01     STA $0101
$9FB8: 8D 0C 01     STA $010C
$9FBB: A5 C0        LDA $C0
$9FBD: 85 C1        STA $C1
$9FBF: A9 08        LDA #08
$9FC1: 8D 0B 01     STA $010B
$9FC4: A9 04        LDA #04
$9FC6: 8D 0A 01     STA $010A
$9FC9: 20 21 06     JSR $0621
$9FCC: 60           RTS
$9FCD: 00           BRK
$9FCE: 00           BRK
$9FCF: 00           BRK
$9FD0: 00           BRK
$9FD1: 00           BRK
$9FD2: 00           BRK
$9FD3: 00           BRK
$9FD4: 00           BRK
$9FD5: 00           BRK
$9FD6: 00           BRK
$9FD7: C0 F0        CPY #F0
$9FD9: 0C          .byte $0C
$9FDA: 0F          .byte $0F
$9FDB: C0 F0        CPY #F0
$9FDD: 0C          .byte $0C
$9FDE: 0F          .byte $0F
$9FDF: C0 F0        CPY #F0
$9FE1: 00           BRK
$9FE2: 04          .byte $04
$9FE3: 00           BRK
$9FE4: 0C          .byte $0C
$9FE5: 00           BRK
$9FE6: 10 00        BPL $9FE8
$9FE8: 18           CLC
$9FE9: 08           PHP
$9FEA: 04          .byte $04
$9FEB: AD 39 05     LDA $0539
$9FEE: 48           PHA
$9FEF: AD 3A 05     LDA $053A
$9FF2: 48           PHA
$9FF3: 20 54 80     JSR $8054      ; -> $8054
$9FF6: 20 94 A4     JSR $A494      ; -> $A494
$9FF9: A9 B0        LDA #B0
$9FFB: 85 C2        STA $C2
$9FFD: A9 A0        LDA #A0
$9FFF: 85 C3        STA $C3
$A001: A9 70        LDA #70
$A003: 8D 0C 01     STA $010C
$A006: A9 00        LDA #00
$A008: 8D 08 01     STA $0108
$A00B: A9 14        LDA #14
$A00D: 8D 09 01     STA $0109
$A010: 20 80 A0     JSR $A080      ; -> $A080
$A013: A2 01        LDX #01
$A015: 20 2C 80     JSR $802C      ; -> $802C
$A018: 20 94 A4     JSR $A494      ; -> $A494
$A01B: 20 BF 80     JSR $80BF      ; -> $80BF
$A01E: A2 02        LDX #02
$A020: 20 2C 80     JSR $802C      ; -> $802C
$A023: AD 33 05     LDA $0533
$A026: 29 80        AND #80
$A028: D0 F4        BNE $A01E
$A02A: A9 00        LDA #00
$A02C: 8D 44 05     STA $0544
$A02F: 68           PLA
$A030: 8D 3A 05     STA $053A
$A033: 68           PLA
$A034: 8D 39 05     STA $0539
$A037: 20 62 80     JSR $8062      ; -> $8062
$A03A: 60           RTS
$A03B: AD 39 05     LDA $0539
$A03E: 48           PHA
$A03F: AD 3A 05     LDA $053A
$A042: 48           PHA
$A043: 20 54 80     JSR $8054      ; -> $8054
$A046: A9 A9        LDA #A9
$A048: 85 C2        STA $C2
$A04A: A9 A2        LDA #A2
$A04C: 85 C3        STA $C3
$A04E: A9 A0        LDA #A0
$A050: 8D 0C 01     STA $010C
$A053: A9 08        LDA #08
$A055: 8D 08 01     STA $0108
$A058: A9 0E        LDA #0E
$A05A: 8D 09 01     STA $0109
$A05D: 20 80 A0     JSR $A080      ; -> $A080
$A060: 20 BF 80     JSR $80BF      ; -> $80BF
$A063: A2 02        LDX #02
$A065: 20 2C 80     JSR $802C      ; -> $802C
$A068: AD 33 05     LDA $0533
$A06B: 29 80        AND #80
$A06D: D0 F4        BNE $A063
$A06F: A9 00        LDA #00
$A071: 8D 44 05     STA $0544
$A074: 68           PLA
$A075: 8D 3A 05     STA $053A
$A078: 68           PLA
$A079: 8D 39 05     STA $0539
$A07C: 20 62 80     JSR $8062      ; -> $8062
$A07F: 60           RTS
$A080: A9 D1        LDA #D1
$A082: 8D 00 01     STA $0100
$A085: A9 00        LDA #00
$A087: 8D 01 01     STA $0101
$A08A: 8D 11 01     STA $0111
$A08D: 8D 12 01     STA $0112
$A090: 8D 10 01     STA $0110
$A093: A5 C0        LDA $C0
$A095: 85 C1        STA $C1
$A097: A9 C0        LDA #C0
$A099: 85 CF        STA $CF
$A09B: A9 07        LDA #07
$A09D: 85 D0        STA $D0
$A09F: A9 80        LDA #80
$A0A1: 8D 12 01     STA $0112
$A0A4: 20 21 06     JSR $0621
$A0A7: A9 18        LDA #18
$A0A9: 8D 00 01     STA $0100
$A0AC: 20 21 06     JSR $0621
$A0AF: 60           RTS
$A0B0: 08           PHP
$A0B1: 08           PHP
$A0B2: 2F          .byte $2F
$A0B3: 01 B7        ORA ($B7,X)
$A0B5: 01 BB        ORA ($BB,X)
$A0B7: 01 F5        ORA ($F5,X)
$A0B9: 01 00        ORA ($00,X)
$A0BB: FF          .byte $FF
$A0BC: FE 80 7F     INC $7F80,X
$A0BF: C0 FB        CPY #FB
$A0C1: FD F0 C1     SBC $C1F0,X
$A0C4: F7          .byte $F7
$A0C5: 0F          .byte $0F
$A0C6: 1F          .byte $1F
$A0C7: EF          .byte $EF
$A0C8: F8           SED
$A0C9: 03          .byte $03
$A0CA: D1 FF        CMP ($FF),Y
$A0CC: 73          .byte $73
$A0CD: D1 00        CMP ($00),Y
$A0CF: 74          .byte $74
$A0D0: D5 FF        CMP $FF,X
$A0D2: 00           BRK
$A0D3: 1E 1F 18     ASL $181F,X
$A0D6: E2          .byte $E2
$A0D7: 1B          .byte $1B
$A0D8: D4          .byte $D4
$A0D9: 1A          .byte $1A
$A0DA: 00           BRK
$A0DB: C1 D4        CMP ($D4,X)
$A0DD: 35 D3        AND $D3,X
$A0DF: C1 C0        CMP ($C0,X)
$A0E1: FF          .byte $FF
$A0E2: 20 D2 E0     JSR $E0D2      ; -> $E0D2
$A0E5: 00           BRK
$A0E6: 22          .byte $22
$A0E7: D3          .byte $D3
$A0E8: 02          .byte $02
$A0E9: 00           BRK
$A0EA: FF          .byte $FF
$A0EB: 2B          .byte $2B
$A0EC: 20 D3 FC     JSR $FCD3      ; -> $FCD3
$A0EF: 00           BRK
$A0F0: FF          .byte $FF
$A0F1: 80          .byte $80
$A0F2: 31 D5        AND ($D5),Y
$A0F4: FB          .byte $FB
$A0F5: C6 F6        DEC $F6
$A0F7: C2          .byte $C2
$A0F8: FF          .byte $FF
$A0F9: 80          .byte $80
$A0FA: 41 D4        EOR ($D4,X)
$A0FC: 0C          .byte $0C
$A0FD: ED 0D FF     SBC $FF0D      ; -> $FF0D
$A100: 80          .byte $80
$A101: 31 D5        AND ($D5),Y
$A103: DF          .byte $DF
$A104: 01 FB        ORA ($FB,X)
$A106: 87          .byte $87
$A107: FF          .byte $FF
$A108: 80          .byte $80
$A109: 71 D1        ADC ($D1),Y
$A10B: FE 80 72     INC $7280,X
$A10E: C1 41        CMP ($41,X)
$A110: 83          .byte $83
$A111: 84 E2        STY $E2
$A113: 1B          .byte $1B
$A114: 3F          .byte $3F
$A115: 30 25        BMI $A13C
$A117: D1 C1        CMP ($C1),Y
$A119: 3E 21 52     ROL $5221,X
$A11C: 40           RTI
$A11D: D3          .byte $D3
$A11E: 48           PHA
$A11F: C8           INY
$A120: 90 20        BCC $A142
$A122: 21 80        AND ($80,X)
$A124: D6 F7        DEC $F7,X
$A126: E2          .byte $E2
$A127: E7          .byte $E7
$A128: D6 F7        DEC $F7,X
$A12A: F4          .byte $F4
$A12B: 21 80        AND ($80,X)
$A12D: D6 FD        DEC $FD,X
$A12F: 0D BD 0D     ORA $0DBD
$A132: BB          .byte $BB
$A133: 0B          .byte $0B
$A134: 21 80        AND ($80,X)
$A136: D3          .byte $D3
$A137: EF          .byte $EF
$A138: 01 EB        ORA ($EB,X)
$A13A: 2D D1 8F     AND $8FD1      ; -> $8FD1
$A13D: 21 80        AND ($80,X)
$A13F: 81 80        STA ($80,X)
$A141: D5 DE        CMP $DE,X
$A143: CE C6 CE     DEC $CEC6      ; -> $CEC6
$A146: DE 32 50     DEC $5032,X
$A149: D3          .byte $D3
$A14A: 05 03        ORA $03
$A14C: 07          .byte $07
$A14D: 41 28        EOR ($28,X)
$A14F: D2          .byte $D2
$A150: F1 F2        SBC ($F2),Y
$A152: 40           RTI
$A153: D4          .byte $D4
$A154: 80          .byte $80
$A155: DE EE F6     DEC $F6EE,X
$A158: 31 D5        AND ($D5),Y
$A15A: 7F          .byte $7F
$A15B: 00           BRK
$A15C: 80          .byte $80
$A15D: 40           RTI
$A15E: A0 80        LDY #80
$A160: 31 D5        AND ($D5),Y
$A162: FB          .byte $FB
$A163: FD C0 F7     SBC $F7C0,X
$A166: F6 80        INC $80,X
$A168: 31 27        AND ($27),Y
$A16A: D3          .byte $D3
$A16B: 1D 70 FD     ORA $FD70,X
$A16E: 80          .byte $80
$A16F: 31 2D        AND ($2D),Y
$A171: D3          .byte $D3
$A172: AB          .byte $AB
$A173: C7          .byte $C7
$A174: 83          .byte $83
$A175: 80          .byte $80
$A176: 82          .byte $82
$A177: D6 0F        DEC $0F,X
$A179: 07          .byte $07
$A17A: 00           BRK
$A17B: 1F          .byte $1F
$A17C: 0F          .byte $0F
$A17D: 07          .byte $07
$A17E: 20 DE E5     JSR $E5DE      ; -> $E5DE
$A181: F2          .byte $F2
$A182: 80          .byte $80
$A183: C0 E0        CPY #E0
$A185: F0 F8        BEQ $A17F
$A187: FF          .byte $FF
$A188: FA          .byte $FA
$A189: FC          .byte $FC
$A18A: 0E F7 FA     ASL $FAF7      ; -> $FAF7
$A18D: FC          .byte $FC
$A18E: 20 D4 50     JSR $50D4
$A191: A8           TAY
$A192: 04          .byte $04
$A193: 02          .byte $02
$A194: 30 D1        BMI $A167
$A196: FF          .byte $FF
$A197: 80          .byte $80
$A198: D5 FA        CMP $FA,X
$A19A: F9 FD 72     SBC $72FD,Y
$A19D: CF          .byte $CF
$A19E: 31 80        AND ($80),Y
$A1A0: D5 F8        CMP $F8,X
$A1A2: F9 F5 7D     SBC $7DF5,Y
$A1A5: 9D 31 80     STA $8031,X
$A1A8: D2          .byte $D2
$A1A9: FB          .byte $FB
$A1AA: 83          .byte $83
$A1AB: 26 D1        ROL $D1
$A1AD: 83          .byte $83
$A1AE: 31 50        AND ($50),Y
$A1B0: D3          .byte $D3
$A1B1: 05 00        ORA $00
$A1B3: 07          .byte $07
$A1B4: 41 D2        EOR ($D2,X)
$A1B6: F0 F5        BEQ $A1AD
$A1B8: 28           PLP
$A1B9: 50 D3        BVC $A18E
$A1BB: 54          .byte $54
$A1BC: 00           BRK
$A1BD: FE 41 D2     INC $D241,X
$A1C0: 00           BRK
$A1C1: 54          .byte $54
$A1C2: A0 41        LDY #41
$A1C4: D4          .byte $D4
$A1C5: EF          .byte $EF
$A1C6: F4          .byte $F4
$A1C7: FF          .byte $FF
$A1C8: C4 80        CPY $80
$A1CA: 51 D3        EOR ($D3),Y
$A1CC: 1E F9 0F     ASL $0FF9,X
$A1CF: 80          .byte $80
$A1D0: 41 D5        EOR ($D5,X)
$A1D2: 7F          .byte $7F
$A1D3: C1 FF        CMP ($FF,X)
$A1D5: 41 01        EOR ($01,X)
$A1D7: E2          .byte $E2
$A1D8: 1D DD 09     ORA $09DD,X
$A1DB: 0B          .byte $0B
$A1DC: 1D 1C 00     ORA $001C,X
$A1DF: C1 DD        CMP ($DD,X)
$A1E1: C0 E3        CPY #E3
$A1E3: E0 C0        CPX #C0
$A1E5: DC C1 E2     CPY $E2C1,X
$A1E8: DA          .byte $DA
$A1E9: D2          .byte $D2
$A1EA: FE 9E 22     INC $229E,X
$A1ED: 20 E2 48     JSR $48E2
$A1F0: D2          .byte $D2
$A1F1: 00           BRK
$A1F2: 4C 30 D1     JMP $D130      ; -> $D130
$A1F5: FF          .byte $FF
$A1F6: 80          .byte $80
$A1F7: E2          .byte $E2
$A1F8: F6 D4        INC $D4,X
$A1FA: F5 F4        SBC $F4,X
$A1FC: E7          .byte $E7
$A1FD: D8           CLD
$A1FE: 21 80        AND ($80,X)
$A200: D6 FE        DEC $FE,X
$A202: B8           CLV
$A203: DE 1E FE     DEC $FE1E,X
$A206: 0E 21 80     ASL $8021      ; -> $8021
$A209: 46 D2        LSR $D2
$A20B: EB          .byte $EB
$A20C: F7          .byte $F7
$A20D: 21 70        AND ($70,X)
$A20F: D1 18        CMP ($18),Y
$A211: 41 D4        EOR ($D4,X)
$A213: FC          .byte $FC
$A214: F3          .byte $F3
$A215: CF          .byte $CF
$A216: C7          .byte $C7
$A217: 80          .byte $80
$A218: 41 D4        EOR ($D4,X)
$A21A: CF          .byte $CF
$A21B: 33          .byte $33
$A21C: CD F1 80     CMP $80F1      ; -> $80F1
$A21F: 41 D4        EOR ($D4,X)
$A221: F7          .byte $F7
$A222: FA          .byte $FA
$A223: FD C0 80     SBC $80C0,X
$A226: 41 D4        EOR ($D4,X)
$A228: 7D FD F0     ADC $F0FD,X
$A22B: 1D 80 51     ORA $5180,X
$A22E: D1 87        CMP ($87),Y
$A230: E2          .byte $E2
$A231: B7          .byte $B7
$A232: D1 1E        CMP ($1E),Y
$A234: 4C DC 0F     JMP $0FDC
$A237: 03          .byte $03
$A238: 00           BRK
$A239: C9 CE        CMP #CE
$A23B: CB          .byte $CB
$A23C: CF          .byte $CF
$A23D: C7          .byte $C7
$A23E: C1 F0        CMP ($F0,X)
$A240: FC          .byte $FC
$A241: 00           BRK
$A242: 73          .byte $73
$A243: D1 F1        CMP ($F1),Y
$A245: E3          .byte $E3
$A246: 71 D1        ADC ($D1),Y
$A248: 73          .byte $73
$A249: E2          .byte $E2
$A24A: 77          .byte $77
$A24B: D1 4F        CMP ($4F),Y
$A24D: 80          .byte $80
$A24E: 27          .byte $27
$A24F: D4          .byte $D4
$A250: C0 FA        CPY #FA
$A252: F7          .byte $F7
$A253: CF          .byte $CF
$A254: 21 80        AND ($80,X)
$A256: D6 F9        DEC $F9,X
$A258: F8           SED
$A259: 19 F5 7D     ORA $7DF5,Y
$A25C: 9C          .byte $9C
$A25D: 21 80        AND ($80,X)
$A25F: E3          .byte $E3
$A260: B7          .byte $B7
$A261: D3          .byte $D3
$A262: 77          .byte $77
$A263: 75 F9        ADC $F9,X
$A265: 21 00        AND ($00,X)
$A267: 00           BRK
$A268: 00           BRK
$A269: 00           BRK
$A26A: 00           BRK
$A26B: 09 0F        ORA #0F
$A26D: 16 00        ASL $00,X
$A26F: 01 02        ORA ($02,X)
$A271: 03          .byte $03
$A272: 04          .byte $04
$A273: 05 06        ORA $06
$A275: 07          .byte $07
$A276: 0A           ASL
$A277: 0B          .byte $0B
$A278: 0C          .byte $0C
$A279: 0D 0E F8     ORA $F80E      ; -> $F80E
$A27C: 00           BRK
$A27D: F8           SED
$A27E: 09 D1        ORA #D1
$A280: 09 F5        ORA #F5
$A282: 11 D3        ORA ($D3),Y
$A284: 0F          .byte $0F
$A285: 16 09        ASL $09,X
$A287: F5 17        SBC $17,X
$A289: D3          .byte $D3
$A28A: 0F          .byte $0F
$A28B: 16 09        ASL $09,X
$A28D: F5 1C        SBC $1C,X
$A28F: D3          .byte $D3
$A290: 0F          .byte $0F
$A291: 16 09        ASL $09,X
$A293: F5 21        SBC $21,X
$A295: D3          .byte $D3
$A296: 0F          .byte $0F
$A297: 16 09        ASL $09,X
$A299: F5 26        SBC $26,X
$A29B: D3          .byte $D3
$A29C: 0F          .byte $0F
$A29D: 16 09        ASL $09,X
$A29F: F5 2B        SBC $2B,X
$A2A1: D2          .byte $D2
$A2A2: 0F          .byte $0F
$A2A3: 16 00        ASL $00,X
$A2A5: 0F          .byte $0F
$A2A6: 30 10        BMI $A2B8
$A2A8: 0C          .byte $0C
$A2A9: 08           PHP
$A2AA: 08           PHP
$A2AB: 2E 01 AE     ROL $AE01      ; -> $AE01
$A2AE: 01 B2        ORA ($B2,X)
$A2B0: 01 E7        ORA ($E7,X)
$A2B2: 01 00        ORA ($00,X)
$A2B4: FF          .byte $FF
$A2B5: FE 80 0F     INC $0F80,X
$A2B8: 7F          .byte $7F
$A2B9: 40           RTI
$A2BA: 77          .byte $77
$A2BB: 9B          .byte $9B
$A2BC: FB          .byte $FB
$A2BD: 1F          .byte $1F
$A2BE: 3E 41 B5     ROL $B541,X
$A2C1: BE DE D5     LDX $D5DE,Y
$A2C4: FF          .byte $FF
$A2C5: 80          .byte $80
$A2C6: 9E          .byte $9E
$A2C7: 9F          .byte $9F
$A2C8: 98           TYA
$A2C9: 28           PLP
$A2CA: D4          .byte $D4
$A2CB: 9A           TXS
$A2CC: 00           BRK
$A2CD: 41 54        EOR ($54,X)
$A2CF: 36 D3        ROL $D3,X
$A2D1: 41 40        EOR ($40,X)
$A2D3: FF          .byte $FF
$A2D4: 20 D2 E0     JSR $E0D2      ; -> $E0D2
$A2D7: 00           BRK
$A2D8: 22          .byte $22
$A2D9: D3          .byte $D3
$A2DA: 02          .byte $02
$A2DB: 00           BRK
$A2DC: FF          .byte $FF
$A2DD: 24 20        BIT $20
$A2DF: D3          .byte $D3
$A2E0: FC          .byte $FC
$A2E1: 00           BRK
$A2E2: FF          .byte $FF
$A2E3: 80          .byte $80
$A2E4: 31 D5        AND ($D5),Y
$A2E6: C6 D6        DEC $D6
$A2E8: D5 CC        CMP $CC,X
$A2EA: FF          .byte $FF
$A2EB: 80          .byte $80
$A2EC: 31 E2        AND ($E2),Y
$A2EE: DF          .byte $DF
$A2EF: D3          .byte $D3
$A2F0: DE 0E FF     DEC $FF0E,X
$A2F3: 80          .byte $80
$A2F4: 31 D5        AND ($D5),Y
$A2F6: 77          .byte $77
$A2F7: 57          .byte $57
$A2F8: B7          .byte $B7
$A2F9: 81 FF        STA ($FF,X)
$A2FB: 80          .byte $80
$A2FC: 81 70        STA ($70,X)
$A2FE: D1 01        CMP ($01),Y
$A300: 72          .byte $72
$A301: C1 41        CMP ($41,X)
$A303: 28           PLP
$A304: E3          .byte $E3
$A305: 83          .byte $83
$A306: 33          .byte $33
$A307: 26 D1        ROL $D1
$A309: 41 E3        EOR ($E3,X)
$A30B: 78           SEI
$A30C: 25 52        AND $52
$A30E: 40           RTI
$A30F: D3          .byte $D3
$A310: 48           PHA
$A311: C8           INY
$A312: 90 20        BCC $A334
$A314: 21 80        AND ($80,X)
$A316: D1 D1        CMP ($D1),Y
$A318: E2          .byte $E2
$A319: D5 D1        CMP $D1,X
$A31B: CD E2 DD     CMP $DDE2      ; -> $DDE2
$A31E: 21 80        AND ($80,X)
$A320: D3          .byte $D3
$A321: DC 5A 9E     CPY $9E5A,X
$A324: 2F          .byte $2F
$A325: D1 1E        CMP ($1E),Y
$A327: 21 80        AND ($80,X)
$A329: D3          .byte $D3
$A32A: 77          .byte $77
$A32B: F7          .byte $F7
$A32C: 80          .byte $80
$A32D: E3          .byte $E3
$A32E: F7          .byte $F7
$A32F: 21 80        AND ($80,X)
$A331: 81 80        STA ($80,X)
$A333: 82          .byte $82
$A334: 23          .byte $23
$A335: D2          .byte $D2
$A336: 88           DEY
$A337: 9C          .byte $9C
$A338: 2E D6 B6     ROL $B6D6      ; -> $B6D6
$A33B: 80          .byte $80
$A33C: 7F          .byte $7F
$A33D: 77          .byte $77
$A33E: 63          .byte $63
$A33F: 41 30        EOR ($30,X)
$A341: D1 49        CMP ($49),Y
$A343: 20 D2 08     JSR $08D2
$A346: 1C          .byte $1C
$A347: 2B          .byte $2B
$A348: D6 36        DEC $36,X
$A34A: 00           BRK
$A34B: FF          .byte $FF
$A34C: F7          .byte $F7
$A34D: EB          .byte $EB
$A34E: DD 2E D2     CMP $D22E,X
$A351: B6 C9        LDX $C9,Y
$A353: 80          .byte $80
$A354: 41 D4        EOR ($D4,X)
$A356: DB          .byte $DB
$A357: ED F0 DB     SBC $DBF0      ; -> $DBF0
$A35A: 80          .byte $80
$A35B: 41 D4        EOR ($D4,X)
$A35D: BF          .byte $BF
$A35E: 8F          .byte $8F
$A35F: 7C          .byte $7C
$A360: 0F          .byte $0F
$A361: 80          .byte $80
$A362: 41 D4        EOR ($D4,X)
$A364: EF          .byte $EF
$A365: EB          .byte $EB
$A366: 2F          .byte $2F
$A367: 81 23        STA ($23,X)
$A369: D1 B6        CMP ($B6),Y
$A36B: 2E D6 9C     ROL $9CD6      ; -> $9CD6
$A36E: 88           DEY
$A36F: 80          .byte $80
$A370: 7F          .byte $7F
$A371: 49 36        EOR #36
$A373: 2B          .byte $2B
$A374: D3          .byte $D3
$A375: 5D 6B 77     EOR $776B,X
$A378: 20 D1 36     JSR $36D1
$A37B: 2B          .byte $2B
$A37C: D5 1C        CMP $1C,X
$A37E: 08           PHP
$A37F: 00           BRK
$A380: FF          .byte $FF
$A381: C9 33        CMP #33
$A383: D3          .byte $D3
$A384: C1 E3        CMP ($E3,X)
$A386: F7          .byte $F7
$A387: 80          .byte $80
$A388: D2          .byte $D2
$A389: E8           INX
$A38A: EA           NOP
$A38B: E2          .byte $E2
$A38C: DA          .byte $DA
$A38D: D2          .byte $D2
$A38E: D6 EC        DEC $EC,X
$A390: 21 80        AND ($80,X)
$A392: D6 DD        DEC $DD,X
$A394: 8E DF DE     STX $DEDF      ; -> $DEDF
$A397: DD 9F 21     CMP $219F,X
$A39A: 80          .byte $80
$A39B: D6 AF        DEC $AF,X
$A39D: 6B          .byte $6B
$A39E: 77          .byte $77
$A39F: B7          .byte $B7
$A3A0: CA           DEX
$A3A1: BD 21 23     LDA $2321,X
$A3A4: D3          .byte $D3
$A3A5: 9E          .byte $9E
$A3A6: 9F          .byte $9F
$A3A7: 98           TYA
$A3A8: 28           PLP
$A3A9: D4          .byte $D4
$A3AA: 9A           TXS
$A3AB: 7F          .byte $7F
$A3AC: 41 54        EOR ($54,X)
$A3AE: 36 D2        ROL $D2,X
$A3B0: 41 40        EOR ($40,X)
$A3B2: 30 D2        BMI $A386
$A3B4: E0 00        CPX #00
$A3B6: 22          .byte $22
$A3B7: D1 02        CMP ($02),Y
$A3B9: 21 24        AND ($24,X)
$A3BB: 20 D1 FC     JSR $FCD1      ; -> $FCD1
$A3BE: 90 31        BCC $A3F1
$A3C0: D5 F5        CMP $F5,X
$A3C2: FA          .byte $FA
$A3C3: E0 EF        CPX #EF
$A3C5: E8           INX
$A3C6: 80          .byte $80
$A3C7: 31 D5        AND ($D5),Y
$A3C9: DF          .byte $DF
$A3CA: BC 0F EE     LDY $EE0F,X
$A3CD: 2F          .byte $2F
$A3CE: 80          .byte $80
$A3CF: 41 D1        EOR ($D1,X)
$A3D1: 03          .byte $03
$A3D2: 29 D1        AND #D1
$A3D4: 6B          .byte $6B
$A3D5: 80          .byte $80
$A3D6: D2          .byte $D2
$A3D7: FF          .byte $FF
$A3D8: E0 22        CPX #22
$A3DA: D1 FC        CMP ($FC),Y
$A3DC: 31 80        AND ($80),Y
$A3DE: D3          .byte $D3
$A3DF: 7F          .byte $7F
$A3E0: 0F          .byte $0F
$A3E1: FC          .byte $FC
$A3E2: 51 80        EOR ($80),Y
$A3E4: D2          .byte $D2
$A3E5: 9B          .byte $9B
$A3E6: 7B          .byte $7B
$A3E7: 29 D1        AND #D1
$A3E9: C7          .byte $C7
$A3EA: 31 63        AND ($63),Y
$A3EC: DA          .byte $DA
$A3ED: BC BF 7F     LDY $7FBF,X
$A3F0: 61 5F        ADC ($5F,X)
$A3F2: 63          .byte $63
$A3F3: 7D 43 7F     ADC $7F43,X
$A3F6: 7E 60 D1     ROR $D160,X
$A3F9: FE 21 D4     INC $D421,X
$A3FC: 0F          .byte $0F
$A3FD: 77          .byte $77
$A3FE: 0F          .byte $0F
$A3FF: 77          .byte $77
$A400: 24 D1        BIT $D1
$A402: 1F          .byte $1F
$A403: 80          .byte $80
$A404: 41 D4        EOR ($D4,X)
$A406: E3          .byte $E3
$A407: DB          .byte $DB
$A408: DF          .byte $DF
$A409: E7          .byte $E7
$A40A: 80          .byte $80
$A40B: 41 D4        EOR ($D4,X)
$A40D: 1F          .byte $1F
$A40E: 6F          .byte $6F
$A40F: 69 1F        ADC #1F
$A411: 80          .byte $80
$A412: 41 D1        EOR ($D1,X)
$A414: 0E 3D 80     ASL $803D      ; -> $803D
$A417: 41 D4        EOR ($D4,X)
$A419: 38           SEC
$A41A: D6 D7        DEC $D7,X
$A41C: D9 E4 A3     CMP $A3E4,Y
$A41F: D4          .byte $D4
$A420: BF          .byte $BF
$A421: BC 80 00     LDY $0080,X
$A424: E4 6C        CPX $6C
$A426: D1 7E        CMP ($7E),Y
$A428: 25 D7        AND $D7
$A42A: 00           BRK
$A42B: 99 1C 1E     STA $1E1C,Y
$A42E: BB          .byte $BB
$A42F: FB          .byte $FB
$A430: EE 20 D7     INC $D720      ; -> $D720
$A433: 1F          .byte $1F
$A434: 7F          .byte $7F
$A435: 6F          .byte $6F
$A436: 47          .byte $47
$A437: 0F          .byte $0F
$A438: 1F          .byte $1F
$A439: FF          .byte $FF
$A43A: 90 29        BCC $A465
$A43C: D2          .byte $D2
$A43D: DB          .byte $DB
$A43E: C7          .byte $C7
$A43F: 31 90        AND ($90),Y
$A441: E3          .byte $E3
$A442: 6F          .byte $6F
$A443: D1 1F        CMP ($1F),Y
$A445: 31 90        AND ($90),Y
$A447: 3D D1 0E     AND $0ED1,X
$A44A: 31 90        AND ($90),Y
$A44C: 2F          .byte $2F
$A44D: D2          .byte $D2
$A44E: D6 31        DEC $31,X
$A450: 31 90        AND ($90),Y
$A452: 71 90        ADC ($90),Y
$A454: 72          .byte $72
$A455: 10 00        BPL $A457
$A457: 00           BRK
$A458: 00           BRK
$A459: 00           BRK
$A45A: 00           BRK
$A45B: 0D 0E 05     ORA $050E
$A45E: 08           PHP
$A45F: 09 00        ORA #00
$A461: 01 02        ORA ($02,X)
$A463: 03          .byte $03
$A464: 04          .byte $04
$A465: 06 0A        ASL $0A
$A467: 0B          .byte $0B
$A468: 0C          .byte $0C
$A469: 0F          .byte $0F
$A46A: 10 F6        BPL $A462
$A46C: 00           BRK
$A46D: D2          .byte $D2
$A46E: 05 06        ORA $06
$A470: F6 08        INC $08,X
$A472: F7          .byte $F7
$A473: 0D 20 D1     ORA $D120      ; -> $D120
$A476: 0E F5 14     ASL $14F5
$A479: 20 D1 0E     JSR $0ED1
$A47C: F5 19        SBC $19,X
$A47E: 20 D3 0E     JSR $0ED3
$A481: 08           PHP
$A482: 09 F3        ORA #F3
$A484: 1E 20 D1     ASL $D120,X
$A487: 0E F6 21     ASL $21F6
$A48A: D2          .byte $D2
$A48B: 0D 0E F8     ORA $F80E      ; -> $F80E
$A48E: 27          .byte $27
$A48F: 00           BRK
$A490: 0F          .byte $0F
$A491: 30 10        BMI $A4A3
$A493: 0C          .byte $0C
$A494: AD 02 01     LDA $0102
$A497: 49 03        EOR #03
$A499: 8D 02 01     STA $0102
$A49C: A2 01        LDX #01
$A49E: 20 2C 80     JSR $802C      ; -> $802C
$A4A1: 60           RTS
$A4A2: A9 CA        LDA #CA
$A4A4: 8D 00 01     STA $0100
$A4A7: A9 01        LDA #01
$A4A9: 8D 01 01     STA $0101
$A4AC: A5 C0        LDA $C0
$A4AE: 85 C1        STA $C1
$A4B0: A9 C1        LDA #C1
$A4B2: 85 C2        STA $C2
$A4B4: A9 A4        LDA #A4
$A4B6: 85 C3        STA $C3
$A4B8: A9 E6        LDA #E6
$A4BA: 8D 0C 01     STA $010C
$A4BD: 20 21 06     JSR $0621
$A4C0: 60           RTS
$A4C1: FF          .byte $FF
$A4C2: 00           BRK
$A4C3: FE 67 7F     INC $7F67,X
$A4C6: 9E          .byte $9E
$A4C7: E7          .byte $E7
$A4C8: 6A           ROR
$A4C9: 6F          .byte $6F
$A4CA: 07          .byte $07
$A4CB: 78           SEI
$A4CC: 09 10        ORA #10
$A4CE: 1E 3F C8     ASL $C83F,X
$A4D1: 20 D7 00     JSR $00D7
$A4D4: 7F          .byte $7F
$A4D5: 6F          .byte $6F
$A4D6: 6A           ROR
$A4D7: 78           SEI
$A4D8: 6F          .byte $6F
$A4D9: 00           BRK
$A4DA: 90 D7        BCC $A4B3
$A4DC: 00           BRK
$A4DD: F0 C0        BEQ $A49F
$A4DF: 09 19        ORA #19
$A4E1: 90 00        BCC $A4E3
$A4E3: 40           RTI
$A4E4: D3          .byte $D3
$A4E5: F6 E6        INC $E6,X
$A4E7: EF          .byte $EF
$A4E8: 20 D4 00     JSR $00D4
$A4EB: 7F          .byte $7F
$A4EC: 38           SEC
$A4ED: 1E 25 D1     ASL $D125,X
$A4F0: 00           BRK
$A4F1: 50 24        BVC $A517
$A4F3: 20 D3 00     JSR $00D3
$A4F6: F9 00 33     SBC $3300,Y
$A4F9: D1 00        CMP ($00),Y
$A4FB: 90 D1        BCC $A4CE
$A4FD: 00           BRK
$A4FE: 26 D4        ROL $D4
$A500: 82          .byte $82
$A501: CA           DEX
$A502: C8           INY
$A503: 00           BRK
$A504: 90 D1        BCC $A4D7
$A506: 00           BRK
$A507: 2E D4 4F     ROL $4FD4
$A50A: E7          .byte $E7
$A50B: 07          .byte $07
$A50C: 00           BRK
$A50D: 20 52 C1     JSR $C152      ; -> $C152
$A510: 41 D7        EOR ($D7,X)
$A512: 6A           ROR
$A513: 78           SEI
$A514: 6F          .byte $6F
$A515: 6A           ROR
$A516: 78           SEI
$A517: 6F          .byte $6F
$A518: 6A           ROR
$A519: 80          .byte $80
$A51A: 21 D6        AND ($D6,X)
$A51C: 09 99        ORA #99
$A51E: 10 00        BPL $A520
$A520: 86 1F        STX $1F
$A522: 20 D3 F6     JSR $F6D3      ; -> $F6D3
$A525: E6 EF        INC $EF
$A527: 30 D3        BMI $A4FC
$A529: 00           BRK
$A52A: 10 1E        BPL $A54A
$A52C: 25 D2        AND $D2
$A52E: 1C          .byte $1C
$A52F: 11 40        ORA ($40),Y
$A531: 24 30        BIT $30
$A533: 21 33        AND ($33,X)
$A535: 26 90        ROL $90
$A537: D7          .byte $D7
$A538: 00           BRK
$A539: 93          .byte $93
$A53A: 96 C6        STX $C6,Y
$A53C: E2          .byte $E2
$A53D: C8           INY
$A53E: 9E          .byte $9E
$A53F: 90 D3        BCC $A514
$A541: 00           BRK
$A542: FF          .byte $FF
$A543: 07          .byte $07
$A544: 23          .byte $23
$A545: D2          .byte $D2
$A546: 07          .byte $07
$A547: 67          .byte $67
$A548: 20 72 31     JSR $3172
$A54B: 60           RTS
$A54C: 81 60        STA ($60,X)
$A54E: A1 00        LDA ($00,X)
$A550: A2 00        LDX #00
$A552: A9 E0        LDA #E0
$A554: 8D 09 01     STA $0109
$A557: A9 08        LDA #08
$A559: 8D 08 01     STA $0108
$A55C: A9 E6        LDA #E6
$A55E: 8D 11 01     STA $0111
$A561: AD 09 01     LDA $0109
$A564: 9D 08 02     STA $0208,X
$A567: AD 08 01     LDA $0108
$A56A: 9D 0B 02     STA $020B,X
$A56D: AD 11 01     LDA $0111
$A570: 9D 09 02     STA $0209,X
$A573: A9 03        LDA #03
$A575: 9D 0A 02     STA $020A,X
$A578: EE 11 01     INC $0111
$A57B: AD 08 01     LDA $0108
$A57E: 18           CLC
$A57F: 69 08        ADC #08
$A581: 8D 08 01     STA $0108
$A584: E8           INX
$A585: E8           INX
$A586: E8           INX
$A587: E8           INX
$A588: E0 18        CPX #18
$A58A: 90 D5        BCC $A561
$A58C: F0 02        BEQ $A590
$A58E: B0 0D        BCS $A59D
$A590: EE 11 01     INC $0111
$A593: A9 08        LDA #08
$A595: 8D 08 01     STA $0108
$A598: A9 E8        LDA #E8
$A59A: 8D 09 01     STA $0109
$A59D: E0 30        CPX #30
$A59F: 90 C0        BCC $A561
$A5A1: A2 00        LDX #00
$A5A3: BD AF A5     LDA $A5AF,X
$A5A6: 9D 38 02     STA $0238,X
$A5A9: E8           INX
$A5AA: E0 38        CPX #38
$A5AC: 90 F5        BCC $A5A3
$A5AE: 60           RTS
$A5AF: E0 F3        CPX #F3
$A5B1: 23          .byte $23
$A5B2: 18           CLC
$A5B3: E0 F3        CPX #F3
$A5B5: 23          .byte $23
$A5B6: 20 E0 F3     JSR $F3E0      ; -> $F3E0
$A5B9: 23          .byte $23
$A5BA: 28           PLP
$A5BB: E8           INX
$A5BC: F4          .byte $F4
$A5BD: 23          .byte $23
$A5BE: 18           CLC
$A5BF: E8           INX
$A5C0: F4          .byte $F4
$A5C1: 23          .byte $23
$A5C2: 20 E8 F4     JSR $F4E8      ; -> $F4E8
$A5C5: 23          .byte $23
$A5C6: 28           PLP
$A5C7: E0 F3        CPX #F3
$A5C9: 23          .byte $23
$A5CA: 50 E0        BVC $A5AC
$A5CC: F3          .byte $F3
$A5CD: 23          .byte $23
$A5CE: 58           CLI
$A5CF: E0 F3        CPX #F3
$A5D1: 23          .byte $23
$A5D2: 60           RTS
$A5D3: E0 F3        CPX #F3
$A5D5: 23          .byte $23
$A5D6: 68           PLA
$A5D7: E8           INX
$A5D8: F4          .byte $F4
$A5D9: 23          .byte $23
$A5DA: 50 E8        BVC $A5C4
$A5DC: F4          .byte $F4
$A5DD: 23          .byte $23
$A5DE: 58           CLI
$A5DF: E8           INX
$A5E0: F4          .byte $F4
$A5E1: 23          .byte $23
$A5E2: 60           RTS
$A5E3: E8           INX
$A5E4: F4          .byte $F4
$A5E5: 23          .byte $23
$A5E6: 68           PLA
$A5E7: A2 00        LDX #00
$A5E9: A9 FF        LDA #FF
$A5EB: 9D 08 02     STA $0208,X
$A5EE: E8           INX
$A5EF: E0 68        CPX #68
$A5F1: 90 F8        BCC $A5EB
$A5F3: 60           RTS
$A5F4: A5 04        LDA $04
$A5F6: C5 06        CMP $06
$A5F8: D0 01        BNE $A5FB
$A5FA: 60           RTS
$A5FB: C9 05        CMP #05
$A5FD: B0 14        BCS $A613
$A5FF: A5 00        LDA $00
$A601: 8D 08 01     STA $0108
$A604: A9 14        LDA #14
$A606: 8D 09 01     STA $0109
$A609: A9 08        LDA #08
$A60B: 8D 0B 01     STA $010B
$A60E: 8D 0A 01     STA $010A
$A611: D0 14        BNE $A627
$A613: A9 08        LDA #08
$A615: 8D 08 01     STA $0108
$A618: A9 0C        LDA #0C
$A61A: 8D 09 01     STA $0109
$A61D: A9 08        LDA #08
$A61F: 8D 0B 01     STA $010B
$A622: A9 0C        LDA #0C
$A624: 8D 0A 01     STA $010A
$A627: A5 04        LDA $04
$A629: 0A           ASL
$A62A: AA           TAX
$A62B: BD 86 A7     LDA $A786,X
$A62E: 85 C2        STA $C2
$A630: BD 87 A7     LDA $A787,X
$A633: 85 C3        STA $C3
$A635: A9 CC        LDA #CC
$A637: 8D 00 01     STA $0100
$A63A: A9 00        LDA #00
$A63C: 8D 01 01     STA $0101
$A63F: A5 C0        LDA $C0
$A641: 85 C1        STA $C1
$A643: A9 00        LDA #00
$A645: 8D 0C 01     STA $010C
$A648: A9 01        LDA #01
$A64A: 8D 4A 05     STA $054A
$A64D: 20 21 06     JSR $0621
$A650: A6 04        LDX $04
$A652: E0 05        CPX #05
$A654: 90 02        BCC $A658
$A656: B0 38        BCS $A690
$A658: A9 E8        LDA #E8
$A65A: 8D 50 02     STA $0250
$A65D: 8D 54 02     STA $0254
$A660: 8D 58 02     STA $0258
$A663: 8D 5C 02     STA $025C
$A666: 18           CLC
$A667: 69 08        ADC #08
$A669: 8D 60 02     STA $0260
$A66C: 8D 64 02     STA $0264
$A66F: 8D 68 02     STA $0268
$A672: 8D 6C 02     STA $026C
$A675: BD E3 A6     LDA $A6E3,X
$A678: 8D 38 02     STA $0238
$A67B: 8D 3C 02     STA $023C
$A67E: 8D 40 02     STA $0240
$A681: 18           CLC
$A682: 69 08        ADC #08
$A684: 8D 44 02     STA $0244
$A687: 8D 48 02     STA $0248
$A68A: 8D 4C 02     STA $024C
$A68D: 4C C5 A6     JMP $A6C5      ; -> $A6C5
$A690: A9 A0        LDA #A0
$A692: 8D 38 02     STA $0238
$A695: 8D 3C 02     STA $023C
$A698: 8D 40 02     STA $0240
$A69B: 18           CLC
$A69C: 69 08        ADC #08
$A69E: 8D 44 02     STA $0244
$A6A1: 8D 48 02     STA $0248
$A6A4: 8D 4C 02     STA $024C
$A6A7: BD E3 A6     LDA $A6E3,X
$A6AA: 8D 50 02     STA $0250
$A6AD: 8D 54 02     STA $0254
$A6B0: 8D 58 02     STA $0258
$A6B3: 8D 5C 02     STA $025C
$A6B6: 18           CLC
$A6B7: 69 08        ADC #08
$A6B9: 8D 60 02     STA $0260
$A6BC: 8D 64 02     STA $0264
$A6BF: 8D 68 02     STA $0268
$A6C2: 8D 6C 02     STA $026C
$A6C5: A5 04        LDA $04
$A6C7: 85 06        STA $06
$A6C9: A9 18        LDA #18
$A6CB: 8D 00 01     STA $0100
$A6CE: 20 21 06     JSR $0621
$A6D1: AD 20 01     LDA $0120
$A6D4: 09 10        ORA #10
$A6D6: 8D 20 01     STA $0120
$A6D9: A9 00        LDA #00
$A6DB: 8D 4A 05     STA $054A
$A6DE: A9 00        LDA #00
$A6E0: 85 00        STA $00
$A6E2: 60           RTS
$A6E3: E0 D0        CPX #D0
$A6E5: C0 B0        CPY #B0
$A6E7: A0 A0        LDY #A0
$A6E9: 90 80        BCC $A66B
$A6EB: 70 AD        BVS $A69A
$A6ED: 02          .byte $02
$A6EE: 01 29        ORA ($29,X)
$A6F0: 7F          .byte $7F
$A6F1: 8D 02 01     STA $0102
$A6F4: 8D 00 20     STA $2000      ; -> PPU_CTRL
$A6F7: 20 21 80     JSR $8021      ; -> $8021
$A6FA: A9 C8        LDA #C8
$A6FC: 85 C2        STA $C2
$A6FE: A9 21        LDA #21
$A700: 85 C3        STA $C3
$A702: A9 21        LDA #21
$A704: 8D 06 20     STA $2006      ; -> PPU_ADDR
$A707: A9 C8        LDA #C8
$A709: 8D 06 20     STA $2006      ; -> PPU_ADDR
$A70C: A2 00        LDX #00
$A70E: A0 00        LDY #00
$A710: A9 00        LDA #00
$A712: 8D 07 20     STA $2007      ; -> PPU_DATA
$A715: E8           INX
$A716: E0 08        CPX #08
$A718: 90 F6        BCC $A710
$A71A: A5 C2        LDA $C2
$A71C: 18           CLC
$A71D: 69 20        ADC #20
$A71F: 85 C2        STA $C2
$A721: A5 C3        LDA $C3
$A723: 69 00        ADC #00
$A725: 85 C3        STA $C3
$A727: A5 C3        LDA $C3
$A729: 8D 06 20     STA $2006      ; -> PPU_ADDR
$A72C: A5 C2        LDA $C2
$A72E: 8D 06 20     STA $2006      ; -> PPU_ADDR
$A731: A2 00        LDX #00
$A733: C8           INY
$A734: C0 08        CPY #08
$A736: 90 D8        BCC $A710
$A738: A9 23        LDA #23
$A73A: 8D 06 20     STA $2006      ; -> PPU_ADDR
$A73D: A9 DA        LDA #DA
$A73F: 8D 06 20     STA $2006      ; -> PPU_ADDR
$A742: A9 00        LDA #00
$A744: 8D 07 20     STA $2007      ; -> PPU_DATA
$A747: 8D 07 20     STA $2007      ; -> PPU_DATA
$A74A: A9 23        LDA #23
$A74C: 8D 06 20     STA $2006      ; -> PPU_ADDR
$A74F: A9 E2        LDA #E2
$A751: 8D 06 20     STA $2006      ; -> PPU_ADDR
$A754: A9 00        LDA #00
$A756: 8D 07 20     STA $2007      ; -> PPU_DATA
$A759: 8D 07 20     STA $2007      ; -> PPU_DATA
$A75C: A9 23        LDA #23
$A75E: 8D 06 20     STA $2006      ; -> PPU_ADDR
$A761: A9 EA        LDA #EA
$A763: 8D 06 20     STA $2006      ; -> PPU_ADDR
$A766: A9 00        LDA #00
$A768: 8D 07 20     STA $2007      ; -> PPU_DATA
$A76B: 8D 07 20     STA $2007      ; -> PPU_DATA
$A76E: AD 04 01     LDA $0104
$A771: 8D 05 20     STA $2005      ; -> PPU_SCROLL
$A774: AD 05 01     LDA $0105
$A777: 8D 05 20     STA $2005      ; -> PPU_SCROLL
$A77A: AD 02 01     LDA $0102
$A77D: 09 80        ORA #80
$A77F: 8D 02 01     STA $0102
$A782: 8D 00 20     STA $2000      ; -> PPU_CTRL
$A785: 60           RTS
$A786: 00           BRK
$A787: 00           BRK
$A788: 98           TYA
$A789: A7          .byte $A7
$A78A: 9C          .byte $9C
$A78B: A7          .byte $A7
$A78C: A0 A7        LDY #A7
$A78E: A4 A7        LDY $A7
$A790: A8           TAY
$A791: A7          .byte $A7
$A792: AE A7 B4     LDX $B4A7      ; -> $B4A7
$A795: A7          .byte $A7
$A796: BA           TSX
$A797: A7          .byte $A7
$A798: 00           BRK
$A799: 00           BRK
$A79A: F0 F0        BEQ $A78C
$A79C: 00           BRK
$A79D: 00           BRK
$A79E: 0F          .byte $0F
$A79F: 0F          .byte $0F
$A7A0: F0 F0        BEQ $A792
$A7A2: 00           BRK
$A7A3: 00           BRK
$A7A4: 0F          .byte $0F
$A7A5: 0F          .byte $0F
$A7A6: 00           BRK
$A7A7: 00           BRK
$A7A8: 00           BRK
$A7A9: 00           BRK
$A7AA: 00           BRK
$A7AB: 00           BRK
$A7AC: 0F          .byte $0F
$A7AD: 0F          .byte $0F
$A7AE: 00           BRK
$A7AF: 00           BRK
$A7B0: F0 F0        BEQ $A7A2
$A7B2: 00           BRK
$A7B3: 00           BRK
$A7B4: 00           BRK
$A7B5: 00           BRK
$A7B6: 0F          .byte $0F
$A7B7: 0F          .byte $0F
$A7B8: 00           BRK
$A7B9: 00           BRK
$A7BA: F0 F0        BEQ $A7AC
$A7BC: 00           BRK
$A7BD: 00           BRK
$A7BE: 00           BRK
$A7BF: 00           BRK
$A7C0: AD 39 05     LDA $0539
$A7C3: 8D 03 02     STA $0203
$A7C6: 8D 07 02     STA $0207
$A7C9: AD 3A 05     LDA $053A
$A7CC: 8D 00 02     STA $0200
$A7CF: 18           CLC
$A7D0: 69 08        ADC #08
$A7D2: 8D 04 02     STA $0204
$A7D5: 60           RTS
$A7D6: 20 94 A4     JSR $A494      ; -> $A494
$A7D9: 20 75 AC     JSR $AC75      ; -> $AC75
$A7DC: 20 EA A7     JSR $A7EA      ; -> $A7EA
$A7DF: 20 94 A4     JSR $A494      ; -> $A494
$A7E2: A9 00        LDA #00
$A7E4: 85 04        STA $04
$A7E6: 20 BD AB     JSR $ABBD      ; -> $ABBD
$A7E9: 60           RTS
$A7EA: A9 74        LDA #74
$A7EC: 85 C2        STA $C2
$A7EE: A9 A8        LDA #A8
$A7F0: 85 C3        STA $C3
$A7F2: A9 8F        LDA #8F
$A7F4: 8D 0C 01     STA $010C
$A7F7: A9 0C        LDA #0C
$A7F9: 8D 08 01     STA $0108
$A7FC: A9 0E        LDA #0E
$A7FE: 8D 09 01     STA $0109
$A801: A9 D1        LDA #D1
$A803: 8D 00 01     STA $0100
$A806: A9 80        LDA #80
$A808: 8D 12 01     STA $0112
$A80B: A9 00        LDA #00
$A80D: 8D 01 01     STA $0101
$A810: 8D 11 01     STA $0111
$A813: 8D 10 01     STA $0110
$A816: A5 C0        LDA $C0
$A818: 85 C1        STA $C1
$A81A: A9 C0        LDA #C0
$A81C: 85 CF        STA $CF
$A81E: A9 07        LDA #07
$A820: 85 D0        STA $D0
$A822: 20 21 06     JSR $0621
$A825: A9 28        LDA #28
$A827: 8D 00 01     STA $0100
$A82A: A9 00        LDA #00
$A82C: 8D 01 01     STA $0101
$A82F: A9 31        LDA #31
$A831: 8D 0D 01     STA $010D
$A834: A9 D4        LDA #D4
$A836: 8D 0C 01     STA $010C
$A839: A5 C0        LDA $C0
$A83B: 85 C1        STA $C1
$A83D: A9 0B        LDA #0B
$A83F: 85 C2        STA $C2
$A841: A9 B1        LDA #B1
$A843: 85 C3        STA $C3
$A845: A9 08        LDA #08
$A847: 8D 09 03     STA $0309
$A84A: 20 21 06     JSR $0621
$A84D: A9 3B        LDA #3B
$A84F: 8D 00 01     STA $0100
$A852: A9 00        LDA #00
$A854: 8D 01 01     STA $0101
$A857: A9 0C        LDA #0C
$A859: 8D 08 01     STA $0108
$A85C: A9 0A        LDA #0A
$A85E: 8D 09 01     STA $0109
$A861: A9 5A        LDA #5A
$A863: 8D 10 01     STA $0110
$A866: A9 D4        LDA #D4
$A868: 8D 0C 01     STA $010C
$A86B: A9 08        LDA #08
$A86D: 8D 0E 01     STA $010E
$A870: 20 21 06     JSR $0621
$A873: 60           RTS
$A874: 10 0C        BPL $A882
$A876: 39 02 DA     AND $DA02,Y
$A879: 02          .byte $02
$A87A: E6 02        INC $02
$A87C: 41 03        EOR ($03,X)
$A87E: 00           BRK
$A87F: FF          .byte $FF
$A880: FE 07 7F     INC $7F07,X
$A883: 01 04        ORA ($04,X)
$A885: 80          .byte $80
$A886: E8           INX
$A887: C0 1F        CPY #1F
$A889: 3F          .byte $3F
$A88A: F0 5F        BEQ $A8EB
$A88C: A0 FB        LDY #FB
$A88E: 81 80        STA ($80,X)
$A890: C1 81        CMP ($81,X)
$A892: D4          .byte $D4
$A893: F0 E0        BEQ $A875
$A895: E7          .byte $E7
$A896: E8           INX
$A897: 50 D3        BVC $A86C
$A899: 0F          .byte $0F
$A89A: 08           PHP
$A89B: 07          .byte $07
$A89C: 42          .byte $42
$A89D: 20 D1 FE     JSR $FED1      ; -> $FED1
$A8A0: 60           RTS
$A8A1: D4          .byte $D4
$A8A2: FE 00 FF     INC $FF00,X
$A8A5: 00           BRK
$A8A6: E2          .byte $E2
$A8A7: 1C          .byte $1C
$A8A8: 20 D2 7C     JSR $7CD2
$A8AB: 44          .byte $44
$A8AC: 20 42 D3     JSR $D342      ; -> $D342
$A8AF: 82          .byte $82
$A8B0: BA           TSX
$A8B1: 00           BRK
$A8B2: 41 44        EOR ($44,X)
$A8B4: 80          .byte $80
$A8B5: D4          .byte $D4
$A8B6: FC          .byte $FC
$A8B7: F8           SED
$A8B8: F0 EF        BEQ $A8A9
$A8BA: 48           PHA
$A8BB: D4          .byte $D4
$A8BC: 00           BRK
$A8BD: 03          .byte $03
$A8BE: 07          .byte $07
$A8BF: 00           BRK
$A8C0: 43          .byte $43
$A8C1: 30 D1        BMI $A894
$A8C3: FF          .byte $FF
$A8C4: 50 21        BVC $A8E7
$A8C6: D1 00        CMP ($00),Y
$A8C8: 41 30        EOR ($30,X)
$A8CA: D2          .byte $D2
$A8CB: FE 00 E2     INC $E200,X
$A8CE: 30 20        BMI $A8F0
$A8D0: 21 D3        AND ($D3,X)
$A8D2: 01 FF        ORA ($FF,X)
$A8D4: CF          .byte $CF
$A8D5: 21 D1        AND ($D1,X)
$A8D7: 3F          .byte $3F
$A8D8: 7A          .byte $7A
$A8D9: D1 00        CMP ($00),Y
$A8DB: 79 D2 E8     ADC $E8D2,Y
$A8DE: EB          .byte $EB
$A8DF: 28           PLP
$A8E0: D7          .byte $D7
$A8E1: EB          .byte $EB
$A8E2: E8           INX
$A8E3: E0 F0        CPX #F0
$A8E5: 07          .byte $07
$A8E6: 04          .byte $04
$A8E7: 07          .byte $07
$A8E8: 26 D2        ROL $D2
$A8EA: 07          .byte $07
$A8EB: 08           PHP
$A8EC: 50 D1        BVC $A8BF
$A8EE: FF          .byte $FF
$A8EF: 30 D3        BMI $A8C4
$A8F1: FF          .byte $FF
$A8F2: E0 C0        CPX #C0
$A8F4: 20 D1 FF     JSR $FFD1      ; -> $FFD1
$A8F7: 60           RTS
$A8F8: D1 F8        CMP ($F8),Y
$A8FA: 20 D1 01     JSR $01D1
$A8FD: 21 D1        AND ($D1,X)
$A8FF: 7F          .byte $7F
$A900: 23          .byte $23
$A901: D1 FF        CMP ($FF),Y
$A903: 20 64 21     JSR $2164
$A906: 80          .byte $80
$A907: D2          .byte $D2
$A908: E8           INX
$A909: EB          .byte $EB
$A90A: 28           PLP
$A90B: D4          .byte $D4
$A90C: EB          .byte $EB
$A90D: E8           INX
$A90E: E0 F0        CPX #F0
$A910: 26 D1        ROL $D1
$A912: 07          .byte $07
$A913: 26 D1        ROL $D1
$A915: 07          .byte $07
$A916: 30 D1        BMI $A8E9
$A918: FF          .byte $FF
$A919: 20 D1 FF     JSR $FFD1      ; -> $FFD1
$A91C: 50 D1        BVC $A8EF
$A91E: FF          .byte $FF
$A91F: 20 D1 FF     JSR $FFD1      ; -> $FFD1
$A922: 30 D1        BMI $A8F5
$A924: F8           SED
$A925: 20 D1 F8     JSR $F8D1      ; -> $F8D1
$A928: 20 D1 01     JSR $01D1
$A92B: 23          .byte $23
$A92C: D1 FF        CMP ($FF),Y
$A92E: 23          .byte $23
$A92F: D3          .byte $D3
$A930: FF          .byte $FF
$A931: 01 00        ORA ($00,X)
$A933: 5A          .byte $5A
$A934: D3          .byte $D3
$A935: 3F          .byte $3F
$A936: 7F          .byte $7F
$A937: FF          .byte $FF
$A938: 59 D1 80     EOR $80D1,Y
$A93B: A0 81        LDY #81
$A93D: 40           RTI
$A93E: D2          .byte $D2
$A93F: 20 46 E2     JSR $E246      ; -> $E246
$A942: 89          .byte $89
$A943: 41 D2        EOR ($D2,X)
$A945: DF          .byte $DF
$A946: B9 E2 76     LDA $76E2,Y
$A949: 40           RTI
$A94A: D2          .byte $D2
$A94B: 04          .byte $04
$A94C: 02          .byte $02
$A94D: 25 41        AND $41
$A94F: D2          .byte $D2
$A950: FB          .byte $FB
$A951: FD 22 30     SBC $3022,X
$A954: D5 40        CMP $40,X
$A956: 98           TYA
$A957: A4 A1        LDY $A1
$A959: A0 31        LDY #31
$A95B: D5 BF        CMP $BF,X
$A95D: 67          .byte $67
$A95E: 5B          .byte $5B
$A95F: 5E 5F 30     LSR $305F,X
$A962: D5 8A        CMP $8A,X
$A964: 45 5F        EOR $5F
$A966: 50 57        BVC $A9BF
$A968: 31 D5        AND ($D5),Y
$A96A: 75 BA        ADC $BA,X
$A96C: A0 AF        LDY #AF
$A96E: A8           TAY
$A96F: 30 D5        BMI $A946
$A971: 20 43 F0     JSR $F043      ; -> $F043
$A974: 11 D0        ORA ($D0),Y
$A976: 31 D5        AND ($D5),Y
$A978: DF          .byte $DF
$A979: BC 0F EE     LDY $EE0F,X
$A97C: 2F          .byte $2F
$A97D: 40           RTI
$A97E: D1 FC        CMP ($FC),Y
$A980: 26 D1        ROL $D1
$A982: 94 41        STY $41,X
$A984: D1 03        CMP ($03),Y
$A986: 2F          .byte $2F
$A987: D1 6B        CMP ($6B),Y
$A989: 30 D5        BMI $A960
$A98B: 40           RTI
$A98C: B8           CLV
$A98D: 94 95        STY $95,X
$A98F: 94 31        STY $31,X
$A991: D5 BF        CMP $BF,X
$A993: 47          .byte $47
$A994: 6B          .byte $6B
$A995: 6A           ROR
$A996: 6B          .byte $6B
$A997: 30 D5        BMI $A96E
$A999: 94 52        STY $52,X
$A99B: 4F          .byte $4F
$A99C: 44          .byte $44
$A99D: 57          .byte $57
$A99E: 31 D5        AND ($D5),Y
$A9A0: 6B          .byte $6B
$A9A1: AD B0 BB     LDA $BBB0      ; -> $BBB0
$A9A4: A8           TAY
$A9A5: 30 D5        BMI $A97C
$A9A7: 40           RTI
$A9A8: 70 83        BVS $A92D
$A9AA: F0 22        BEQ $A9CE
$A9AC: 31 D5        AND ($D5),Y
$A9AE: BF          .byte $BF
$A9AF: 8F          .byte $8F
$A9B0: 7C          .byte $7C
$A9B1: 0F          .byte $0F
$A9B2: DD 30 D5     CMP $D530,X
$A9B5: 10 14        BPL $A9CB
$A9B7: D0 7E        BNE $AA37
$A9B9: 50 31        BVC $A9EC
$A9BB: D5 EF        CMP $EF,X
$A9BD: EB          .byte $EB
$A9BE: 2F          .byte $2F
$A9BF: 81 AF        STA ($AF,X)
$A9C1: E2          .byte $E2
$A9C2: 89          .byte $89
$A9C3: D1 8F        CMP ($8F),Y
$A9C5: E2          .byte $E2
$A9C6: 89          .byte $89
$A9C7: D3          .byte $D3
$A9C8: 49 20        EOR #20
$A9CA: 00           BRK
$A9CB: E2          .byte $E2
$A9CC: 76 D1        ROR $D1,X
$A9CE: 70 E2        BVS $A9B2
$A9D0: 76 D4        ROR $D4,X
$A9D2: B6 DF        LDX $DF,Y
$A9D4: FF          .byte $FF
$A9D5: 21 45        AND ($45,X)
$A9D7: D4          .byte $D4
$A9D8: 22          .byte $22
$A9D9: 04          .byte $04
$A9DA: 00           BRK
$A9DB: DE 42 D3     DEC $D342,X
$A9DE: DD FB FF     CMP $FFFB,X
$A9E1: 2E D4 A1     ROL $A1D4      ; -> $A1D4
$A9E4: A4 98        LDY $98
$A9E6: 40           RTI
$A9E7: 20 2D D4     JSR $D42D      ; -> $D42D
$A9EA: 5E 5B 67     LSR $675B,X
$A9ED: BF          .byte $BF
$A9EE: 21 D2        AND ($D2,X)
$A9F0: 40           RTI
$A9F1: 5F          .byte $5F
$A9F2: E2          .byte $E2
$A9F3: 41 D2        EOR ($D2,X)
$A9F5: 43          .byte $43
$A9F6: 80          .byte $80
$A9F7: 20 D2 BF     JSR $BFD2      ; -> $BFD2
$A9FA: A0 E2        LDY #E2
$A9FC: BE D2 BC     LDX $BCD2,Y
$A9FF: 7F          .byte $7F
$AA00: 21 D3        AND ($D3,X)
$AA02: 80          .byte $80
$AA03: F0 03        BEQ $AA08
$AA05: 50 D3        BVC $A9DA
$AA07: 7F          .byte $7F
$AA08: 0F          .byte $0F
$AA09: FC          .byte $FC
$AA0A: 51 D2        EOR ($D2),Y
$AA0C: 64          .byte $64
$AA0D: 84 26        STY $26
$AA0F: D1 38        CMP ($38),Y
$AA11: 30 D2        BMI $A9E5
$AA13: 9B          .byte $9B
$AA14: 7B          .byte $7B
$AA15: 2F          .byte $2F
$AA16: D1 C7        CMP ($C7),Y
$AA18: 31 E2        AND ($E2),Y
$AA1A: 94 D4        STY $D4,X
$AA1C: 95 94        STA $94,X
$AA1E: B8           CLV
$AA1F: 40           RTI
$AA20: 20 E2 6B     JSR $6BE2
$AA23: D4          .byte $D4
$AA24: 6A           ROR
$AA25: 6B          .byte $6B
$AA26: 47          .byte $47
$AA27: BF          .byte $BF
$AA28: 21 D6        AND ($D6,X)
$AA2A: 55 45        EOR $45,X
$AA2C: 55 51        EOR $51,X
$AA2E: 53          .byte $53
$AA2F: 80          .byte $80
$AA30: 20 D6 AA     JSR $AAD6      ; -> $AAD6
$AA33: BA           TSX
$AA34: AA           TAX
$AA35: AE AC 7F     LDX $7FAC
$AA38: 21 D1        AND ($D1,X)
$AA3A: 71 F3        ADC ($F3),Y
$AA3C: 20 D1 60     JSR $60D1
$AA3F: 30 D5        BMI $AA16
$AA41: 8E DF DE     STX $DEDF      ; -> $DEDF
$AA44: DD 9F 31     CMP $319F,X
$AA47: D5 94        CMP $94,X
$AA49: 88           DEY
$AA4A: 48           PHA
$AA4B: 35 42        AND $42,X
$AA4D: 30 D5        BMI $AA24
$AA4F: 6B          .byte $6B
$AA50: 77          .byte $77
$AA51: B7          .byte $B7
$AA52: CA           DEX
$AA53: BD 91 D2     LDA $D291,X
$AA56: F0 E8        BEQ $AA40
$AA58: 70 D7        BVS $AA31
$AA5A: 07          .byte $07
$AA5B: FF          .byte $FF
$AA5C: FC          .byte $FC
$AA5D: FB          .byte $FB
$AA5E: F5 F2        SBC $F2,X
$AA60: E1 60        SBC ($60,X)
$AA62: D6 04        DEC $04,X
$AA64: 0E 0F EF     ASL $EF0F      ; -> $EF0F
$AA67: 07          .byte $07
$AA68: 81 37        STA ($37,X)
$AA6A: D1 00        CMP ($00),Y
$AA6C: E2          .byte $E2
$AA6D: 70 D8        BVS $AA47
$AA6F: 00           BRK
$AA70: 78           SEI
$AA71: 7E 7D 7B     ROR $7B7D,X
$AA74: 8F          .byte $8F
$AA75: 77          .byte $77
$AA76: 57          .byte $57
$AA77: 31 24        AND ($24),Y
$AA79: 3B          .byte $3B
$AA7A: 50 37        BVC $AAB3
$AA7C: D2          .byte $D2
$AA7D: 00           BRK
$AA7E: E0 20        CPX #20
$AA80: D1 F8        CMP ($F8),Y
$AA82: 30 E2        BMI $AA66
$AA84: 0F          .byte $0F
$AA85: D4          .byte $D4
$AA86: F6 01        INC $01,X
$AA88: 03          .byte $03
$AA89: FC          .byte $FC
$AA8A: 20 DB 70     JSR $70DB
$AA8D: 04          .byte $04
$AA8E: 0A           ASL
$AA8F: 0D 0E 08     ORA $080E
$AA92: 00           BRK
$AA93: 01 77        ORA ($77,X)
$AA95: 8B          .byte $8B
$AA96: F1 2C        SBC ($2C),Y
$AA98: D3          .byte $D3
$AA99: F1 01        SBC ($01),Y
$AA9B: 00           BRK
$AA9C: 6B          .byte $6B
$AA9D: D2          .byte $D2
$AA9E: 7F          .byte $7F
$AA9F: FF          .byte $FF
$AAA0: 27          .byte $27
$AAA1: 20 27 50     JSR $5027
$AAA4: D5 41        CMP $41,X
$AAA6: BC A0 A2     LDY $A2A0,X
$AAA9: A0 31        LDY #31
$AAAB: D5 BE        CMP $BE,X
$AAAD: 43          .byte $43
$AAAE: 5F          .byte $5F
$AAAF: 5D 5F 40     EOR $405F,X
$AAB2: D4          .byte $D4
$AAB3: B9 A9 AA     LDA $AAA9,Y
$AAB6: B3          .byte $B3
$AAB7: 41 D4        EOR ($D4,X)
$AAB9: 46 56        LSR $56
$AABB: 55 4C        EOR $4C,X
$AABD: 40           RTI
$AABE: E2          .byte $E2
$AABF: 20 D2 21     JSR $21D2
$AAC2: F1 41        SBC ($41),Y
$AAC4: E2          .byte $E2
$AAC5: DF          .byte $DF
$AAC6: D2          .byte $D2
$AAC7: DE 0E 40     DEC $400E,X      ; -> APU_DMC
$AACA: D4          .byte $D4
$AACB: 88           DEY
$AACC: A8           TAY
$AACD: 48           PHA
$AACE: 7E 41 D4     ROR $D441,X
$AAD1: 77          .byte $77
$AAD2: 57          .byte $57
$AAD3: B7          .byte $B7
$AAD4: 81 40        STA ($40,X)
$AAD6: D4          .byte $D4
$AAD7: 20 40 87     JSR $8740      ; -> $8740
$AADA: 84 41        STY $41
$AADC: D4          .byte $D4
$AADD: DF          .byte $DF
$AADE: BF          .byte $BF
$AADF: 78           SEI
$AAE0: 7B          .byte $7B
$AAE1: 40           RTI
$AAE2: D4          .byte $D4
$AAE3: 04          .byte $04
$AAE4: 02          .byte $02
$AAE5: 81 01        STA ($01,X)
$AAE7: 41 D6        EOR ($D6,X)
$AAE9: FB          .byte $FB
$AAEA: FD 7E FE     SBC $FE7E,X
$AAED: B8           CLV
$AAEE: A2 2E        LDX #2E
$AAF0: D2          .byte $D2
$AAF1: BC 41 20     LDY $2041,X
$AAF4: D2          .byte $D2
$AAF5: 47          .byte $47
$AAF6: 5D 2D D2     EOR $D22D,X
$AAF9: 43          .byte $43
$AAFA: BE 21 D1     LDX $D121,Y
$AAFD: AE E2 AA     LDX $AAE2      ; -> $AAE2
$AB00: D3          .byte $D3
$AB01: B2          .byte $B2
$AB02: A2 22        LDX #22
$AB04: 20 D1 51     JSR $51D1
$AB07: E2          .byte $E2
$AB08: 55 D3        EOR $D3,X
$AB0A: 4D 5D DD     EOR $DD5D      ; -> $DD5D
$AB0D: 21 D3        AND ($D3,X)
$AB0F: 23          .byte $23
$AB10: A5 61        LDA $61
$AB12: E2          .byte $E2
$AB13: 21 D1        AND ($D1,X)
$AB15: E1 20        SBC ($20,X)
$AB17: D3          .byte $D3
$AB18: DC 5A 9E     CPY $9E5A,X
$AB1B: E2          .byte $E2
$AB1C: DE D1 1E     DEC $1ED1,X
$AB1F: 21 D3        AND ($D3,X)
$AB21: 88           DEY
$AB22: 08           PHP
$AB23: 7F          .byte $7F
$AB24: E3          .byte $E3
$AB25: 08           PHP
$AB26: 20 D3 77     JSR $77D3
$AB29: F7          .byte $F7
$AB2A: 80          .byte $80
$AB2B: E3          .byte $E3
$AB2C: F7          .byte $F7
$AB2D: 21 D2        AND ($D2,X)
$AB2F: 84 87        STY $87
$AB31: E3          .byte $E3
$AB32: 84 D5        STY $D5
$AB34: 44          .byte $44
$AB35: 20 00 7B     JSR $7B00
$AB38: 78           SEI
$AB39: E3          .byte $E3
$AB3A: 7B          .byte $7B
$AB3B: D5 BB        CMP $BB,X
$AB3D: DF          .byte $DF
$AB3E: FF          .byte $FF
$AB3F: 21 81        AND ($81,X)
$AB41: 35 D5        AND $D5,X
$AB43: 22          .byte $22
$AB44: 04          .byte $04
$AB45: 00           BRK
$AB46: DE 7E 32     DEC $327E,X
$AB49: D3          .byte $D3
$AB4A: DD FB FF     CMP $FFFB,X
$AB4D: 00           BRK
$AB4E: 00           BRK
$AB4F: 00           BRK
$AB50: 00           BRK
$AB51: 00           BRK
$AB52: 05 04        ORA $04
$AB54: 01 05        ORA ($05,X)
$AB56: 50 40        BVC $AB98
$AB58: 10 00        BPL $AB5A
$AB5A: 00           BRK
$AB5B: 12          .byte $12
$AB5C: 0E 06 07     ASL $0706
$AB5F: 08           PHP
$AB60: 09 0F        ORA #0F
$AB62: 10 11        BPL $AB75
$AB64: 02          .byte $02
$AB65: 03          .byte $03
$AB66: 04          .byte $04
$AB67: 05 0A        ORA $0A
$AB69: 0B          .byte $0B
$AB6A: C0 40        CPY #40
$AB6C: F4          .byte $F4
$AB6D: 02          .byte $02
$AB6E: 20 F4 06     JSR $06F4
$AB71: 20 F8 06     JSR $06F8
$AB74: 20 F4 0E     JSR $0EF4
$AB77: 20 F4 0E     JSR $0EF4
$AB7A: C0 40        CPY #40
$AB7C: F3          .byte $F3
$AB7D: 12          .byte $12
$AB7E: D1 12        CMP ($12),Y
$AB80: 20 F4 15     JSR $15F4
$AB83: 20 F4 19     JSR $19F4
$AB86: D4          .byte $D4
$AB87: 12          .byte $12
$AB88: 1D 1E 12     ORA $121E,X
$AB8B: 20 F4 1F     JSR $1FF4
$AB8E: 20 F4 23     JSR $23F4
$AB91: C0 40        CPY #40
$AB93: F4          .byte $F4
$AB94: 06 20        ASL $20
$AB96: F4          .byte $F4
$AB97: 27          .byte $27
$AB98: 60           RTS
$AB99: F4          .byte $F4
$AB9A: 0E 20 D1     ASL $D120      ; -> $D120
$AB9D: 0E F3 2B     ASL $2BF3
$ABA0: C0 A0        CPY #A0
$ABA2: F4          .byte $F4
$ABA3: 2E 20 D4     ROL $D420      ; -> $D420
$ABA6: 12          .byte $12
$ABA7: 32          .byte $32
$ABA8: 33          .byte $33
$ABA9: 12          .byte $12
$ABAA: 60           RTS
$ABAB: F4          .byte $F4
$ABAC: 34          .byte $34
$ABAD: 20 D4 12     JSR $12D4
$ABB0: 38           SEC
$ABB1: 39 12 60     AND $6012,Y
$ABB4: 00           BRK
$ABB5: 0D 30 10     ORA $1030
$ABB8: 0C          .byte $0C
$ABB9: 0D 0C 38     ORA $380C
$ABBC: 16 A5        ASL $A5,X
$ABBE: 04          .byte $04
$ABBF: C9 03        CMP #03
$ABC1: 90 0D        BCC $ABD0
$ABC3: A9 03        LDA #03
$ABC5: 20 D7 AB     JSR $ABD7      ; -> $ABD7
$ABC8: A5 04        LDA $04
$ABCA: 38           SEC
$ABCB: E9 03        SBC #03
$ABCD: 4C 1E AC     JMP $AC1E      ; -> $AC1E
$ABD0: A9 02        LDA #02
$ABD2: 20 1E AC     JSR $AC1E      ; -> $AC1E
$ABD5: A5 04        LDA $04
$ABD7: 0A           ASL
$ABD8: 0A           ASL
$ABD9: 69 0E        ADC #0E
$ABDB: 85 C2        STA $C2
$ABDD: A9 AC        LDA #AC
$ABDF: 69 00        ADC #00
$ABE1: 85 C3        STA $C3
$ABE3: A9 CC        LDA #CC
$ABE5: 8D 00 01     STA $0100
$ABE8: A9 00        LDA #00
$ABEA: 8D 01 01     STA $0101
$ABED: A5 C0        LDA $C0
$ABEF: 85 C1        STA $C1
$ABF1: A9 00        LDA #00
$ABF3: 8D 0C 01     STA $010C
$ABF6: A9 10        LDA #10
$ABF8: 8D 09 01     STA $0109
$ABFB: A9 0C        LDA #0C
$ABFD: 8D 08 01     STA $0108
$AC00: A9 10        LDA #10
$AC02: 8D 0B 01     STA $010B
$AC05: A9 04        LDA #04
$AC07: 8D 0A 01     STA $010A
$AC0A: 20 21 06     JSR $0621
$AC0D: 60           RTS
$AC0E: F0 40        BEQ $AC50
$AC10: 10 50        BPL $AC62
$AC12: 50 C0        BVC $ABD4
$AC14: 30 50        BMI $AC66
$AC16: 50 40        BVC $AC58
$AC18: 10 F0        BPL $AC0A
$AC1A: 50 40        BVC $AC5C
$AC1C: 10 50        BPL $AC6E
$AC1E: 85 C2        STA $C2
$AC20: 0A           ASL
$AC21: 65 C2        ADC $C2
$AC23: 69 58        ADC #58
$AC25: 85 C2        STA $C2
$AC27: A9 AC        LDA #AC
$AC29: 69 00        ADC #00
$AC2B: 85 C3        STA $C3
$AC2D: A9 CC        LDA #CC
$AC2F: 8D 00 01     STA $0100
$AC32: A9 00        LDA #00
$AC34: 8D 01 01     STA $0101
$AC37: A5 C0        LDA $C0
$AC39: 85 C1        STA $C1
$AC3B: A9 00        LDA #00
$AC3D: 8D 0C 01     STA $010C
$AC40: A9 18        LDA #18
$AC42: 8D 09 01     STA $0109
$AC45: A9 0C        LDA #0C
$AC47: 8D 08 01     STA $0108
$AC4A: A9 0C        LDA #0C
$AC4C: 8D 0B 01     STA $010B
$AC4F: A9 04        LDA #04
$AC51: 8D 0A 01     STA $010A
$AC54: 20 21 06     JSR $0621
$AC57: 60           RTS
$AC58: 0F          .byte $0F
$AC59: 04          .byte $04
$AC5A: 01 05        ORA ($05,X)
$AC5C: 0C          .byte $0C
$AC5D: 03          .byte $03
$AC5E: 05 04        ORA $04
$AC60: 01 20        ORA ($20,X)
$AC62: 94 A4        STY $A4,X
$AC64: 20 75 AC     JSR $AC75      ; -> $AC75
$AC67: 20 53 AE     JSR $AE53      ; -> $AE53
$AC6A: 20 94 A4     JSR $A494      ; -> $A494
$AC6D: A9 00        LDA #00
$AC6F: 85 04        STA $04
$AC71: 20 38 B1     JSR $B138      ; -> $B138
$AC74: 60           RTS
$AC75: A9 B9        LDA #B9
$AC77: 85 C2        STA $C2
$AC79: A9 AC        LDA #AC
$AC7B: 85 C3        STA $C3
$AC7D: A9 70        LDA #70
$AC7F: 8D 0C 01     STA $010C
$AC82: A9 0A        LDA #0A
$AC84: 8D 08 01     STA $0108
$AC87: A9 08        LDA #08
$AC89: 8D 09 01     STA $0109
$AC8C: A9 D1        LDA #D1
$AC8E: 8D 00 01     STA $0100
$AC91: A9 80        LDA #80
$AC93: 8D 12 01     STA $0112
$AC96: A9 00        LDA #00
$AC98: 8D 01 01     STA $0101
$AC9B: 8D 11 01     STA $0111
$AC9E: 8D 10 01     STA $0110
$ACA1: A5 C0        LDA $C0
$ACA3: 85 C1        STA $C1
$ACA5: A9 C0        LDA #C0
$ACA7: 85 CF        STA $CF
$ACA9: A9 07        LDA #07
$ACAB: 85 D0        STA $D0
$ACAD: 20 21 06     JSR $0621
$ACB0: A9 18        LDA #18
$ACB2: 8D 00 01     STA $0100
$ACB5: 20 21 06     JSR $0621
$ACB8: 60           RTS
$ACB9: 14          .byte $14
$ACBA: 14          .byte $14
$ACBB: 1C          .byte $1C
$ACBC: 04          .byte $04
$ACBD: 08           PHP
$ACBE: 01 21        ORA ($21,X)
$ACC0: 01 8A        ORA ($8A,X)
$ACC2: 01 00        ORA ($00,X)
$ACC4: FF          .byte $FF
$ACC5: 80          .byte $80
$ACC6: 0E 7F 70     ASL $707F
$ACC9: 01 10        ORA ($10,X)
$ACCB: 02          .byte $02
$ACCC: D0 87        BNE $AC55
$ACCE: FE CE FC     INC $FCCE,X
$ACD1: 77          .byte $77
$ACD2: D9 C1 A1     CMP $A1C1,Y
$ACD5: 22          .byte $22
$ACD6: 51 D3        EOR ($D3),Y
$ACD8: 00           BRK
$ACD9: 7F          .byte $7F
$ACDA: 70 61        BVS $AD3D
$ACDC: 20 51 D3     JSR $D351      ; -> $D351
$ACDF: 00           BRK
$ACE0: FF          .byte $FF
$ACE1: 00           BRK
$ACE2: 51 D1        EOR ($D1),Y
$ACE4: FE 20 51     INC $5120,X
$ACE7: D3          .byte $D3
$ACE8: 00           BRK
$ACE9: FE 0E 22     INC $220E,X
$ACEC: D6 83        DEC $83,X
$ACEE: 82          .byte $82
$ACEF: 83          .byte $83
$ACF0: 82          .byte $82
$ACF1: 83          .byte $83
$ACF2: 82          .byte $82
$ACF3: 2E E2 74     ROL $74E2
$ACF6: D4          .byte $D4
$ACF7: 75 74        ADC $74,X
$ACF9: 75 74        ADC $74,X
$ACFB: 20 D6 FE     JSR $FED6      ; -> $FED6
$ACFE: AA           TAX
$ACFF: 56 AA        LSR $AA,X
$AD01: 56 AA        LSR $AA,X
$AD03: 21 D7        AND ($D7,X)
$AD05: 01 A9        ORA ($A9,X)
$AD07: 55 A9        EOR $A9,X
$AD09: 55 A9        EOR $A9,X
$AD0B: FF          .byte $FF
$AD0C: 72          .byte $72
$AD0D: D1 00        CMP ($00),Y
$AD0F: 74          .byte $74
$AD10: D1 FD        CMP ($FD),Y
$AD12: 76 D1        ROR $D1,X
$AD14: 00           BRK
$AD15: 7D D1 FF     ADC $FFD1,X
$AD18: 80          .byte $80
$AD19: 21 D1        AND ($D1,X)
$AD1B: C0 E4        CPY #E4
$AD1D: DF          .byte $DF
$AD1E: D1 FB        CMP ($FB),Y
$AD20: 78           SEI
$AD21: D1 00        CMP ($00),Y
$AD23: E2          .byte $E2
$AD24: F9 D1 19     SBC $19D1,Y
$AD27: 4F          .byte $4F
$AD28: D1 FF        CMP ($FF),Y
$AD2A: 80          .byte $80
$AD2B: 31 D5        AND ($D5),Y
$AD2D: 9E          .byte $9E
$AD2E: CC E1 F3     CPY $F3E1      ; -> $F3E1
$AD31: D0 77        BNE $ADAA
$AD33: D1 0E        CMP ($0E),Y
$AD35: 3C          .byte $3C
$AD36: D1 4E        CMP ($4E),Y
$AD38: 3C          .byte $3C
$AD39: D1 83        CMP ($83),Y
$AD3B: 22          .byte $22
$AD3C: D1 83        CMP ($83),Y
$AD3E: 42          .byte $42
$AD3F: D1 74        CMP ($74),Y
$AD41: 2E D1 74     ROL $74D1
$AD44: 4E D4 FE     LSR $FED4      ; -> $FED4
$AD47: F8           SED
$AD48: 70 FE        BVS $AD48
$AD4A: 40           RTI
$AD4B: D4          .byte $D4
$AD4C: 01 07        ORA ($07,X)
$AD4E: 8F          .byte $8F
$AD4F: 01 41        ORA ($41,X)
$AD51: 72          .byte $72
$AD52: D1 00        CMP ($00),Y
$AD54: 24 E2        BIT $E2
$AD56: 60           RTS
$AD57: 24 D2        BIT $D2
$AD59: 2A           ROL
$AD5A: 00           BRK
$AD5B: 76 D1        ROR $D1,X
$AD5D: 00           BRK
$AD5E: 2D E2 0C     AND $0CE2
$AD61: 2D D1 A8     AND $A8D1      ; -> $A8D1
$AD64: 90 E3        BCC $AD49
$AD66: DF          .byte $DF
$AD67: D1 C0        CMP ($C0),Y
$AD69: 21 D2        AND ($D2,X)
$AD6B: AA           TAX
$AD6C: 00           BRK
$AD6D: 78           SEI
$AD6E: D1 00        CMP ($00),Y
$AD70: 3F          .byte $3F
$AD71: D1 19        CMP ($19),Y
$AD73: E2          .byte $E2
$AD74: F9 D1 A9     SBC $A9D1,Y
$AD77: 90 D3        BCC $AD4C
$AD79: E1 CC        SBC ($CC,X)
$AD7B: 9E          .byte $9E
$AD7C: 31 D2        AND ($D2),Y
$AD7E: 55 00        EOR $00,X
$AD80: 87          .byte $87
$AD81: 2C D1 4E     BIT $4ED1
$AD84: 3C          .byte $3C
$AD85: D3          .byte $D3
$AD86: 4E 0E 8F     LSR $8F0E      ; -> $8F0E
$AD89: 42          .byte $42
$AD8A: 3A          .byte $3A
$AD8B: D1 70        CMP ($70),Y
$AD8D: 34          .byte $34
$AD8E: 45 D1        EOR $D1
$AD90: FF          .byte $FF
$AD91: 40           RTI
$AD92: 31 D1        AND ($D1),Y
$AD94: 00           BRK
$AD95: 31 40        AND ($40),Y
$AD97: D1 F0        CMP ($F0),Y
$AD99: 30 D1        BMI $AD6C
$AD9B: 10 39        BPL $ADD6
$AD9D: D1 0E        CMP ($0E),Y
$AD9F: 3B          .byte $3B
$ADA0: 43          .byte $43
$ADA1: 8A           TXA
$ADA2: 85 81        STA $81
$ADA4: 80          .byte $80
$ADA5: 89          .byte $89
$ADA6: 83          .byte $83
$ADA7: D3          .byte $D3
$ADA8: 87          .byte $87
$ADA9: 80          .byte $80
$ADAA: 8F          .byte $8F
$ADAB: 42          .byte $42
$ADAC: D1 00        CMP ($00),Y
$ADAE: 35 44        AND $44,X
$ADB0: D4          .byte $D4
$ADB1: 00           BRK
$ADB2: FF          .byte $FF
$ADB3: 00           BRK
$ADB4: FF          .byte $FF
$ADB5: 80          .byte $80
$ADB6: 41 D4        EOR ($D4,X)
$ADB8: 00           BRK
$ADB9: D0 10        BNE $ADCB
$ADBB: F0 50        BEQ $AE0D
$ADBD: 33          .byte $33
$ADBE: 4B          .byte $4B
$ADBF: 10 00        BPL $ADC1
$ADC1: C0 F0        CPY #F0
$ADC3: F0 30        BEQ $ADF5
$ADC5: 00           BRK
$ADC6: 00           BRK
$ADC7: 00           BRK
$ADC8: 00           BRK
$ADC9: 00           BRK
$ADCA: 00           BRK
$ADCB: 00           BRK
$ADCC: 00           BRK
$ADCD: 00           BRK
$ADCE: 00           BRK
$ADCF: 00           BRK
$ADD0: 00           BRK
$ADD1: 00           BRK
$ADD2: 00           BRK
$ADD3: 00           BRK
$ADD4: 00           BRK
$ADD5: 00           BRK
$ADD6: 00           BRK
$ADD7: 00           BRK
$ADD8: 00           BRK
$ADD9: 00           BRK
$ADDA: 18           CLC
$ADDB: 00           BRK
$ADDC: 02          .byte $02
$ADDD: 15 1B        ORA $1B,X
$ADDF: 17          .byte $17
$ADE0: 19 01 03     ORA $0301,Y
$ADE3: 04          .byte $04
$ADE4: 05 06        ORA $06
$ADE6: 07          .byte $07
$ADE7: 08           PHP
$ADE8: 09 0A        ORA #0A
$ADEA: C1 81        CMP ($81,X)
$ADEC: D1 01        CMP ($01),Y
$ADEE: C2          .byte $C2
$ADEF: 62          .byte $62
$ADF0: F3          .byte $F3
$ADF1: 03          .byte $03
$ADF2: C1 F8        CMP ($F8,X)
$ADF4: 06 C1        ASL $C1
$ADF6: F8           SED
$ADF7: 0E C3 53     ASL $53C3
$ADFA: F3          .byte $F3
$ADFB: 16 C0        ASL $C0,X
$ADFD: 50 D2        BVC $ADD1
$ADFF: 19 17 C0     ORA $C017,Y
$AE02: 60           RTS
$AE03: D2          .byte $D2
$AE04: 19 17 C0     ORA $C017,Y
$AE07: 60           RTS
$AE08: D2          .byte $D2
$AE09: 19 17 C0     ORA $C017,Y
$AE0C: 60           RTS
$AE0D: D2          .byte $D2
$AE0E: 19 17 C0     ORA $C017,Y
$AE11: 60           RTS
$AE12: D2          .byte $D2
$AE13: 19 17 C0     ORA $C017,Y
$AE16: 60           RTS
$AE17: D2          .byte $D2
$AE18: 19 17 C0     ORA $C017,Y
$AE1B: 60           RTS
$AE1C: D2          .byte $D2
$AE1D: 19 17 C0     ORA $C017,Y
$AE20: 60           RTS
$AE21: D2          .byte $D2
$AE22: 19 17 C0     ORA $C017,Y
$AE25: 60           RTS
$AE26: D2          .byte $D2
$AE27: 19 17 C0     ORA $C017,Y
$AE2A: 60           RTS
$AE2B: D2          .byte $D2
$AE2C: 19 17 C0     ORA $C017,Y
$AE2F: 60           RTS
$AE30: D2          .byte $D2
$AE31: 19 17 C0     ORA $C017,Y
$AE34: 60           RTS
$AE35: D2          .byte $D2
$AE36: 19 17 C0     ORA $C017,Y
$AE39: 60           RTS
$AE3A: F3          .byte $F3
$AE3B: 19 C4 54     ORA $54C4,Y
$AE3E: D1 1C        CMP ($1C),Y
$AE40: C1 81        CMP ($81,X)
$AE42: 00           BRK
$AE43: 0D 30 10     ORA $1030
$AE46: 0C          .byte $0C
$AE47: 0D 0C 38     ORA $380C
$AE4A: 16 0D        ASL $0D,X
$AE4C: 30 38        BMI $AE86
$AE4E: 0C          .byte $0C
$AE4F: 0D 30 11     ORA $1130
$AE52: 02          .byte $02
$AE53: A9 77        LDA #77
$AE55: 85 C2        STA $C2
$AE57: A9 AF        LDA #AF
$AE59: 85 C3        STA $C3
$AE5B: A9 8F        LDA #8F
$AE5D: 8D 0C 01     STA $010C
$AE60: A9 0E        LDA #0E
$AE62: 8D 08 01     STA $0108
$AE65: 8D 09 01     STA $0109
$AE68: A9 D1        LDA #D1
$AE6A: 8D 00 01     STA $0100
$AE6D: A9 80        LDA #80
$AE6F: 8D 12 01     STA $0112
$AE72: A9 00        LDA #00
$AE74: 8D 01 01     STA $0101
$AE77: 8D 11 01     STA $0111
$AE7A: 8D 10 01     STA $0110
$AE7D: A5 C0        LDA $C0
$AE7F: 85 C1        STA $C1
$AE81: A9 C0        LDA #C0
$AE83: 85 CF        STA $CF
$AE85: A9 07        LDA #07
$AE87: 85 D0        STA $D0
$AE89: 20 21 06     JSR $0621
$AE8C: A9 28        LDA #28
$AE8E: 8D 00 01     STA $0100
$AE91: A9 00        LDA #00
$AE93: 8D 01 01     STA $0101
$AE96: A9 31        LDA #31
$AE98: 8D 0D 01     STA $010D
$AE9B: A9 AD        LDA #AD
$AE9D: 8D 0C 01     STA $010C
$AEA0: A5 C0        LDA $C0
$AEA2: 85 C1        STA $C1
$AEA4: A9 02        LDA #02
$AEA6: 85 C2        STA $C2
$AEA8: A9 B1        LDA #B1
$AEAA: 85 C3        STA $C3
$AEAC: A9 08        LDA #08
$AEAE: 8D 09 03     STA $0309
$AEB1: 20 21 06     JSR $0621
$AEB4: A9 28        LDA #28
$AEB6: 8D 00 01     STA $0100
$AEB9: A9 00        LDA #00
$AEBB: 8D 01 01     STA $0101
$AEBE: A9 21        LDA #21
$AEC0: 8D 0D 01     STA $010D
$AEC3: A9 BD        LDA #BD
$AEC5: 8D 0C 01     STA $010C
$AEC8: A5 C0        LDA $C0
$AECA: 85 C1        STA $C1
$AECC: A9 14        LDA #14
$AECE: 85 C2        STA $C2
$AED0: A9 B1        LDA #B1
$AED2: 85 C3        STA $C3
$AED4: A9 04        LDA #04
$AED6: 8D 09 03     STA $0309
$AED9: 20 21 06     JSR $0621
$AEDC: A9 28        LDA #28
$AEDE: 8D 00 01     STA $0100
$AEE1: A9 00        LDA #00
$AEE3: 8D 01 01     STA $0101
$AEE6: A9 21        LDA #21
$AEE8: 8D 0D 01     STA $010D
$AEEB: A9 C5        LDA #C5
$AEED: 8D 0C 01     STA $010C
$AEF0: A5 C0        LDA $C0
$AEF2: 85 C1        STA $C1
$AEF4: A9 18        LDA #18
$AEF6: 85 C2        STA $C2
$AEF8: A9 B1        LDA #B1
$AEFA: 85 C3        STA $C3
$AEFC: A9 04        LDA #04
$AEFE: 8D 09 03     STA $0309
$AF01: 20 21 06     JSR $0621
$AF04: A9 3B        LDA #3B
$AF06: 8D 00 01     STA $0100
$AF09: A9 00        LDA #00
$AF0B: 8D 01 01     STA $0101
$AF0E: A9 0C        LDA #0C
$AF10: 8D 08 01     STA $0108
$AF13: A9 0A        LDA #0A
$AF15: 8D 09 01     STA $0109
$AF18: A9 5A        LDA #5A
$AF1A: 8D 10 01     STA $0110
$AF1D: A9 AD        LDA #AD
$AF1F: 8D 0C 01     STA $010C
$AF22: A9 08        LDA #08
$AF24: 8D 0E 01     STA $010E
$AF27: 20 21 06     JSR $0621
$AF2A: A9 3B        LDA #3B
$AF2C: 8D 00 01     STA $0100
$AF2F: A9 00        LDA #00
$AF31: 8D 01 01     STA $0101
$AF34: A9 0E        LDA #0E
$AF36: 8D 08 01     STA $0108
$AF39: A9 12        LDA #12
$AF3B: 8D 09 01     STA $0109
$AF3E: A9 5A        LDA #5A
$AF40: 8D 10 01     STA $0110
$AF43: A9 BD        LDA #BD
$AF45: 8D 0C 01     STA $010C
$AF48: A9 04        LDA #04
$AF4A: 8D 0E 01     STA $010E
$AF4D: 20 21 06     JSR $0621
$AF50: A9 3B        LDA #3B
$AF52: 8D 00 01     STA $0100
$AF55: A9 00        LDA #00
$AF57: 8D 01 01     STA $0101
$AF5A: A9 16        LDA #16
$AF5C: 8D 08 01     STA $0108
$AF5F: A9 12        LDA #12
$AF61: 8D 09 01     STA $0109
$AF64: A9 5A        LDA #5A
$AF66: 8D 10 01     STA $0110
$AF69: A9 C5        LDA #C5
$AF6B: 8D 0C 01     STA $010C
$AF6E: A9 04        LDA #04
$AF70: 8D 0E 01     STA $010E
$AF73: 20 21 06     JSR $0621
$AF76: 60           RTS
$AF77: 0C          .byte $0C
$AF78: 06 1C        ASL $1C
$AF7A: 04          .byte $04
$AF7B: 44          .byte $44
$AF7C: 01 4A        ORA ($4A,X)
$AF7E: 01 7B        ORA ($7B,X)
$AF80: 01 00        ORA ($00,X)
$AF82: FF          .byte $FF
$AF83: 7F          .byte $7F
$AF84: F7          .byte $F7
$AF85: 43          .byte $43
$AF86: F8           SED
$AF87: 58           CLI
$AF88: 03          .byte $03
$AF89: 07          .byte $07
$AF8A: F0 01        BEQ $AF8D
$AF8C: 1F          .byte $1F
$AF8D: C0 DF        CPY #DF
$AF8F: 14          .byte $14
$AF90: 80          .byte $80
$AF91: 81 80        STA ($80,X)
$AF93: D1 F7        CMP ($F7),Y
$AF95: E3          .byte $E3
$AF96: EF          .byte $EF
$AF97: E2          .byte $E2
$AF98: CF          .byte $CF
$AF99: D2          .byte $D2
$AF9A: FE F8 80     INC $80F8,X
$AF9D: 29 DE        AND #DE
$AF9F: E0 C0        CPX #C0
$AFA1: 88           DEY
$AFA2: 14          .byte $14
$AFA3: 0A           ASL
$AFA4: 14          .byte $14
$AFA5: 00           BRK
$AFA6: 07          .byte $07
$AFA7: 0E 1E 37     ASL $371E
$AFAA: 6B          .byte $6B
$AFAB: F5 EB        SBC $EB,X
$AFAD: 22          .byte $22
$AFAE: 21 D1        AND ($D1,X)
$AFB0: 1F          .byte $1F
$AFB1: E2          .byte $E2
$AFB2: 0F          .byte $0F
$AFB3: D1 1F        CMP ($1F),Y
$AFB5: 50 E2        BVC $AF99
$AFB7: E0 D1        CPX #D1
$AFB9: C0 30        CPY #30
$AFBB: 2A           ROL
$AFBC: D2          .byte $D2
$AFBD: 04          .byte $04
$AFBE: 06 20        ASL $20
$AFC0: 42          .byte $42
$AFC1: D3          .byte $D3
$AFC2: 7B          .byte $7B
$AFC3: 79 7E 20     ADC $207E,Y
$AFC6: D7          .byte $D7
$AFC7: 70 E8        BVS $AFB1
$AFC9: F8           SED
$AFCA: F0 F8        BEQ $AFC4
$AFCC: 60           RTS
$AFCD: 00           BRK
$AFCE: 71 32        ADC ($32),Y
$AFD0: D2          .byte $D2
$AFD1: 1F          .byte $1F
$AFD2: 5F          .byte $5F
$AFD3: 34          .byte $34
$AFD4: 40           RTI
$AFD5: E2          .byte $E2
$AFD6: 40           RTI
$AFD7: 26 C1        ROL $C1
$AFD9: 41 D3        EOR ($D3,X)
$AFDB: 3F          .byte $3F
$AFDC: 27          .byte $27
$AFDD: A7          .byte $A7
$AFDE: E2          .byte $E2
$AFDF: B7          .byte $B7
$AFE0: D3          .byte $D3
$AFE1: 84 FD        STY $FD
$AFE3: FC          .byte $FC
$AFE4: 80          .byte $80
$AFE5: D8           CLD
$AFE6: FB          .byte $FB
$AFE7: C7          .byte $C7
$AFE8: B1 BC        LDA ($BC),Y
$AFEA: BF          .byte $BF
$AFEB: 1F          .byte $1F
$AFEC: E3          .byte $E3
$AFED: 3C          .byte $3C
$AFEE: 20 D5 20     JSR $20D5
$AFF1: 14          .byte $14
$AFF2: 2A           ROL
$AFF3: 15 02        ORA $02,X
$AFF5: 20 D0 C0     JSR $C0D0      ; -> $C0D0
$AFF8: F0 60        BEQ $B05A
$AFFA: 80          .byte $80
$AFFB: E0 F8        CPX #F8
$AFFD: 77          .byte $77
$AFFE: 3F          .byte $3F
$AFFF: 0E 00 0F     ASL $0F00
$B002: 8F          .byte $8F
$B003: 47          .byte $47
$B004: A8           TAY
$B005: 57          .byte $57
$B006: 2F          .byte $2F
$B007: D7          .byte $D7
$B008: EF          .byte $EF
$B009: 77          .byte $77
$B00A: 37          .byte $37
$B00B: 0B          .byte $0B
$B00C: 01 00        ORA ($00,X)
$B00E: B0 30        BCS $B040
$B010: 2F          .byte $2F
$B011: D5 F0        CMP $F0,X
$B013: 7E B0 00     ROR $00B0,X
$B016: 01 60        ORA ($60,X)
$B018: DA          .byte $DA
$B019: 79 7E 7F     ADC $7F7E,Y
$B01C: 7C          .byte $7C
$B01D: 71 67        ADC ($67),Y
$B01F: 7C          .byte $7C
$B020: 70 00        BVS $B022
$B022: 80          .byte $80
$B023: 60           RTS
$B024: D8           CLD
$B025: FF          .byte $FF
$B026: 7F          .byte $7F
$B027: FF          .byte $FF
$B028: 3F          .byte $3F
$B029: 87          .byte $87
$B02A: FB          .byte $FB
$B02B: 7F          .byte $7F
$B02C: 1F          .byte $1F
$B02D: 84 86        STY $86
$B02F: E2          .byte $E2
$B030: FD D1 FC     SBC $FCD1,X
$B033: 51 2A        EOR ($2A),Y
$B035: 60           RTS
$B036: D6 C7        DEC $C7,X
$B038: F8           SED
$B039: 7F          .byte $7F
$B03A: 8F          .byte $8F
$B03B: D0 DE        BNE $B01B
$B03D: 2D D4 C0     AND $C0D4      ; -> $C0D4
$B040: F8           SED
$B041: 7F          .byte $7F
$B042: 0F          .byte $0F
$B043: 40           RTI
$B044: D3          .byte $D3
$B045: 87          .byte $87
$B046: F7          .byte $F7
$B047: 07          .byte $07
$B048: 21 D3        AND ($D3,X)
$B04A: 3C          .byte $3C
$B04B: C1 F7        CMP ($F7,X)
$B04D: 38           SEC
$B04E: 21 D1        AND ($D1,X)
$B050: 3C          .byte $3C
$B051: 20 D1 8E     JSR $8ED1      ; -> $8ED1
$B054: E2          .byte $E2
$B055: FE D3 F0     INC $F0D3,X
$B058: 87          .byte $87
$B059: 37          .byte $37
$B05A: 23          .byte $23
$B05B: D1 8E        CMP ($8E),Y
$B05D: E2          .byte $E2
$B05E: FE D2 F0     INC $F0D2,X
$B061: 80          .byte $80
$B062: 30 D3        BMI $B037
$B064: 05 0C        ORA $0C
$B066: 02          .byte $02
$B067: 50 D4        BVC $B03D
$B069: 60           RTS
$B06A: 40           RTI
$B06B: 70 7C        BVS $B0E9
$B06D: 42          .byte $42
$B06E: D5 60        CMP $60,X
$B070: 40           RTI
$B071: 14          .byte $14
$B072: 09 10        ORA #10
$B074: 28           PLP
$B075: D9 16 07     CMP $0716,Y
$B078: 00           BRK
$B079: 1E 5D D0     ASL $D05D,X
$B07C: 90 C0        BCC $B03E
$B07E: D0 24        BNE $B0A4
$B080: E2          .byte $E2
$B081: C3          .byte $C3
$B082: D2          .byte $D2
$B083: 03          .byte $03
$B084: 83          .byte $83
$B085: 27          .byte $27
$B086: 26 E2        ROL $E2
$B088: D8           CLD
$B089: D4          .byte $D4
$B08A: 18           CLC
$B08B: 38           SEC
$B08C: 78           SEI
$B08D: F8           SED
$B08E: 2D D2 FF     AND $FFD2      ; -> $FFD2
$B091: DF          .byte $DF
$B092: 41 80        EOR ($80,X)
$B094: 63          .byte $63
$B095: D2          .byte $D2
$B096: FF          .byte $FF
$B097: F7          .byte $F7
$B098: 80          .byte $80
$B099: 23          .byte $23
$B09A: D2          .byte $D2
$B09B: FF          .byte $FF
$B09C: F7          .byte $F7
$B09D: 41 90        EOR ($90,X)
$B09F: D2          .byte $D2
$B0A0: DF          .byte $DF
$B0A1: C0 25        CPY #25
$B0A3: 31 D4        AND ($D4),Y
$B0A5: 00           BRK
$B0A6: 1F          .byte $1F
$B0A7: 00           BRK
$B0A8: 03          .byte $03
$B0A9: 40           RTI
$B0AA: D2          .byte $D2
$B0AB: 14          .byte $14
$B0AC: F0 30        BEQ $B0DE
$B0AE: 31 D4        AND ($D4),Y
$B0B0: 11 F3        ORA ($F3),Y
$B0B2: 07          .byte $07
$B0B3: FF          .byte $FF
$B0B4: 40           RTI
$B0B5: 57          .byte $57
$B0B6: 31 45        AND ($45),Y
$B0B8: C0 81        CPY #81
$B0BA: 00           BRK
$B0BB: FF          .byte $FF
$B0BC: 00           BRK
$B0BD: A9 05        LDA #05
$B0BF: 00           BRK
$B0C0: 05 00        ORA $00
$B0C2: 1C          .byte $1C
$B0C3: 01 02        ORA ($02,X)
$B0C5: 03          .byte $03
$B0C6: 04          .byte $04
$B0C7: 05 06        ORA $06
$B0C9: 08           PHP
$B0CA: 09 0A        ORA #0A
$B0CC: 0B          .byte $0B
$B0CD: 0C          .byte $0C
$B0CE: 0D 0E 0F     ORA $0F0E
$B0D1: F4          .byte $F4
$B0D2: 00           BRK
$B0D3: 40           RTI
$B0D4: F3          .byte $F3
$B0D5: 04          .byte $04
$B0D6: D1 00        CMP ($00),Y
$B0D8: F4          .byte $F4
$B0D9: 08           PHP
$B0DA: 40           RTI
$B0DB: F3          .byte $F3
$B0DC: 0C          .byte $0C
$B0DD: D1 00        CMP ($00),Y
$B0DF: F4          .byte $F4
$B0E0: 0F          .byte $0F
$B0E1: 40           RTI
$B0E2: F3          .byte $F3
$B0E3: 13          .byte $13
$B0E4: 20 F3 16     JSR $16F3
$B0E7: 40           RTI
$B0E8: F3          .byte $F3
$B0E9: 19 D1 00     ORA $00D1,Y
$B0EC: 41 40        EOR ($40,X)
$B0EE: 81 40        STA ($40,X)
$B0F0: 41 00        EOR ($00,X)
$B0F2: 0D 30 10     ORA $1030
$B0F5: 0C          .byte $0C
$B0F6: 0D 0C 38     ORA $380C
$B0F9: 16 0D        ASL $0D,X
$B0FB: 30 38        BMI $B135
$B0FD: 0C          .byte $0C
$B0FE: 0D 30 11     ORA $1130
$B101: 02          .byte $02
$B102: CE D2 B5     DEC $B5D2      ; -> $B5D2
$B105: C4 CE        CPY $CE
$B107: C4 B5        CPY $B5
$B109: B5 FF        LDA $FF,X
$B10B: CE D2 B5     DEC $B5D2      ; -> $B5D2
$B10E: C4 B5        CPY $B5
$B110: E7          .byte $E7
$B111: C4 D4        CPY $D4
$B113: FF          .byte $FF
$B114: D2          .byte $D2
$B115: F4          .byte $F4
$B116: C0 D6        CPY #D6
$B118: CD BC C6     CMP $C6BC      ; -> $C6BC
$B11B: AC CF D6     LDY $D6CF      ; -> $D6CF
$B11E: D4          .byte $D4
$B11F: DA          .byte $DA
$B120: C4 E3        CPY $E3
$B122: BF          .byte $BF
$B123: C9 D2        CMP #D2
$B125: D4          .byte $D4
$B126: B0 B2        BCS $B0DA
$B128: C8           INY
$B129: AB          .byte $AB
$B12A: B5 C4        LDA $C4,X
$B12C: B9 D8 B1     LDA $B1D8,Y
$B12F: D5 BC        CMP $BC,X
$B131: C6 CB        DEC $CB
$B133: E3          .byte $E3
$B134: BB          .byte $BB
$B135: FA          .byte $FA
$B136: C1 CB        CMP ($CB,X)
$B138: A5 04        LDA $04
$B13A: 0A           ASL
$B13B: 0A           ASL
$B13C: 69 71        ADC #71
$B13E: 85 C2        STA $C2
$B140: A9 B1        LDA #B1
$B142: 69 00        ADC #00
$B144: 85 C3        STA $C3
$B146: A9 CC        LDA #CC
$B148: 8D 00 01     STA $0100
$B14B: A9 00        LDA #00
$B14D: 8D 01 01     STA $0101
$B150: A5 C0        LDA $C0
$B152: 85 C1        STA $C1
$B154: A9 00        LDA #00
$B156: 8D 0C 01     STA $010C
$B159: A9 10        LDA #10
$B15B: 8D 09 01     STA $0109
$B15E: A9 0C        LDA #0C
$B160: 8D 08 01     STA $0108
$B163: A9 10        LDA #10
$B165: 8D 0B 01     STA $010B
$B168: A9 04        LDA #04
$B16A: 8D 0A 01     STA $010A
$B16D: 20 21 06     JSR $0621
$B170: 60           RTS
$B171: CC 33 48     CPY $4833
$B174: 12          .byte $12
$B175: 4C 13 C8     JMP $C813      ; -> $C813
$B178: 32          .byte $32
$B179: 20 94 A4     JSR $A494      ; -> $A494
$B17C: A9 D2        LDA #D2
$B17E: 8D 00 01     STA $0100
$B181: A9 00        LDA #00
$B183: 8D 01 01     STA $0101
$B186: 8D 10 01     STA $0110
$B189: 8D 11 01     STA $0111
$B18C: 8D 0C 01     STA $010C
$B18F: A9 08        LDA #08
$B191: 8D 08 01     STA $0108
$B194: 8D 09 01     STA $0109
$B197: A9 18        LDA #18
$B199: 8D 0B 01     STA $010B
$B19C: A9 13        LDA #13
$B19E: 8D 0A 01     STA $010A
$B1A1: 20 21 06     JSR $0621
$B1A4: A9 18        LDA #18
$B1A6: 8D 00 01     STA $0100
$B1A9: 20 21 06     JSR $0621
$B1AC: AD 02 01     LDA $0102
$B1AF: 29 7F        AND #7F
$B1B1: 8D 02 01     STA $0102
$B1B4: 8D 00 20     STA $2000      ; -> PPU_CTRL
$B1B7: 20 21 80     JSR $8021      ; -> $8021
$B1BA: A9 D2        LDA #D2
$B1BC: 85 C2        STA $C2
$B1BE: A9 23        LDA #23
$B1C0: 85 C3        STA $C3
$B1C2: A0 00        LDY #00
$B1C4: A5 C3        LDA $C3
$B1C6: 8D 06 20     STA $2006      ; -> PPU_ADDR
$B1C9: A5 C2        LDA $C2
$B1CB: 8D 06 20     STA $2006      ; -> PPU_ADDR
$B1CE: A2 00        LDX #00
$B1D0: A9 00        LDA #00
$B1D2: 8D 07 20     STA $2007      ; -> PPU_DATA
$B1D5: E8           INX
$B1D6: E0 06        CPX #06
$B1D8: 90 F8        BCC $B1D2
$B1DA: C8           INY
$B1DB: C0 05        CPY #05
$B1DD: B0 0F        BCS $B1EE
$B1DF: A5 C2        LDA $C2
$B1E1: 69 08        ADC #08
$B1E3: 85 C2        STA $C2
$B1E5: A5 C3        LDA $C3
$B1E7: 69 00        ADC #00
$B1E9: 85 C3        STA $C3
$B1EB: 4C C4 B1     JMP $B1C4      ; -> $B1C4
$B1EE: AD 04 01     LDA $0104
$B1F1: 8D 05 20     STA $2005      ; -> PPU_SCROLL
$B1F4: AD 05 01     LDA $0105
$B1F7: 8D 05 20     STA $2005      ; -> PPU_SCROLL
$B1FA: AD 02 01     LDA $0102
$B1FD: 09 80        ORA #80
$B1FF: 8D 02 01     STA $0102
$B202: 8D 00 20     STA $2000      ; -> PPU_CTRL
$B205: 20 94 A4     JSR $A494      ; -> $A494
$B208: 60           RTS
$B209: 20 0F 80     JSR $800F      ; -> $800F
$B20C: A9 78        LDA #78
$B20E: 85 CD        STA $CD
$B210: 20 07 C2     JSR $C207      ; -> $C207
$B213: A9 C0        LDA #C0
$B215: 85 C2        STA $C2
$B217: A9 B2        LDA #B2
$B219: 85 C3        STA $C3
$B21B: 4C 45 B2     JMP $B245      ; -> $B245
$B21E: 20 0F 80     JSR $800F      ; -> $800F
$B221: A9 78        LDA #78
$B223: 85 CD        STA $CD
$B225: 20 07 C2     JSR $C207      ; -> $C207
$B228: A9 0F        LDA #0F
$B22A: 85 C2        STA $C2
$B22C: A9 B8        LDA #B8
$B22E: 85 C3        STA $C3
$B230: 4C 45 B2     JMP $B245      ; -> $B245
$B233: 20 0F 80     JSR $800F      ; -> $800F
$B236: A9 78        LDA #78
$B238: 85 CD        STA $CD
$B23A: 20 07 C2     JSR $C207      ; -> $C207
$B23D: A9 6A        LDA #6A
$B23F: 85 C2        STA $C2
$B241: A9 BD        LDA #BD
$B243: 85 C3        STA $C3
$B245: A9 D1        LDA #D1
$B247: 8D 00 01     STA $0100
$B24A: A9 00        LDA #00
$B24C: 8D 01 01     STA $0101
$B24F: 8D 12 01     STA $0112
$B252: 8D 10 01     STA $0110
$B255: 8D 11 01     STA $0111
$B258: A5 C0        LDA $C0
$B25A: 85 C1        STA $C1
$B25C: A9 C0        LDA #C0
$B25E: 85 CF        STA $CF
$B260: A9 07        LDA #07
$B262: 85 D0        STA $D0
$B264: A9 1C        LDA #1C
$B266: 8D 0C 01     STA $010C
$B269: A9 04        LDA #04
$B26B: 8D 08 01     STA $0108
$B26E: A9 06        LDA #06
$B270: 8D 09 01     STA $0109
$B273: 20 21 06     JSR $0621
$B276: A9 18        LDA #18
$B278: 8D 00 01     STA $0100
$B27B: 20 21 06     JSR $0621
$B27E: A9 5A        LDA #5A
$B280: 85 CD        STA $CD
$B282: AD 39 05     LDA $0539
$B285: 48           PHA
$B286: AD 3A 05     LDA $053A
$B289: 48           PHA
$B28A: 20 54 80     JSR $8054      ; -> $8054
$B28D: 20 18 80     JSR $8018      ; -> $8018
$B290: A2 01        LDX #01
$B292: 20 2C 80     JSR $802C      ; -> $802C
$B295: 20 19 C4     JSR $C419      ; -> $C419
$B298: A9 18        LDA #18
$B29A: 8D 00 01     STA $0100
$B29D: 20 21 06     JSR $0621
$B2A0: 20 BF 80     JSR $80BF      ; -> $80BF
$B2A3: A2 02        LDX #02
$B2A5: 20 2C 80     JSR $802C      ; -> $802C
$B2A8: AD 33 05     LDA $0533
$B2AB: 29 80        AND #80
$B2AD: D0 F4        BNE $B2A3
$B2AF: A9 00        LDA #00
$B2B1: 8D 44 05     STA $0544
$B2B4: 68           PLA
$B2B5: 8D 3A 05     STA $053A
$B2B8: 68           PLA
$B2B9: 8D 39 05     STA $0539
$B2BC: 20 62 80     JSR $8062      ; -> $8062
$B2BF: 60           RTS
$B2C0: 1C          .byte $1C
$B2C1: 0A           ASL
$B2C2: 65 04        ADC $04
$B2C4: 94 04        STY $04,X
$B2C6: A9 04        LDA #04
$B2C8: 3F          .byte $3F
$B2C9: 05 00        ORA $00
$B2CB: FF          .byte $FF
$B2CC: 02          .byte $02
$B2CD: FE 80 FC     INC $FC80,X
$B2D0: 7F          .byte $7F
$B2D1: 01 3F        ORA ($3F,X)
$B2D3: 03          .byte $03
$B2D4: F0 DF        BEQ $B2B5
$B2D6: 07          .byte $07
$B2D7: 0F          .byte $0F
$B2D8: F8           SED
$B2D9: 40           RTI
$B2DA: 30 D5        BMI $B2B1
$B2DC: B8           CLV
$B2DD: DC 1E 7E     CPY $7E1E,X
$B2E0: 7C          .byte $7C
$B2E1: 31 D1        AND ($D1),Y
$B2E3: 01 80        ORA ($80,X)
$B2E5: D4          .byte $D4
$B2E6: 06 0F        ASL $0F
$B2E8: 1F          .byte $1F
$B2E9: 3F          .byte $3F
$B2EA: 31 D3        AND ($D3),Y
$B2EC: 80          .byte $80
$B2ED: C0 40        CPY #40
$B2EF: 50 D5        BVC $B2C6
$B2F1: 01 1B        ORA ($1B,X)
$B2F3: 06 85        ASL $85
$B2F5: CB          .byte $CB
$B2F6: 21 D0        AND ($D0,X)
$B2F8: FE 01 63     INC $6301,X
$B2FB: 36 15        ROL $15,X
$B2FD: 0B          .byte $0B
$B2FE: 0F          .byte $0F
$B2FF: 3F          .byte $3F
$B300: F0 EF        BEQ $B2F1
$B302: 9F          .byte $9F
$B303: 7F          .byte $7F
$B304: FF          .byte $FF
$B305: F8           SED
$B306: CF          .byte $CF
$B307: 3F          .byte $3F
$B308: D6 F0        DEC $F0,X
$B30A: EF          .byte $EF
$B30B: 9F          .byte $9F
$B30C: 7F          .byte $7F
$B30D: FF          .byte $FF
$B30E: F8           SED
$B30F: 80          .byte $80
$B310: C1 41        CMP ($41,X)
$B312: 80          .byte $80
$B313: 61 D2        ADC ($D2,X)
$B315: FE FC 70     INC $70FC,X
$B318: D1 01        CMP ($01),Y
$B31A: 61 26        ADC ($26,X)
$B31C: 80          .byte $80
$B31D: 41 D4        EOR ($D4,X)
$B31F: FE FD FA     INC $FAFD,X
$B322: 85 80        STA $80
$B324: D6 FF        DEC $FF,X
$B326: DF          .byte $DF
$B327: AF          .byte $AF
$B328: 5F          .byte $5F
$B329: BF          .byte $BF
$B32A: 7F          .byte $7F
$B32B: 21 C0        AND ($C0,X)
$B32D: 40           RTI
$B32E: 41 E2        EOR ($E2,X)
$B330: F7          .byte $F7
$B331: D4          .byte $D4
$B332: F9 FE FF     SBC $FFFE,Y
$B335: FE 65 40     INC $4065,X
$B338: D6 04        DEC $04,X
$B33A: 1C          .byte $1C
$B33B: 3C          .byte $3C
$B33C: 7C          .byte $7C
$B33D: 03          .byte $03
$B33E: 01 E2        ORA ($E2,X)
$B340: 79 36 D1     ADC $D136,Y
$B343: 61 20        ADC ($20,X)
$B345: D3          .byte $D3
$B346: 19 78 60     ORA $6078,Y
$B349: 30 D8        BMI $B323
$B34B: F8           SED
$B34C: F0 E0        BEQ $B32E
$B34E: C0 00        CPY #00
$B350: 0C          .byte $0C
$B351: 1E 3F 30     ASL $303F,X
$B354: 27          .byte $27
$B355: 24 D9        BIT $D9
$B357: 00           BRK
$B358: 6F          .byte $6F
$B359: DB          .byte $DB
$B35A: D5 6D        CMP $6D,X
$B35C: 3B          .byte $3B
$B35D: 1F          .byte $1F
$B35E: 0F          .byte $0F
$B35F: 06 40        ASL $40
$B361: D5 80        CMP $80,X
$B363: C0 60        CPY #60
$B365: 30 E7        BMI $B34E
$B367: E2          .byte $E2
$B368: EF          .byte $EF
$B369: D6 DE        DEC $DE,X
$B36B: DC BD 39     CPY $39BD,X
$B36E: 38           SEC
$B36F: 07          .byte $07
$B370: 2D DA 1E     AND $1EDA
$B373: 1C          .byte $1C
$B374: 3D 39 38     AND $3839,X
$B377: F0 C1        BEQ $B33A
$B379: 07          .byte $07
$B37A: 3F          .byte $3F
$B37B: DF          .byte $DF
$B37C: E2          .byte $E2
$B37D: CF          .byte $CF
$B37E: D6 C1        DEC $C1,X
$B380: F0 C1        BEQ $B343
$B382: 07          .byte $07
$B383: 3F          .byte $3F
$B384: DF          .byte $DF
$B385: E2          .byte $E2
$B386: CF          .byte $CF
$B387: D0 C1        BNE $B34A
$B389: F8           SED
$B38A: F0 E0        BEQ $B36C
$B38C: 00           BRK
$B38D: 40           RTI
$B38E: 80          .byte $80
$B38F: 00           BRK
$B390: 40           RTI
$B391: 03          .byte $03
$B392: 07          .byte $07
$B393: 0D 1B 15     ORA $151B
$B396: 2B          .byte $2B
$B397: 15 D9        ORA $D9,X
$B399: 0B          .byte $0B
$B39A: 7F          .byte $7F
$B39B: 7E 01 7B     ROR $7B01,X
$B39E: 7A          .byte $7A
$B39F: 79 78 73     ADC $7378,Y
$B3A2: 30 D0        BMI $B374
$B3A4: 01 7A        ORA ($7A,X)
$B3A6: 00           BRK
$B3A7: 78           SEI
$B3A8: 00           BRK
$B3A9: 68           PLA
$B3AA: D7          .byte $D7
$B3AB: AF          .byte $AF
$B3AC: 5F          .byte $5F
$B3AD: 9F          .byte $9F
$B3AE: 5F          .byte $5F
$B3AF: 1F          .byte $1F
$B3B0: FF          .byte $FF
$B3B1: 00           BRK
$B3B2: 40           RTI
$B3B3: 80          .byte $80
$B3B4: E4 10        CPX $10
$B3B6: D9 00 FF     CMP $FF00,Y
$B3B9: 7F          .byte $7F
$B3BA: 9F          .byte $9F
$B3BB: E1 F2        SBC ($F2,X)
$B3BD: F4          .byte $F4
$B3BE: F2          .byte $F2
$B3BF: F4          .byte $F4
$B3C0: 40           RTI
$B3C1: D4          .byte $D4
$B3C2: 04          .byte $04
$B3C3: 02          .byte $02
$B3C4: 04          .byte $04
$B3C5: 02          .byte $02
$B3C6: 80          .byte $80
$B3C7: 31 D2        AND ($D2),Y
$B3C9: FD F2 E2     SBC $E2F2,X
$B3CC: EF          .byte $EF
$B3CD: D1 80        CMP ($80),Y
$B3CF: 80          .byte $80
$B3D0: 31 D2        AND ($D2),Y
$B3D2: B6 49        LDX $49,Y
$B3D4: 21 90        AND ($90,X)
$B3D6: E2          .byte $E2
$B3D7: FD D3 FE     SBC $FED3,X
$B3DA: D9 27 21     CMP $2127,Y
$B3DD: 90 71        BCC $B450
$B3DF: D1 01        CMP ($01),Y
$B3E1: 55 D4        EOR $D4,X
$B3E3: FE FB FC     INC $FCFB,X
$B3E6: F8           SED
$B3E7: 2A           ROL
$B3E8: D6 78        DEC $78,X
$B3EA: 3C          .byte $3C
$B3EB: 1E 0F 03     ASL $030F,X
$B3EE: 61 E4        ADC ($E4,X)
$B3F0: 79 D3 03     ADC $03D3,Y
$B3F3: 7F          .byte $7F
$B3F4: 07          .byte $07
$B3F5: 60           RTS
$B3F6: DA          .byte $DA
$B3F7: 80          .byte $80
$B3F8: F8           SED
$B3F9: 7F          .byte $7F
$B3FA: CF          .byte $CF
$B3FB: B7          .byte $B7
$B3FC: AB          .byte $AB
$B3FD: DF          .byte $DF
$B3FE: 6F          .byte $6F
$B3FF: 3F          .byte $3F
$B400: 1E 60 DD     ASL $DD60,X
$B403: 80          .byte $80
$B404: C0 80        CPY #80
$B406: C0 E0        CPY #E0
$B408: E1 C3        SBC ($C3,X)
$B40A: 86 0D        STX $0D
$B40C: 0F          .byte $0F
$B40D: 18           CLC
$B40E: 0C          .byte $0C
$B40F: 04          .byte $04
$B410: 50 D9        BVC $B3EB
$B412: 30 43        BMI $B457
$B414: F0 F8        BEQ $B40E
$B416: FC          .byte $FC
$B417: 7E 7F 5F     ROR $5F7F,X
$B41A: 30 29        BMI $B445
$B41C: D1 01        CMP ($01),Y
$B41E: 40           RTI
$B41F: D4          .byte $D4
$B420: 07          .byte $07
$B421: 23          .byte $23
$B422: 78           SEI
$B423: 30 40        BMI $B465
$B425: D0 07        BNE $B42E
$B427: 23          .byte $23
$B428: 00           BRK
$B429: 84 C7        STY $C7
$B42B: 67          .byte $67
$B42C: 27          .byte $27
$B42D: 07          .byte $07
$B42E: 80          .byte $80
$B42F: 00           BRK
$B430: 40           RTI
$B431: 80          .byte $80
$B432: 00           BRK
$B433: 40           RTI
$B434: 80          .byte $80
$B435: 00           BRK
$B436: D0 35        BNE $B46D
$B438: 0B          .byte $0B
$B439: 15 2B        ORA $2B,X
$B43B: 15 0B        ORA $0B,X
$B43D: 35 0A        AND $0A,X
$B43F: 60           RTS
$B440: 27          .byte $27
$B441: 5F          .byte $5F
$B442: 03          .byte $03
$B443: 7F          .byte $7F
$B444: 00           BRK
$B445: 7F          .byte $7F
$B446: 00           BRK
$B447: DA          .byte $DA
$B448: 60           RTS
$B449: 00           BRK
$B44A: 5F          .byte $5F
$B44B: 00           BRK
$B44C: 7F          .byte $7F
$B44D: 00           BRK
$B44E: 7F          .byte $7F
$B44F: 00           BRK
$B450: 7E 81 51     ROR $5181,X
$B453: DD 3F 02     CMP $023F,X
$B456: 00           BRK
$B457: FE 00 FE     INC $FE00,X
$B45A: 00           BRK
$B45B: FE 00 6A     INC $6A00,X
$B45E: 94 A9        STY $A9,X
$B460: C3          .byte $C3
$B461: E4 CF        CPX $CF
$B463: D3          .byte $D3
$B464: 64          .byte $64
$B465: 0A           ASL
$B466: 14          .byte $14
$B467: 50 D2        BVC $B43B
$B469: 7F          .byte $7F
$B46A: 40           RTI
$B46B: E2          .byte $E2
$B46C: 5B          .byte $5B
$B46D: D1 40        CMP ($40),Y
$B46F: E2          .byte $E2
$B470: 5E D1 40     LSR $40D1,X
$B473: 80          .byte $80
$B474: D2          .byte $D2
$B475: FF          .byte $FF
$B476: 00           BRK
$B477: E2          .byte $E2
$B478: 6D D1 00     ADC $00D1
$B47B: E2          .byte $E2
$B47C: DB          .byte $DB
$B47D: 90 D2        BCC $B451
$B47F: FF          .byte $FF
$B480: 00           BRK
$B481: E2          .byte $E2
$B482: B6 D1        LDX $D1,Y
$B484: 00           BRK
$B485: E2          .byte $E2
$B486: 6D 90 D2     ADC $D290      ; -> $D290
$B489: FE 02 E2     INC $E202,X
$B48C: DA          .byte $DA
$B48D: D1 02        CMP ($02),Y
$B48F: E2          .byte $E2
$B490: BA           TSX
$B491: D1 02        CMP ($02),Y
$B493: 80          .byte $80
$B494: D1 07        CMP ($07),Y
$B496: E2          .byte $E2
$B497: 7B          .byte $7B
$B498: D1 07        CMP ($07),Y
$B49A: E2          .byte $E2
$B49B: 7B          .byte $7B
$B49C: D2          .byte $D2
$B49D: 7A          .byte $7A
$B49E: 06 80        ASL $80
$B4A0: D1 DF        CMP ($DF),Y
$B4A2: E2          .byte $E2
$B4A3: AE E2 77     LDX $77E2
$B4A6: D3          .byte $D3
$B4A7: 07          .byte $07
$B4A8: FA          .byte $FA
$B4A9: FB          .byte $FB
$B4AA: 80          .byte $80
$B4AB: D5 02        CMP $02,X
$B4AD: 80          .byte $80
$B4AE: C0 10        CPY #10
$B4B0: E8           INX
$B4B1: 2A           ROL
$B4B2: D5 08        CMP $08,X
$B4B4: 0C          .byte $0C
$B4B5: 76 3E        ROR $3E,X
$B4B7: 0E E4 06     ASL $06E4
$B4BA: D2          .byte $D2
$B4BB: F1 EE        SBC ($EE),Y
$B4BD: 2B          .byte $2B
$B4BE: E2          .byte $E2
$B4BF: 5F          .byte $5F
$B4C0: D2          .byte $D2
$B4C1: 6E 61 40     ROR $4061
$B4C4: 44          .byte $44
$B4C5: D1 0C        CMP ($0C),Y
$B4C7: 70 DB        BVS $B4A4
$B4C9: 60           RTS
$B4CA: 30 98        BMI $B464
$B4CC: C9 C3        CMP #C3
$B4CE: 87          .byte $87
$B4CF: 8F          .byte $8F
$B4D0: 00           BRK
$B4D1: 07          .byte $07
$B4D2: 03          .byte $03
$B4D3: 01 50        ORA ($50,X)
$B4D5: DD 10 18     CMP $1810,X
$B4D8: CC E6 F3     CPY $F3E6      ; -> $F3E6
$B4DB: F9 FC 00     SBC $00FC,Y
$B4DE: 3E FC F8     ROL $F8FC,X
$B4E1: F0 60        BEQ $B543
$B4E3: 70 D3        BVS $B4B8
$B4E5: 01 83        ORA ($83,X)
$B4E7: 07          .byte $07
$B4E8: 90 D3        BCC $B4BD
$B4EA: 17          .byte $17
$B4EB: 37          .byte $37
$B4EC: 77          .byte $77
$B4ED: E4 F7        CPX $F7
$B4EF: DC 07 40     CPY $4007,X      ; -> APU_P2d
$B4F2: 81 03        STA ($03,X)
$B4F4: 47          .byte $47
$B4F5: 8F          .byte $8F
$B4F6: 80          .byte $80
$B4F7: 9F          .byte $9F
$B4F8: E0 14        CPX #14
$B4FA: 28           PLP
$B4FB: 13          .byte $13
$B4FC: 20 D5 40     JSR $40D5
$B4FF: 75 1F        ADC $1F,X
$B501: FF          .byte $FF
$B502: F0 31        BEQ $B535
$B504: D6 00        DEC $00,X
$B506: FF          .byte $FF
$B507: 00           BRK
$B508: FF          .byte $FF
$B509: 00           BRK
$B50A: FF          .byte $FF
$B50B: 30 D1        BMI $B4DE
$B50D: 55 21        EOR $21,X
$B50F: DA          .byte $DA
$B510: 1F          .byte $1F
$B511: FF          .byte $FF
$B512: 03          .byte $03
$B513: C0 00        CPY #00
$B515: FF          .byte $FF
$B516: 00           BRK
$B517: FE 00 FE     INC $FE00,X
$B51A: 30 D2        BMI $B4EE
$B51C: 55 FF        EOR $FF,X
$B51E: E4 CF        CPX $CF
$B520: D4          .byte $D4
$B521: 4F          .byte $4F
$B522: 2F          .byte $2F
$B523: DF          .byte $DF
$B524: 3F          .byte $3F
$B525: 50 D3        BVC $B4FA
$B527: 20 40 C0     JSR $C040      ; -> $C040
$B52A: E2          .byte $E2
$B52B: 5B          .byte $5B
$B52C: D1 40        CMP ($40),Y
$B52E: E2          .byte $E2
$B52F: 5E D2 40     LSR $40D2,X
$B532: 7F          .byte $7F
$B533: 90 E2        BCC $B517
$B535: 6D D1 00     ADC $00D1
$B538: 2B          .byte $2B
$B539: D2          .byte $D2
$B53A: 00           BRK
$B53B: FF          .byte $FF
$B53C: 90 E2        BCC $B520
$B53E: B6 D1        LDX $D1,Y
$B540: 00           BRK
$B541: E2          .byte $E2
$B542: FD D2 00     SBC $00D2,X
$B545: FF          .byte $FF
$B546: 90 E2        BCC $B52A
$B548: FA          .byte $FA
$B549: D1 02        CMP ($02),Y
$B54B: E2          .byte $E2
$B54C: BA           TSX
$B54D: D2          .byte $D2
$B54E: 02          .byte $02
$B54F: FE 90 51     INC $5190,X
$B552: D3          .byte $D3
$B553: FE F0 40     INC $40F0,X
$B556: 50 D4        BVC $B52C
$B558: 01 0F        ORA ($0F,X)
$B55A: BF          .byte $BF
$B55B: F8           SED
$B55C: 2A           ROL
$B55D: D6 E1        DEC $E1,X
$B55F: 81 03        STA ($03,X)
$B561: 0F          .byte $0F
$B562: FF          .byte $FF
$B563: 06 2D        ASL $2D
$B565: D4          .byte $D4
$B566: 1E 7E FC     ASL $FC7E,X
$B569: F0 50        BEQ $B5BB
$B56B: E2          .byte $E2
$B56C: EE D2 FE     INC $FED2      ; -> $FED2
$B56F: 00           BRK
$B570: 41 22        EOR ($22,X)
$B572: D1 FE        CMP ($FE),Y
$B574: 50 D4        BVC $B54A
$B576: D6 C6        DEC $C6,X
$B578: FE 00 41     INC $4100,X
$B57B: 22          .byte $22
$B57C: D1 FE        CMP ($FE),Y
$B57E: 50 D4        BVC $B554
$B580: F6 C6        INC $C6,X
$B582: FE 00 41     INC $4100,X
$B585: 22          .byte $22
$B586: D1 FE        CMP ($FE),Y
$B588: 50 D1        BVC $B55B
$B58A: FE E2 EE     INC $EEE2,X
$B58D: D1 82        CMP ($82),Y
$B58F: 41 42        EOR ($42,X)
$B591: D4          .byte $D4
$B592: FF          .byte $FF
$B593: FC          .byte $FC
$B594: F3          .byte $F3
$B595: EF          .byte $EF
$B596: E2          .byte $E2
$B597: DE D2 BA     DEC $BAD2,X
$B59A: B5 20        LDA $20,X
$B59C: D2          .byte $D2
$B59D: 03          .byte $03
$B59E: 0F          .byte $0F
$B59F: E2          .byte $E2
$B5A0: 1E DA 3A     ASL $3ADA,X
$B5A3: 35 FF        AND $FF,X
$B5A5: 0F          .byte $0F
$B5A6: F3          .byte $F3
$B5A7: 3D DE FE     AND $FEDE,X
$B5AA: 97          .byte $97
$B5AB: 4B          .byte $4B
$B5AC: 20 D6 F0     JSR $F0D6      ; -> $F0D6
$B5AF: 3C          .byte $3C
$B5B0: DE FE 97     DEC $97FE,X
$B5B3: 4B          .byte $4B
$B5B4: 41 D1        EOR ($D1,X)
$B5B6: F1 2A        SBC ($2A),Y
$B5B8: D1 F8        CMP ($F8),Y
$B5BA: 50 D3        BVC $B58F
$B5BC: 06 07        ASL $07
$B5BE: 02          .byte $02
$B5BF: 41 D4        EOR ($D4,X)
$B5C1: C7          .byte $C7
$B5C2: DB          .byte $DB
$B5C3: 5D A8 50     EOR $50A8,X
$B5C6: D6 18        DEC $18,X
$B5C8: 1C          .byte $1C
$B5C9: 0A           ASL
$B5CA: FF          .byte $FF
$B5CB: 0F          .byte $0F
$B5CC: 08           PHP
$B5CD: E2          .byte $E2
$B5CE: 0B          .byte $0B
$B5CF: D1 6B        CMP ($6B),Y
$B5D1: E2          .byte $E2
$B5D2: 68           PLA
$B5D3: 30 29        BMI $B5FE
$B5D5: D3          .byte $D3
$B5D6: 63          .byte $63
$B5D7: 60           RTS
$B5D8: 63          .byte $63
$B5D9: 21 66        AND ($66,X)
$B5DB: 80          .byte $80
$B5DC: D2          .byte $D2
$B5DD: FE E6 E2     INC $E2E6,X
$B5E0: D6 D3        DEC $D3,X
$B5E2: C6 F6        DEC $F6
$B5E4: FE 20 52     INC $5220,X
$B5E7: D6 FE        DEC $FE,X
$B5E9: 00           BRK
$B5EA: FE C6 DE     INC $DEC6,X
$B5ED: C6 E3        DEC $E3
$B5EF: 82          .byte $82
$B5F0: D2          .byte $D2
$B5F1: 38           SEC
$B5F2: 00           BRK
$B5F3: 32          .byte $32
$B5F4: E2          .byte $E2
$B5F5: 3A          .byte $3A
$B5F6: D9 BA 38     CMP $38BA,Y
$B5F9: FE C6 DE     INC $DEC6,X
$B5FC: C6 D6        DEC $D6
$B5FE: C6 FE        DEC $FE
$B600: 20 52 D2     JSR $D252      ; -> $D252
$B603: FE 00 E2     INC $E200,X
$B606: EE 53 D1     INC $D153      ; -> $D153
$B609: 00           BRK
$B60A: 62          .byte $62
$B60B: D8           CLD
$B60C: FE 00 A8     INC $A800,X
$B60F: 80          .byte $80
$B610: 83          .byte $83
$B611: 8F          .byte $8F
$B612: DF          .byte $DF
$B613: 9F          .byte $9F
$B614: E2          .byte $E2
$B615: BF          .byte $BF
$B616: D4          .byte $D4
$B617: 28           PLP
$B618: 00           BRK
$B619: 03          .byte $03
$B61A: 0F          .byte $0F
$B61B: E2          .byte $E2
$B61C: 1F          .byte $1F
$B61D: 28           PLP
$B61E: D2          .byte $D2
$B61F: 00           BRK
$B620: FC          .byte $FC
$B621: 31 2B        AND ($2B),Y
$B623: D3          .byte $D3
$B624: 9F          .byte $9F
$B625: 00           BRK
$B626: FC          .byte $FC
$B627: 31 2B        AND ($2B),Y
$B629: D1 9F        CMP ($9F),Y
$B62B: 26 D4        ROL $D4
$B62D: 3F          .byte $3F
$B62E: D8           CLD
$B62F: E0 C0        CPX #C0
$B631: 24 30        BIT $30
$B633: D5 C0        CMP $C0,X
$B635: E7          .byte $E7
$B636: DF          .byte $DF
$B637: BF          .byte $BF
$B638: B8           CLV
$B639: 31 D3        AND ($D3),Y
$B63B: 1F          .byte $1F
$B63C: 07          .byte $07
$B63D: 03          .byte $03
$B63E: 27          .byte $27
$B63F: 40           RTI
$B640: D2          .byte $D2
$B641: E0 F8        CPX #F8
$B643: 25 F3        AND $F3
$B645: FD 3E 25     SBC $253E,X
$B648: 40           RTI
$B649: D2          .byte $D2
$B64A: 02          .byte $02
$B64B: 00           BRK
$B64C: 27          .byte $27
$B64D: D3          .byte $D3
$B64E: D0 E8        BNE $B638
$B650: 74          .byte $74
$B651: 40           RTI
$B652: DC 80 07     CPY $0780,X
$B655: 03          .byte $03
$B656: 01 00        ORA ($00,X)
$B658: AA           TAX
$B659: 00           BRK
$B65A: FF          .byte $FF
$B65B: 73          .byte $73
$B65C: 68           PLA
$B65D: 28           PLP
$B65E: 08           PHP
$B65F: 50 D8        BVC $B639
$B661: 63          .byte $63
$B662: A3          .byte $A3
$B663: C3          .byte $C3
$B664: 00           BRK
$B665: AA           TAX
$B666: 00           BRK
$B667: FF          .byte $FF
$B668: 2D 36 E3     AND $E336      ; -> $E336
$B66B: 1F          .byte $1F
$B66C: 28           PLP
$B66D: 40           RTI
$B66E: D2          .byte $D2
$B66F: 80          .byte $80
$B670: 00           BRK
$B671: 24 D1        BIT $D1
$B673: FE E5 EE     INC $EEE5,X
$B676: D1 FE        CMP ($FE),Y
$B678: 20 52 D2     JSR $D252      ; -> $D252
$B67B: FE 00 E2     INC $E200,X
$B67E: BA           TSX
$B67F: D1 B8        CMP ($B8),Y
$B681: E3          .byte $E3
$B682: BB          .byte $BB
$B683: D5 3B        CMP $3B,X
$B685: BB          .byte $BB
$B686: 38           SEC
$B687: 3A          .byte $3A
$B688: 38           SEC
$B689: E4 3B        CPX $3B
$B68B: D7          .byte $D7
$B68C: BB          .byte $BB
$B68D: FE C6 36     INC $36C6,X
$B690: 86 B2        STX $B2
$B692: B8           CLV
$B693: E2          .byte $E2
$B694: BB          .byte $BB
$B695: D1 00        CMP ($00),Y
$B697: 22          .byte $22
$B698: D3          .byte $D3
$B699: 82          .byte $82
$B69A: B2          .byte $B2
$B69B: B8           CLV
$B69C: E2          .byte $E2
$B69D: BB          .byte $BB
$B69E: 63          .byte $63
$B69F: D3          .byte $D3
$B6A0: 06 BE        ASL $BE
$B6A2: 00           BRK
$B6A3: 62          .byte $62
$B6A4: D1 82        CMP ($82),Y
$B6A6: 56 D1        LSR $D1,X
$B6A8: 7E E2 BF     ROR $BFE2,X
$B6AB: 56 D1        LSR $D1,X
$B6AD: 7E 28 E2     ROR $E228,X
$B6B0: AF          .byte $AF
$B6B1: D1 0F        CMP ($0F),Y
$B6B3: E2          .byte $E2
$B6B4: 77          .byte $77
$B6B5: D1 23        CMP ($23),Y
$B6B7: 21 E2        AND ($E2,X)
$B6B9: AF          .byte $AF
$B6BA: D1 0F        CMP ($0F),Y
$B6BC: E2          .byte $E2
$B6BD: 77          .byte $77
$B6BE: D1 23        CMP ($23),Y
$B6C0: 21 50        AND ($50,X)
$B6C2: 24 D1        BIT $D1
$B6C4: C0 E2        CPY #E2
$B6C6: 7B          .byte $7B
$B6C7: D1 78        CMP ($78),Y
$B6C9: E2          .byte $E2
$B6CA: 7B          .byte $7B
$B6CB: D3          .byte $D3
$B6CC: B8           CLV
$B6CD: BF          .byte $BF
$B6CE: DF          .byte $DF
$B6CF: 50 27        BVC $B6F8
$B6D1: D1 03        CMP ($03),Y
$B6D3: E2          .byte $E2
$B6D4: 7E D1 FE     ROR $FED1,X
$B6D7: E2          .byte $E2
$B6D8: 7E 25 D1     ROR $D125,X
$B6DB: F8           SED
$B6DC: 85 87        STA $87
$B6DE: D2          .byte $D2
$B6DF: 80          .byte $80
$B6E0: 00           BRK
$B6E1: 44          .byte $44
$B6E2: 20 D3 75     JSR $75D3
$B6E5: F5 73        SBC $73,X
$B6E7: E3          .byte $E3
$B6E8: 77          .byte $77
$B6E9: 21 80        AND ($80,X)
$B6EB: E2          .byte $E2
$B6EC: 65 D4        ADC $D4
$B6EE: 29 69        AND #69
$B6F0: 6D 2D 21     ADC $212D
$B6F3: 88           DEY
$B6F4: 84 D2        STY $D2
$B6F6: FD C5 E3     SBC $E3C5,X
$B6F9: D5 D3        CMP $D3,X
$B6FB: C5 FC        CMP $FC
$B6FD: 00           BRK
$B6FE: 67          .byte $67
$B6FF: D2          .byte $D2
$B700: FC          .byte $FC
$B701: 00           BRK
$B702: E3          .byte $E3
$B703: BF          .byte $BF
$B704: 51 E3        EOR ($E3),Y
$B706: BF          .byte $BF
$B707: 51 D2        EOR ($D2),Y
$B709: BB          .byte $BB
$B70A: FB          .byte $FB
$B70B: 61 D2        ADC ($D2,X)
$B70D: BB          .byte $BB
$B70E: FB          .byte $FB
$B70F: 61 D1        ADC ($D1,X)
$B711: 86 E5        STX $E5
$B713: BE D2 7E     LDX $7ED2,Y
$B716: 00           BRK
$B717: E6 82        INC $82
$B719: D7          .byte $D7
$B71A: 7E 00 9F     ROR $9F00,X
$B71D: DF          .byte $DF
$B71E: EF          .byte $EF
$B71F: F3          .byte $F3
$B720: F8           SED
$B721: 31 E2        AND ($E2),Y
$B723: 1F          .byte $1F
$B724: D2          .byte $D2
$B725: 0F          .byte $0F
$B726: 03          .byte $03
$B727: 40           RTI
$B728: 41 D2        EOR ($D2,X)
$B72A: FC          .byte $FC
$B72B: 03          .byte $03
$B72C: 61 D1        ADC ($D1,X)
$B72E: FC          .byte $FC
$B72F: 30 D5        BMI $B706
$B731: E0 E8        CPX #E8
$B733: DF          .byte $DF
$B734: 3F          .byte $3F
$B735: 7F          .byte $7F
$B736: 31 D3        AND ($D3),Y
$B738: E7          .byte $E7
$B739: E0 C0        CPX #C0
$B73B: 50 D2        BVC $B70F
$B73D: 07          .byte $07
$B73E: 1F          .byte $1F
$B73F: 61 D1        ADC ($D1,X)
$B741: E0 70        CPX #70
$B743: 55 31        EOR $31,X
$B745: 27          .byte $27
$B746: D2          .byte $D2
$B747: 00           BRK
$B748: 01 90        ORA ($90,X)
$B74A: 51 D2        EOR ($D2),Y
$B74C: 00           BRK
$B74D: 55 40        EOR $40,X
$B74F: 58           CLI
$B750: 31 24        AND ($24),Y
$B752: 60           RTS
$B753: 00           BRK
$B754: 00           BRK
$B755: 88           DEY
$B756: AA           TAX
$B757: 00           BRK
$B758: 00           BRK
$B759: AA           TAX
$B75A: 22          .byte $22
$B75B: 00           BRK
$B75C: 80          .byte $80
$B75D: A0 C0        LDY #C0
$B75F: 30 00        BMI $B761
$B761: 00           BRK
$B762: 00           BRK
$B763: 08           PHP
$B764: 0A           ASL
$B765: 0C          .byte $0C
$B766: 03          .byte $03
$B767: 00           BRK
$B768: 00           BRK
$B769: 04          .byte $04
$B76A: 05 07        ORA $07
$B76C: 64          .byte $64
$B76D: 00           BRK
$B76E: 01 02        ORA ($02,X)
$B770: 03          .byte $03
$B771: 06 08        ASL $08
$B773: 09 0A        ORA #0A
$B775: 0B          .byte $0B
$B776: 0C          .byte $0C
$B777: 0D 0E F5     ORA $F50E      ; -> $F50E
$B77A: 00           BRK
$B77B: F6 04        INC $04,X
$B77D: D1 05        CMP ($05),Y
$B77F: 40           RTI
$B780: D1 0A        CMP ($0A),Y
$B782: 30 21        BMI $B7A5
$B784: D2          .byte $D2
$B785: 0B          .byte $0B
$B786: 0C          .byte $0C
$B787: 21 20        AND ($20,X)
$B789: F4          .byte $F4
$B78A: 0D 20 D1     ORA $D120      ; -> $D120
$B78D: 05 F4        ORA $F4
$B78F: 11 D1        ORA ($D1),Y
$B791: 05 20        ORA $20
$B793: F4          .byte $F4
$B794: 15 20        ORA $20,X
$B796: 21 D2        AND ($D2,X)
$B798: 19 1A 21     ORA $211A,Y
$B79B: 20 F4 1B     JSR $1BF4
$B79E: 20 D1 05     JSR $05D1
$B7A1: F4          .byte $F4
$B7A2: 1F          .byte $1F
$B7A3: D1 05        CMP ($05),Y
$B7A5: 20 F4 23     JSR $23F4
$B7A8: 20 D1 05     JSR $05D1
$B7AB: F4          .byte $F4
$B7AC: 27          .byte $27
$B7AD: D1 05        CMP ($05),Y
$B7AF: 20 F4 2B     JSR $2BF4
$B7B2: 20 D1 05     JSR $05D1
$B7B5: F4          .byte $F4
$B7B6: 2F          .byte $2F
$B7B7: D1 05        CMP ($05),Y
$B7B9: 20 F4 33     JSR $33F4
$B7BC: 20 21 D2     JSR $D221      ; -> $D221
$B7BF: 37          .byte $37
$B7C0: 38           SEC
$B7C1: 21 C0        AND ($C0,X)
$B7C3: C0 C0        CPY #C0
$B7C5: C0 A0        CPY #A0
$B7C7: F4          .byte $F4
$B7C8: 39 20 D4     AND $D420,Y
$B7CB: 05 3D        ORA $3D
$B7CD: 3E 07 21     ROL $2107,X
$B7D0: 20 F4 3F     JSR $3FF4
$B7D3: A0 F4        LDY #F4
$B7D5: 43          .byte $43
$B7D6: 20 D1 05     JSR $05D1
$B7D9: F4          .byte $F4
$B7DA: 47          .byte $47
$B7DB: D1 05        CMP ($05),Y
$B7DD: 20 F4 4B     JSR $4BF4
$B7E0: A0 F4        LDY #F4
$B7E2: 4F          .byte $4F
$B7E3: 20 D1 05     JSR $05D1
$B7E6: F4          .byte $F4
$B7E7: 53          .byte $53
$B7E8: D1 05        CMP ($05),Y
$B7EA: 20 F4 57     JSR $57F4
$B7ED: A0 F4        LDY #F4
$B7EF: 5B          .byte $5B
$B7F0: 20 D1 05     JSR $05D1
$B7F3: F4          .byte $F4
$B7F4: 5F          .byte $5F
$B7F5: D1 05        CMP ($05),Y
$B7F7: 20 D1 63     JSR $63D1
$B7FA: 23          .byte $23
$B7FB: D1 65        CMP ($65),Y
$B7FD: A0 00        LDY #00
$B7FF: 0F          .byte $0F
$B800: 3C          .byte $3C
$B801: 30 36        BMI $B839
$B803: 0F          .byte $0F
$B804: 30 10        BMI $B816
$B806: 01 0F        ORA ($0F,X)
$B808: 30 25        BMI $B82F
$B80A: 29 0F        AND #0F
$B80C: 30 2C        BMI $B83A
$B80E: 16 1A        ASL $1A,X
$B810: 0A           ASL
$B811: 66 03        ROR $03
$B813: C5 04        CMP $04
$B815: DA          .byte $DA
$B816: 04          .byte $04
$B817: 4F          .byte $4F
$B818: 05 00        ORA $00
$B81A: FF          .byte $FF
$B81B: FE 0F E0     INC $E00F,X
$B81E: 01 80        ORA ($80,X)
$B820: 7F          .byte $7F
$B821: 03          .byte $03
$B822: 06 3F        ASL $3F
$B824: F0 7C        BEQ $B8A2
$B826: FC          .byte $FC
$B827: F7          .byte $F7
$B828: 77          .byte $77
$B829: D8           CLD
$B82A: FF          .byte $FF
$B82B: 80          .byte $80
$B82C: 3F          .byte $3F
$B82D: 6F          .byte $6F
$B82E: 57          .byte $57
$B82F: 47          .byte $47
$B830: 57          .byte $57
$B831: 7F          .byte $7F
$B832: 80          .byte $80
$B833: D3          .byte $D3
$B834: FF          .byte $FF
$B835: 00           BRK
$B836: FE 21 D3     INC $D321,X
$B839: F8           SED
$B83A: F3          .byte $F3
$B83B: F4          .byte $F4
$B83C: 80          .byte $80
$B83D: 21 37        AND ($37,X)
$B83F: D3          .byte $D3
$B840: 00           BRK
$B841: FF          .byte $FF
$B842: 7F          .byte $7F
$B843: 20 D1 40     JSR $40D1
$B846: E2          .byte $E2
$B847: 60           RTS
$B848: 30 51        BMI $B89B
$B84A: D3          .byte $D3
$B84B: 0F          .byte $0F
$B84C: E7          .byte $E7
$B84D: F7          .byte $F7
$B84E: 60           RTS
$B84F: D2          .byte $D2
$B850: 04          .byte $04
$B851: 06 80        ASL $80
$B853: 81 50        STA ($50,X)
$B855: 27          .byte $27
$B856: D1 78        CMP ($78),Y
$B858: 41 D1        EOR ($D1,X)
$B85A: 80          .byte $80
$B85B: 27          .byte $27
$B85C: D1 78        CMP ($78),Y
$B85E: 50 21        BVC $B881
$B860: D1 00        CMP ($00),Y
$B862: 41 D1        EOR ($D1,X)
$B864: 00           BRK
$B865: 21 60        AND ($60,X)
$B867: 22          .byte $22
$B868: D1 1E        CMP ($1E),Y
$B86A: 41 D1        EOR ($D1,X)
$B86C: 01 22        ORA ($22,X)
$B86E: D1 1E        CMP ($1E),Y
$B870: 41 34        EOR ($34,X)
$B872: 60           RTS
$B873: 23          .byte $23
$B874: D1 00        CMP ($00),Y
$B876: 41 90        EOR ($90,X)
$B878: 21 D1        AND ($D1,X)
$B87A: 00           BRK
$B87B: 41 43        EOR ($43,X)
$B87D: 50 34        BVC $B8B3
$B87F: 80          .byte $80
$B880: 41 D4        EOR ($D4,X)
$B882: FE FD FB     INC $FBFD,X
$B885: F7          .byte $F7
$B886: 70 D1        BVS $B859
$B888: 10 31        BPL $B8BB
$B88A: D5 81        CMP $81,X
$B88C: 7E FF BF     ROR $BFFF,X
$B88F: BE 40 D4     LDX $D440,Y
$B892: 70 3C        BVS $B8D0
$B894: 3D 1B 41     AND $411B,X
$B897: D4          .byte $D4
$B898: 0F          .byte $0F
$B899: 82          .byte $82
$B89A: 81 43        STA ($43,X)
$B89C: 60           RTS
$B89D: D2          .byte $D2
$B89E: E0 F0        CPX #F0
$B8A0: 51 D6        EOR ($D6),Y
$B8A2: 1F          .byte $1F
$B8A3: EF          .byte $EF
$B8A4: F7          .byte $F7
$B8A5: 7F          .byte $7F
$B8A6: 7E 7C E2     ROR $E27C,X
$B8A9: 78           SEI
$B8AA: E3          .byte $E3
$B8AB: 70 80        BVS $B82D
$B8AD: D3          .byte $D3
$B8AE: 76 36        ROR $36,X
$B8B0: 15 E5        ORA $E5,X
$B8B2: 07          .byte $07
$B8B3: 80          .byte $80
$B8B4: D8           CLD
$B8B5: FF          .byte $FF
$B8B6: 00           BRK
$B8B7: 41 63        EOR ($63,X)
$B8B9: 5B          .byte $5B
$B8BA: 6B          .byte $6B
$B8BB: 55 0A        EOR $0A,X
$B8BD: 20 D1 3E     JSR $3ED1
$B8C0: 30 D3        BMI $B895
$B8C2: 36 5F        ROL $5F,X
$B8C4: F7          .byte $F7
$B8C5: 7F          .byte $7F
$B8C6: 89          .byte $89
$B8C7: 50 E2        BVC $B8AB
$B8C9: 1F          .byte $1F
$B8CA: D1 1C        CMP ($1C),Y
$B8CC: 41 D1        EOR ($D1,X)
$B8CE: E0 E2        CPX #E2
$B8D0: DF          .byte $DF
$B8D1: D6 DC        DEC $DC,X
$B8D3: 1B          .byte $1B
$B8D4: 7B          .byte $7B
$B8D5: 1B          .byte $1B
$B8D6: 7B          .byte $7B
$B8D7: 00           BRK
$B8D8: 21 D6        AND ($D6,X)
$B8DA: 00           BRK
$B8DB: 18           CLC
$B8DC: 78           SEI
$B8DD: 18           CLC
$B8DE: 78           SEI
$B8DF: 00           BRK
$B8E0: 21 D3        AND ($D3,X)
$B8E2: 00           BRK
$B8E3: FF          .byte $FF
$B8E4: E0 E2        CPX #E2
$B8E6: EF          .byte $EF
$B8E7: D1 00        CMP ($00),Y
$B8E9: 22          .byte $22
$B8EA: D1 0E        CMP ($0E),Y
$B8EC: 20 23 D1     JSR $D123      ; -> $D123
$B8EF: 00           BRK
$B8F0: 22          .byte $22
$B8F1: D0 0E        BNE $B901
$B8F3: D8           CLD
$B8F4: 5E 58 5E     LSR $5E58,X
$B8F7: 58           CLI
$B8F8: 5E 58 DE     LSR $DE58,X
$B8FB: 18           CLC
$B8FC: 1E 18 1E     ASL $1E18,X
$B8FF: 18           CLC
$B900: 1E 18 D1     ASL $D118,X
$B903: 1E E7 7E     ASL $7EE7,X
$B906: D1 00        CMP ($00),Y
$B908: 6C 20 D7     JMP $D720      ; -> $D720
$B90B: FE FC FE     INC $FEFC,X
$B90E: FC          .byte $FC
$B90F: FE FC AA     INC $AAFC,X
$B912: 20 D7 02     JSR $02D7
$B915: 00           BRK
$B916: 02          .byte $02
$B917: 00           BRK
$B918: 02          .byte $02
$B919: 54          .byte $54
$B91A: 00           BRK
$B91B: 72          .byte $72
$B91C: D7          .byte $D7
$B91D: 00           BRK
$B91E: A8           TAY
$B91F: 54          .byte $54
$B920: A8           TAY
$B921: 54          .byte $54
$B922: A8           TAY
$B923: 54          .byte $54
$B924: 20 D2 0F     JSR $0FD2
$B927: CF          .byte $CF
$B928: 43          .byte $43
$B929: D4          .byte $D4
$B92A: CF          .byte $CF
$B92B: 0F          .byte $0F
$B92C: E0 20        CPX #20
$B92E: 44          .byte $44
$B92F: D2          .byte $D2
$B930: 20 E0 20     JSR $20E0
$B933: DC 20 40     CPY $4020,X
$B936: 50 C0        BVC $B8F8
$B938: B1 91        LDA ($91),Y
$B93A: F6 EE        INC $EE,X
$B93C: CB          .byte $CB
$B93D: 9D 9E 18     STA $189E,X
$B940: E2          .byte $E2
$B941: 3C          .byte $3C
$B942: DA          .byte $DA
$B943: 00           BRK
$B944: 18           CLC
$B945: 7C          .byte $7C
$B946: 7F          .byte $7F
$B947: FF          .byte $FF
$B948: F3          .byte $F3
$B949: E3          .byte $E3
$B94A: C7          .byte $C7
$B94B: C5 81        CMP $81
$B94D: 50 DA        BVC $B929
$B94F: 10 1A        BPL $B96B
$B951: 3A          .byte $3A
$B952: FA          .byte $FA
$B953: FB          .byte $FB
$B954: FA          .byte $FA
$B955: FB          .byte $FB
$B956: FD FE 83     SBC $83FE,X
$B959: 58           CLI
$B95A: D2          .byte $D2
$B95B: 01 00        ORA ($00,X)
$B95D: 3B          .byte $3B
$B95E: E2          .byte $E2
$B95F: F4          .byte $F4
$B960: D3          .byte $D3
$B961: B4 EE        LDY $EE,X
$B963: 1E 3E E3     ASL $E33E,X
$B966: F3          .byte $F3
$B967: D6 E1        DEC $E1,X
$B969: 01 79        ORA ($79,X)
$B96B: 7F          .byte $7F
$B96C: 7E 7C 47     ROR $477C,X
$B96F: 80          .byte $80
$B970: D4          .byte $D4
$B971: 47          .byte $47
$B972: 77          .byte $77
$B973: 37          .byte $37
$B974: 17          .byte $17
$B975: 4E 80 DD     LSR $DD80      ; -> $DD80
$B978: 44          .byte $44
$B979: 22          .byte $22
$B97A: 50 28        BVC $B9A4
$B97C: 55 6D        EOR $6D,X
$B97E: 6B          .byte $6B
$B97F: 63          .byte $63
$B980: 6F          .byte $6F
$B981: 77          .byte $77
$B982: 7B          .byte $7B
$B983: 7D 36 30     ADC $3036,X
$B986: 8F          .byte $8F
$B987: 89          .byte $89
$B988: D0 0D        BNE $B997
$B98A: 1D 0D 1D     ORA $1D0D,X
$B98D: 0D 1D 0D     ORA $0D1D
$B990: 1D CC DC     ORA $DCCC,X
$B993: CC DC CC     CPY $CCDC      ; -> $CCDC
$B996: DC CC DC     CPY $DCCC,X
$B999: D2          .byte $D2
$B99A: FF          .byte $FF
$B99B: FC          .byte $FC
$B99C: E3          .byte $E3
$B99D: FD D3 80     SBC $80D3,X
$B9A0: BB          .byte $BB
$B9A1: 83          .byte $83
$B9A2: 20 35 D0     JSR $D035      ; -> $D035
$B9A5: 00           BRK
$B9A6: 38           SEC
$B9A7: 00           BRK
$B9A8: EC 2E AC     CPX $AC2E      ; -> $AC2E
$B9AB: AE AC 2E     LDX $2EAC
$B9AE: EC EE 0C     CPX $0CEE
$B9B1: 0E 8C 8E     ASL $8E8C      ; -> $8E8C
$B9B4: 8C D4 0E     STY $0ED4
$B9B7: 0C          .byte $0C
$B9B8: 0E D8 22     ASL $22D8
$B9BB: D1 00        CMP ($00),Y
$B9BD: E2          .byte $E2
$B9BE: A8           TAY
$B9BF: 20 D1 18     JSR $18D1
$B9C2: 22          .byte $22
$B9C3: D1 00        CMP ($00),Y
$B9C5: 38           SEC
$B9C6: D1 FF        CMP ($FF),Y
$B9C8: E6 7E        INC $7E
$B9CA: D2          .byte $D2
$B9CB: 00           BRK
$B9CC: 02          .byte $02
$B9CD: 5C          .byte $5C
$B9CE: 20 DE 7C     JSR $7CDE
$B9D1: AA           TAX
$B9D2: 56 AA        LSR $AA,X
$B9D4: 56 AA        LSR $AA,X
$B9D6: FE 00 FE     INC $FE00,X
$B9D9: 54          .byte $54
$B9DA: A8           TAY
$B9DB: 54          .byte $54
$B9DC: A8           TAY
$B9DD: 54          .byte $54
$B9DE: 20 D1 FC     JSR $FCD1      ; -> $FCD1
$B9E1: 62          .byte $62
$B9E2: D2          .byte $D2
$B9E3: 00           BRK
$B9E4: FE 5D 20     INC $205D,X
$B9E7: D1 A8        CMP ($A8),Y
$B9E9: 23          .byte $23
$B9EA: D1 CF        CMP ($CF),Y
$B9EC: 43          .byte $43
$B9ED: D1 CF        CMP ($CF),Y
$B9EF: 24 D1        BIT $D1
$B9F1: 20 44 D0     JSR $D044      ; -> $D044
$B9F4: 20 A1 90     JSR $90A1      ; -> $90A1
$B9F7: A8           TAY
$B9F8: D0 CC        BNE $B9C6
$B9FA: E4 72        CPX $72
$B9FC: 78           SEI
$B9FD: 3C          .byte $3C
$B9FE: 3E 3F 1F     ROL $1F3F,X
$BA01: 1E 0E 86     ASL $860E,X
$BA04: D0 81        BNE $B987
$BA06: 87          .byte $87
$BA07: 8F          .byte $8F
$BA08: 08           PHP
$BA09: 00           BRK
$BA0A: 20 40 10     JSR $1040
$BA0D: 40           RTI
$BA0E: 30 20        BMI $BA30
$BA10: 60           RTS
$BA11: 67          .byte $67
$BA12: EF          .byte $EF
$BA13: DF          .byte $DF
$BA14: D8           CLD
$BA15: D1 DA        CMP ($DA),Y
$BA17: 21 D6        AND ($D6,X)
$BA19: 7F          .byte $7F
$BA1A: 1F          .byte $1F
$BA1B: 0F          .byte $0F
$BA1C: 04          .byte $04
$BA1D: 00           BRK
$BA1E: 03          .byte $03
$BA1F: 30 D5        BMI $B9F6
$BA21: 80          .byte $80
$BA22: E0 F0        CPX #F0
$BA24: F9 77 42     SBC $4277,Y
$BA27: D4          .byte $D4
$BA28: FC          .byte $FC
$BA29: 7C          .byte $7C
$BA2A: 9C          .byte $9C
$BA2B: 40           RTI
$BA2C: 45 28        EOR $28
$BA2E: D4          .byte $D4
$BA2F: 83          .byte $83
$BA30: E7          .byte $E7
$BA31: 3F          .byte $3F
$BA32: 80          .byte $80
$BA33: 61 20        ADC ($20,X)
$BA35: D2          .byte $D2
$BA36: 7F          .byte $7F
$BA37: 3F          .byte $3F
$BA38: 40           RTI
$BA39: D2          .byte $D2
$BA3A: F7          .byte $F7
$BA3B: 07          .byte $07
$BA3C: 2E D2 F3     ROL $F3D2      ; -> $F3D2
$BA3F: F8           SED
$BA40: 21 20        AND ($20,X)
$BA42: 2B          .byte $2B
$BA43: 20 D4 07     JSR $07D4
$BA46: 03          .byte $03
$BA47: 41 00        EOR ($00,X)
$BA49: 31 D1        AND ($D1),Y
$BA4B: 00           BRK
$BA4C: 21 D1        AND ($D1,X)
$BA4E: 3E 50 21     ROL $2150,X
$BA51: D6 57        DEC $57,X
$BA53: 37          .byte $37
$BA54: B7          .byte $B7
$BA55: 17          .byte $17
$BA56: E7          .byte $E7
$BA57: 0F          .byte $0F
$BA58: 21 59        AND ($59,X)
$BA5A: D4          .byte $D4
$BA5B: 0E FE FC     ASL $FCFE      ; -> $FCFE
$BA5E: 0D E2 1F     ORA $1FE2
$BA61: D1 00        CMP ($00),Y
$BA63: E2          .byte $E2
$BA64: 05 20        ORA $20
$BA66: D1 CC        CMP ($CC),Y
$BA68: E2          .byte $E2
$BA69: DF          .byte $DF
$BA6A: D1 C0        CMP ($C0),Y
$BA6C: 3B          .byte $3B
$BA6D: 41 D1        EOR ($D1,X)
$BA6F: 00           BRK
$BA70: E2          .byte $E2
$BA71: 55 30        EOR $30,X
$BA73: 21 40        AND ($40,X)
$BA75: D2          .byte $D2
$BA76: FF          .byte $FF
$BA77: EC 22 D1     CPX $D122      ; -> $D122
$BA7A: 00           BRK
$BA7B: E2          .byte $E2
$BA7C: 54          .byte $54
$BA7D: 20 D1 0C     JSR $0CD1
$BA80: 22          .byte $22
$BA81: D1 00        CMP ($00),Y
$BA83: 35 D1        AND $D1,X
$BA85: FF          .byte $FF
$BA86: E5 02        SBC $02
$BA88: D3          .byte $D3
$BA89: 7E 00 FF     ROR $FF00,X
$BA8C: 5C          .byte $5C
$BA8D: 30 62        BMI $BAF1
$BA8F: D2          .byte $D2
$BA90: 00           BRK
$BA91: FF          .byte $FF
$BA92: 5D 30 62     EOR $6230,X
$BA95: D7          .byte $D7
$BA96: 00           BRK
$BA97: FF          .byte $FF
$BA98: 54          .byte $54
$BA99: A8           TAY
$BA9A: 54          .byte $54
$BA9B: A8           TAY
$BA9C: 54          .byte $54
$BA9D: 30 53        BMI $BAF2
$BA9F: 31 44        AND ($44),Y
$BAA1: 40           RTI
$BAA2: 2C D6 3E     BIT $3ED6
$BAA5: 1F          .byte $1F
$BAA6: 18           CLC
$BAA7: 08           PHP
$BAA8: 04          .byte $04
$BAA9: 00           BRK
$BAAA: E2          .byte $E2
$BAAB: 81 D1        STA ($D1,X)
$BAAD: C0 24        CPY #24
$BAAF: D6 F3        DEC $F3,X
$BAB1: F8           SED
$BAB2: FF          .byte $FF
$BAB3: 10 40        BPL $BAF5
$BAB5: 90 30        BCC $BAE7
$BAB7: D3          .byte $D3
$BAB8: 15 AB        ORA $AB,X
$BABA: DC E2 DF     CPY $DFE2,X
$BABD: D0 1F        BNE $BADE
$BABF: 6F          .byte $6F
$BAC0: FF          .byte $FF
$BAC1: 7F          .byte $7F
$BAC2: 3F          .byte $3F
$BAC3: 06 07        ASL $07
$BAC5: 18           CLC
$BAC6: 11 3A        ORA ($3A),Y
$BAC8: 52          .byte $52
$BAC9: 43          .byte $43
$BACA: F3          .byte $F3
$BACB: F7          .byte $F7
$BACC: EF          .byte $EF
$BACD: FC          .byte $FC
$BACE: E2          .byte $E2
$BACF: FB          .byte $FB
$BAD0: D1 FE        CMP ($FE),Y
$BAD2: 21 DB        AND ($DB,X)
$BAD4: 80          .byte $80
$BAD5: 40           RTI
$BAD6: 00           BRK
$BAD7: 40           RTI
$BAD8: 00           BRK
$BAD9: 40           RTI
$BADA: 80          .byte $80
$BADB: 00           BRK
$BADC: F8           SED
$BADD: FD 7B 2F     SBC $2F7B,X
$BAE0: D3          .byte $D3
$BAE1: F7          .byte $F7
$BAE2: CF          .byte $CF
$BAE3: 3F          .byte $3F
$BAE4: 81 80        STA ($80,X)
$BAE6: 41 D1        EOR ($D1,X)
$BAE8: F9 2B D1     SBC $D12B,Y
$BAEB: C0 50        CPY #50
$BAED: E2          .byte $E2
$BAEE: 04          .byte $04
$BAEF: D1 00        CMP ($00),Y
$BAF1: 71 D1        ADC ($D1),Y
$BAF3: 3F          .byte $3F
$BAF4: C0 D2        CPY #D2
$BAF6: 1F          .byte $1F
$BAF7: 30 E2        BMI $BADB
$BAF9: 20 31 D2     JSR $D231      ; -> $D231
$BAFC: E0 C0        CPX #C0
$BAFE: 26 D1        ROL $D1
$BB00: 87          .byte $87
$BB01: 40           RTI
$BB02: D4          .byte $D4
$BB03: F0 08        BEQ $BB0D
$BB05: 10 08        BPL $BB0F
$BB07: 31 D2        AND ($D2),Y
$BB09: 07          .byte $07
$BB0A: 03          .byte $03
$BB0B: 25 D1        AND $D1
$BB0D: E1 61        SBC ($61,X)
$BB0F: D2          .byte $D2
$BB10: 00           BRK
$BB11: 55 80        EOR $80,X
$BB13: D4          .byte $D4
$BB14: F3          .byte $F3
$BB15: E0 E1        CPX #E1
$BB17: F3          .byte $F3
$BB18: 2E E2 EF     ROL $EFE2      ; -> $EFE2
$BB1B: D4          .byte $D4
$BB1C: 00           BRK
$BB1D: 04          .byte $04
$BB1E: 01 03        ORA ($03,X)
$BB20: E2          .byte $E2
$BB21: 07          .byte $07
$BB22: D3          .byte $D3
$BB23: 0E 0F 3F     ASL $3F0F
$BB26: 61 D0        ADC ($D0,X)
$BB28: F1 3F        SBC ($3F),Y
$BB2A: FE F7 A9     INC $A9F7,X
$BB2D: F2          .byte $F2
$BB2E: A4 40        LDY $40
$BB30: A0 CC        LDY #CC
$BB32: F0 F8        BEQ $BB2C
$BB34: FC          .byte $FC
$BB35: F8           SED
$BB36: D8           CLD
$BB37: F4          .byte $F4
$BB38: D0 FC        BNE $BB36
$BB3A: C0 F2        CPY #F2
$BB3C: 30 5C        BMI $BB9A
$BB3E: 88           DEY
$BB3F: 48           PHA
$BB40: 20 00 FF     JSR $FF00      ; -> $FF00
$BB43: 7F          .byte $7F
$BB44: 7B          .byte $7B
$BB45: FE EF FD     INC $FDEF,X
$BB48: 77          .byte $77
$BB49: D9 7E 00     CMP $007E,Y
$BB4C: 01 14        ORA ($14,X)
$BB4E: 01 10        ORA ($10,X)
$BB50: 02          .byte $02
$BB51: 28           PLP
$BB52: 05 30        ORA $30
$BB54: D5 01        CMP $01,X
$BB56: 02          .byte $02
$BB57: 00           BRK
$BB58: 07          .byte $07
$BB59: 0F          .byte $0F
$BB5A: 21 D2        AND ($D2,X)
$BB5C: FE FC E2     INC $E2FC,X
$BB5F: F8           SED
$BB60: D2          .byte $D2
$BB61: F0 E0        BEQ $BB43
$BB63: E2          .byte $E2
$BB64: 20 D8 03     JSR $03D8
$BB67: F3          .byte $F3
$BB68: A0 0E        LDY #0E
$BB6A: E0 F6        CPX #F6
$BB6C: 87          .byte $87
$BB6D: 84 28        STY $28
$BB6F: D4          .byte $D4
$BB70: 00           BRK
$BB71: 0E 00 06     ASL $0600
$BB74: E2          .byte $E2
$BB75: 08           PHP
$BB76: D8           CLD
$BB77: 80          .byte $80
$BB78: 9F          .byte $9F
$BB79: 95 80        STA $80,X
$BB7B: 3F          .byte $3F
$BB7C: 7F          .byte $7F
$BB7D: E1 21        SBC ($21,X)
$BB7F: 46 50        LSR $50
$BB81: D5 80        CMP $80,X
$BB83: 60           RTS
$BB84: 30 50        BMI $BBD6
$BB86: A8           TAY
$BB87: 21 D3        AND ($D3,X)
$BB89: 7F          .byte $7F
$BB8A: 1F          .byte $1F
$BB8B: 0F          .byte $0F
$BB8C: E2          .byte $E2
$BB8D: 07          .byte $07
$BB8E: D2          .byte $D2
$BB8F: 03          .byte $03
$BB90: FE E2 FD     INC $FDE2,X
$BB93: E2          .byte $E2
$BB94: FB          .byte $FB
$BB95: D4          .byte $D4
$BB96: F7          .byte $F7
$BB97: 87          .byte $87
$BB98: 6F          .byte $6F
$BB99: 00           BRK
$BB9A: 25 28        AND $28
$BB9C: E2          .byte $E2
$BB9D: 07          .byte $07
$BB9E: D9 6F 3F     CMP $3F6F,Y
$BBA1: 7F          .byte $7F
$BBA2: 3F          .byte $3F
$BBA3: 7F          .byte $7F
$BBA4: 3F          .byte $3F
$BBA5: 7C          .byte $7C
$BBA6: 30 60        BMI $BC08
$BBA8: 60           RTS
$BBA9: D4          .byte $D4
$BBAA: 03          .byte $03
$BBAB: 0F          .byte $0F
$BBAC: FF          .byte $FF
$BBAD: FB          .byte $FB
$BBAE: 2E 90 DB     ROL $DB90      ; -> $DB90
$BBB1: F7          .byte $F7
$BBB2: BD E3 FC     LDA $FCE3,X
$BBB5: FE FC FE     INC $FEFC,X
$BBB8: FC          .byte $FC
$BBB9: 3E 1C 0E     ROL $0E1C,X
$BBBC: 60           RTS
$BBBD: D3          .byte $D3
$BBBE: C0 E0        CPY #E0
$BBC0: 8F          .byte $8F
$BBC1: 23          .byte $23
$BBC2: D1 8F        CMP ($8F),Y
$BBC4: E2          .byte $E2
$BBC5: E7          .byte $E7
$BBC6: D8           CLD
$BBC7: F2          .byte $F2
$BBC8: F1 0E        SBC ($0E),Y
$BBCA: 6D 0E 0F     ADC $0F0E
$BBCD: 06 03        ASL $03
$BBCF: 20 E2 E2     JSR $E2E2      ; -> $E2E2
$BBD2: D9 EC F0     CMP $F0EC,Y
$BBD5: F8           SED
$BBD6: A8           TAY
$BBD7: D6 2B        DEC $2B,X
$BBD9: 8C 0C 80     STY $800C      ; -> $800C
$BBDC: 50 D8        BVC $BBB6
$BBDE: F4          .byte $F4
$BBDF: 58           CLI
$BBE0: 28           PLP
$BBE1: 34          .byte $34
$BBE2: 10 28        BPL $BC0C
$BBE4: 40           RTI
$BBE5: 20 80 D8     JSR $D880      ; -> $D880
$BBE8: 1F          .byte $1F
$BBE9: 6D 0D 1D     ADC $1D0D
$BBEC: 7D 7B BB     ADC $BB7B,X
$BBEF: C7          .byte $C7
$BBF0: 80          .byte $80
$BBF1: E2          .byte $E2
$BBF2: 1F          .byte $1F
$BBF3: 6A           ROR
$BBF4: E2          .byte $E2
$BBF5: C0 66        CPY #66
$BBF7: D4          .byte $D4
$BBF8: F6 F8        INC $F8,X
$BBFA: F0 E0        BEQ $BBDC
$BBFC: E2          .byte $E2
$BBFD: C0 26        CPY #26
$BBFF: DC 06 00     CPY $0006,X
$BC02: 0F          .byte $0F
$BC03: 1D 38 35     ORA $3538,X
$BC06: 75 78        ADC $78,X
$BC08: 7F          .byte $7F
$BC09: FF          .byte $FF
$BC0A: 7F          .byte $7F
$BC0B: 3F          .byte $3F
$BC0C: E2          .byte $E2
$BC0D: 1F          .byte $1F
$BC0E: 23          .byte $23
$BC0F: 20 D4 80     JSR $80D4      ; -> $80D4
$BC12: C0 E0        CPY #E0
$BC14: 60           RTS
$BC15: 2B          .byte $2B
$BC16: D9 98 CC     CMP $CC98,Y
$BC19: D4          .byte $D4
$BC1A: E4 D4        CPX $D4
$BC1C: E4 D4        CPX $D4
$BC1E: E4 03        CPX $03
$BC20: 75 D1        ADC $D1,X
$BC22: 6F          .byte $6F
$BC23: 47          .byte $47
$BC24: E2          .byte $E2
$BC25: 6F          .byte $6F
$BC26: D1 87        CMP ($87),Y
$BC28: E4 4F        CPX $4F
$BC2A: D1 5F        CMP ($5F),Y
$BC2C: E2          .byte $E2
$BC2D: 6F          .byte $6F
$BC2E: DB          .byte $DB
$BC2F: 07          .byte $07
$BC30: 21 68        AND ($68,X)
$BC32: 34          .byte $34
$BC33: 74          .byte $74
$BC34: 36 76        ROL $76,X
$BC36: 36 6C        ROL $6C,X
$BC38: 06 03        ASL $03
$BC3A: 25 30        AND $30
$BC3C: D3          .byte $D3
$BC3D: 01 00        ORA ($00,X)
$BC3F: 76 60        ROR $60,X
$BC41: D2          .byte $D2
$BC42: FF          .byte $FF
$BC43: 89          .byte $89
$BC44: 61 DA        ADC ($DA,X)
$BC46: 0C          .byte $0C
$BC47: 06 44        ASL $44
$BC49: 46 04        LSR $04
$BC4B: 46 04        LSR $04
$BC4D: 06 E0        ASL $E0
$BC4F: F0 E2        BEQ $BC33
$BC51: B0 D2        BCS $BC25
$BC53: F0 B0        BEQ $BC05
$BC55: 2B          .byte $2B
$BC56: E2          .byte $E2
$BC57: F8           SED
$BC58: D3          .byte $D3
$BC59: F4          .byte $F4
$BC5A: F0 F9        BEQ $BC55
$BC5C: 31 80        AND ($80),Y
$BC5E: D1 48        CMP ($48),Y
$BC60: 30 D1        BMI $BC33
$BC62: C0 E2        CPY #E2
$BC64: F2          .byte $F2
$BC65: D1 F9        CMP ($F9),Y
$BC67: 80          .byte $80
$BC68: 25 D3        AND $D3
$BC6A: 02          .byte $02
$BC6B: 00           BRK
$BC6C: 39 31 80     AND $8031,Y
$BC6F: 4A           LSR
$BC70: D4          .byte $D4
$BC71: 1F          .byte $1F
$BC72: 0A           ASL
$BC73: 05 00        ORA $00
$BC75: 56 D4        LSR $D4,X
$BC77: C0 E0        CPY #E0
$BC79: F0 80        BEQ $BBFB
$BC7B: E2          .byte $E2
$BC7C: C0 DA        CPY #DA
$BC7E: E0 F0        CPX #F0
$BC80: AA           TAX
$BC81: 55 00        EOR $00,X
$BC83: 7D 35 38     ADC $3835,X
$BC86: 1D 0F 30     ORA $300F,X
$BC89: D1 0F        CMP ($0F),Y
$BC8B: E2          .byte $E2
$BC8C: 1F          .byte $1F
$BC8D: DA          .byte $DA
$BC8E: 3F          .byte $3F
$BC8F: 7F          .byte $7F
$BC90: AA           TAX
$BC91: 55 00        EOR $00,X
$BC93: 70 60        BVS $BCF5
$BC95: E0 C0        CPX #C0
$BC97: 80          .byte $80
$BC98: 30 D8        BMI $BC72
$BC9A: D4          .byte $D4
$BC9B: E4 D4        CPX $D4
$BC9D: A4 50        LDY $50
$BC9F: A8           TAY
$BCA0: 50 00        BVC $BCA2
$BCA2: 45 28        EOR $28
$BCA4: D3          .byte $D3
$BCA5: 07          .byte $07
$BCA6: 0F          .byte $0F
$BCA7: F7          .byte $F7
$BCA8: E2          .byte $E2
$BCA9: FB          .byte $FB
$BCAA: E2          .byte $E2
$BCAB: FD 22 D2     SBC $D222,X
$BCAE: FF          .byte $FF
$BCAF: 07          .byte $07
$BCB0: 28           PLP
$BCB1: 25 30        AND $30
$BCB3: DB          .byte $DB
$BCB4: 20 70 38     JSR $3870
$BCB7: 7C          .byte $7C
$BCB8: 3F          .byte $3F
$BCB9: 7F          .byte $7F
$BCBA: 55 00        EOR $00,X
$BCBC: 03          .byte $03
$BCBD: 07          .byte $07
$BCBE: 03          .byte $03
$BCBF: A0 D3        LDY #D3
$BCC1: FF          .byte $FF
$BCC2: 55 00        EOR $00,X
$BCC4: 41 40        EOR ($40,X)
$BCC6: D8           CLD
$BCC7: 0C          .byte $0C
$BCC8: 0E 1C 3E     ASL $3E1C
$BCCB: FC          .byte $FC
$BCCC: FE 54 00     INC $0054,X
$BCCF: 24 D1        BIT $D1
$BCD1: C0 50        CPY #50
$BCD3: 00           BRK
$BCD4: AA           TAX
$BCD5: 00           BRK
$BCD6: 00           BRK
$BCD7: 84 11        STY $11
$BCD9: 00           BRK
$BCDA: 00           BRK
$BCDB: A0 00        LDY #00
$BCDD: 00           BRK
$BCDE: 80          .byte $80
$BCDF: 20 00 00     JSR $0000
$BCE2: 0A           ASL
$BCE3: 00           BRK
$BCE4: 00           BRK
$BCE5: 08           PHP
$BCE6: 02          .byte $02
$BCE7: 00           BRK
$BCE8: 00           BRK
$BCE9: 04          .byte $04
$BCEA: 3E 43 09     ROL $0943,X
$BCED: 00           BRK
$BCEE: 01 02        ORA ($02,X)
$BCF0: 03          .byte $03
$BCF1: 05 06        ORA $06
$BCF3: 07          .byte $07
$BCF4: 08           PHP
$BCF5: 0A           ASL
$BCF6: 0B          .byte $0B
$BCF7: 0C          .byte $0C
$BCF8: 0D F5 00     ORA $00F5
$BCFB: 30 F3        BMI $BCF0
$BCFD: 05 30        ORA $30
$BCFF: D1 08        CMP ($08),Y
$BD01: 23          .byte $23
$BD02: D1 0A        CMP ($0A),Y
$BD04: 30 F4        BMI $BCFA
$BD06: 0B          .byte $0B
$BD07: D1 04        CMP ($04),Y
$BD09: F4          .byte $F4
$BD0A: 0F          .byte $0F
$BD0B: 30 F4        BMI $BD01
$BD0D: 13          .byte $13
$BD0E: 30 F4        BMI $BD04
$BD10: 17          .byte $17
$BD11: 30 F4        BMI $BD07
$BD13: 1B          .byte $1B
$BD14: D1 04        CMP ($04),Y
$BD16: F4          .byte $F4
$BD17: 1F          .byte $1F
$BD18: 30 F4        BMI $BD0E
$BD1A: 23          .byte $23
$BD1B: 30 F4        BMI $BD11
$BD1D: 27          .byte $27
$BD1E: 30 F4        BMI $BD14
$BD20: 2B          .byte $2B
$BD21: D1 04        CMP ($04),Y
$BD23: F4          .byte $F4
$BD24: 2F          .byte $2F
$BD25: 30 F3        BMI $BD1A
$BD27: 33          .byte $33
$BD28: 40           RTI
$BD29: F4          .byte $F4
$BD2A: 36 30        ROL $30,X
$BD2C: F4          .byte $F4
$BD2D: 3A          .byte $3A
$BD2E: C0 C0        CPY #C0
$BD30: C0 C0        CPY #C0
$BD32: 50 F3        BVC $BD27
$BD34: 3E D1 3E     ROL $3ED1,X
$BD37: 40           RTI
$BD38: D2          .byte $D2
$BD39: 41 42        EOR ($42,X)
$BD3B: 40           RTI
$BD3C: D1 3E        CMP ($3E),Y
$BD3E: 32          .byte $32
$BD3F: 80          .byte $80
$BD40: F4          .byte $F4
$BD41: 44          .byte $44
$BD42: 30 F4        BMI $BD38
$BD44: 48           PHA
$BD45: 30 F4        BMI $BD3B
$BD47: 4C 80 F4     JMP $F480      ; -> $F480
$BD4A: 50 30        BVC $BD7C
$BD4C: F4          .byte $F4
$BD4D: 54          .byte $54
$BD4E: 30 F4        BMI $BD44
$BD50: 58           CLI
$BD51: 80          .byte $80
$BD52: F3          .byte $F3
$BD53: 5C          .byte $5C
$BD54: D1 3E        CMP ($3E),Y
$BD56: 30 F4        BMI $BD4C
$BD58: 5F          .byte $5F
$BD59: 30 F4        BMI $BD4F
$BD5B: 63          .byte $63
$BD5C: 80          .byte $80
$BD5D: 00           BRK
$BD5E: 0F          .byte $0F
$BD5F: 29 30        AND #30
$BD61: 38           SEC
$BD62: 0F          .byte $0F
$BD63: 30 10        BMI $BD75
$BD65: 01 0F        ORA ($0F,X)
$BD67: 30 16        BMI $BD7F
$BD69: 1C          .byte $1C
$BD6A: 1C          .byte $1C
$BD6B: 0A           ASL
$BD6C: 58           CLI
$BD6D: 03          .byte $03
$BD6E: FB          .byte $FB
$BD6F: 03          .byte $03
$BD70: 10 04        BPL $BD76
$BD72: 91 04        STA ($04),Y
$BD74: 00           BRK
$BD75: FF          .byte $FF
$BD76: 01 80        ORA ($80,X)
$BD78: 08           PHP
$BD79: BB          .byte $BB
$BD7A: 02          .byte $02
$BD7B: E9 FC        SBC #FC
$BD7D: FE AF C0     INC $C0AF,X
$BD80: 04          .byte $04
$BD81: F5 EF        SBC $EF,X
$BD83: F7          .byte $F7
$BD84: 21 D6        AND ($D6,X)
$BD86: 98           TYA
$BD87: 6B          .byte $6B
$BD88: B8           CLV
$BD89: DB          .byte $DB
$BD8A: 6B          .byte $6B
$BD8B: 98           TYA
$BD8C: 80          .byte $80
$BD8D: 21 D3        AND ($D3,X)
$BD8F: F5 75        SBC $75,X
$BD91: F5 E2        SBC $E2,X
$BD93: 72          .byte $72
$BD94: D1 F7        CMP ($F7),Y
$BD96: 80          .byte $80
$BD97: 21 D1        AND ($D1,X)
$BD99: 56 E2        LSR $E2,X
$BD9B: 52          .byte $52
$BD9C: E3          .byte $E3
$BD9D: 54          .byte $54
$BD9E: 80          .byte $80
$BD9F: 81 C0        STA ($C0,X)
$BDA1: 40           RTI
$BDA2: A1 D3        LDA ($D3,X)
$BDA4: F0 F7        BEQ $BD9D
$BDA6: F4          .byte $F4
$BDA7: 3D 50 32     AND $3250,X
$BDAA: 21 D3        AND ($D3,X)
$BDAC: 00           BRK
$BDAD: FF          .byte $FF
$BDAE: 00           BRK
$BDAF: 31 50        AND ($50),Y
$BDB1: 51 D3        EOR ($D3),Y
$BDB3: 00           BRK
$BDB4: FF          .byte $FF
$BDB5: 00           BRK
$BDB6: 31 50        AND ($50),Y
$BDB8: D3          .byte $D3
$BDB9: FF          .byte $FF
$BDBA: F1 FD        SBC ($FD),Y
$BDBC: 21 D3        AND ($D3,X)
$BDBE: 0F          .byte $0F
$BDBF: EF          .byte $EF
$BDC0: 2F          .byte $2F
$BDC1: 3A          .byte $3A
$BDC2: 50 33        BVC $BDF7
$BDC4: 31 D1        AND ($D1),Y
$BDC6: F3          .byte $F3
$BDC7: 37          .byte $37
$BDC8: D1 EB        CMP ($EB),Y
$BDCA: 50 D3        BVC $BD9F
$BDCC: E1 00        SBC ($00,X)
$BDCE: EA           NOP
$BDCF: 61 E2        ADC ($E2,X)
$BDD1: DF          .byte $DF
$BDD2: 50 D3        BVC $BDA7
$BDD4: FF          .byte $FF
$BDD5: 00           BRK
$BDD6: DF          .byte $DF
$BDD7: 41 D4        EOR ($D4,X)
$BDD9: 9F          .byte $9F
$BDDA: 87          .byte $87
$BDDB: A1 B9        LDA ($B9,X)
$BDDD: 50 D3        BVC $BDB2
$BDDF: 87          .byte $87
$BDE0: 00           BRK
$BDE1: B9 51 D3     LDA $D351,Y
$BDE4: FE FC F9     INC $F9FC,X
$BDE7: 60           RTS
$BDE8: DA          .byte $DA
$BDE9: 01 03        ORA ($03,X)
$BDEB: FF          .byte $FF
$BDEC: E3          .byte $E3
$BDED: C9 88        CMP #88
$BDEF: 08           PHP
$BDF0: 10 A8        BPL $BD9A
$BDF2: 55 20        EOR $20,X
$BDF4: D1 04        CMP ($04),Y
$BDF6: E2          .byte $E2
$BDF7: 26 D3        ROL $D3
$BDF9: A6 88        LDX $88
$BDFB: 14          .byte $14
$BDFC: 21 D7        AND ($D7,X)
$BDFE: FC          .byte $FC
$BDFF: F3          .byte $F3
$BE00: CC 33 36     CPY $3633
$BE03: 92          .byte $92
$BE04: FF          .byte $FF
$BE05: 50 DB        BVC $BDE2
$BE07: 24 00        BIT $00
$BE09: FF          .byte $FF
$BE0A: 33          .byte $33
$BE0B: CF          .byte $CF
$BE0C: 3B          .byte $3B
$BE0D: E2          .byte $E2
$BE0E: 85 15        STA $15
$BE10: 94 FF        STY $FF,X
$BE12: 40           RTI
$BE13: DC 04 14     CPY $1404,X
$BE16: 94 FF        STY $FF,X
$BE18: DF          .byte $DF
$BE19: EF          .byte $EF
$BE1A: AF          .byte $AF
$BE1B: 77          .byte $77
$BE1C: D0 20        BNE $BE3E
$BE1E: C0 FF        CPY #FF
$BE20: 50 D2        BVC $BDF4
$BE22: 0F          .byte $0F
$BE23: 00           BRK
$BE24: 31 D1        AND ($D1),Y
$BE26: 81 22        STA ($22,X)
$BE28: D3          .byte $D3
$BE29: 61 21        ADC ($21,X)
$BE2B: F8           SED
$BE2C: 30 D4        BMI $BE02
$BE2E: 78           SEI
$BE2F: 04          .byte $04
$BE30: 6C AC 8D     JMP $8DAC      ; -> $8DAC
$BE33: 82          .byte $82
$BE34: 81 D1        STA ($D1,X)
$BE36: E7          .byte $E7
$BE37: E2          .byte $E2
$BE38: DB          .byte $DB
$BE39: D2          .byte $D2
$BE3A: C3          .byte $C3
$BE3B: DB          .byte $DB
$BE3C: B1 E2        LDA ($E2),Y
$BE3E: FB          .byte $FB
$BE3F: D6 1B        DEC $1B,X
$BE41: 6F          .byte $6F
$BE42: 1F          .byte $1F
$BE43: 6F          .byte $6F
$BE44: 1F          .byte $1F
$BE45: FF          .byte $FF
$BE46: 8A           TXA
$BE47: 83          .byte $83
$BE48: D0 F3        BNE $BE3D
$BE4A: C3          .byte $C3
$BE4B: 89          .byte $89
$BE4C: 92          .byte $92
$BE4D: 9A           TXS
$BE4E: C1 FB        CMP ($FB,X)
$BE50: E0 10        CPX #10
$BE52: C0 01        CPY #01
$BE54: 80          .byte $80
$BE55: 10 C1        BPL $BE18
$BE57: 00           BRK
$BE58: 1B          .byte $1B
$BE59: D5 C7        CMP $C7,X
$BE5B: C6 D6        DEC $D6
$BE5D: C6 C7        DEC $C7
$BE5F: 2F          .byte $2F
$BE60: 20 D8 C6     JSR $C6D8      ; -> $C6D8
$BE63: 02          .byte $02
$BE64: 46 00        LSR $00
$BE66: F7          .byte $F7
$BE67: 00           BRK
$BE68: FF          .byte $FF
$BE69: BD E2 3D     LDA $3DE2,X
$BE6C: D1 31        CMP ($31),Y
$BE6E: E2          .byte $E2
$BE6F: F1 D1        SBC ($D1),Y
$BE71: FF          .byte $FF
$BE72: 20 D6 3D     JSR $3DD6
$BE75: 00           BRK
$BE76: 31 00        AND ($00),Y
$BE78: F1 00        SBC ($00),Y
$BE7A: 81 D1        STA ($D1,X)
$BE7C: 01 70        ORA ($70,X)
$BE7E: D1 FE        CMP ($FE),Y
$BE80: 51 D3        EOR ($D3),Y
$BE82: FE FD FB     INC $FBFD,X
$BE85: 80          .byte $80
$BE86: D8           CLD
$BE87: F3          .byte $F3
$BE88: EC DF BF     CPX $BFDF      ; -> $BFDF
$BE8B: 7F          .byte $7F
$BE8C: F6 EE        INC $EE,X
$BE8E: DD 80 D0     CMP $D080,X
$BE91: F2          .byte $F2
$BE92: E5 0B        SBC $0B
$BE94: 96 2C        STX $2C,Y
$BE96: 58           CLI
$BE97: B0 61        BCS $BEFA
$BE99: 06 0C        ASL $0C
$BE9B: 19 32 65     ORA $6532,Y
$BE9E: CB          .byte $CB
$BE9F: 96 2C        STX $2C,Y
$BEA1: DD C3 87     CMP $87C3,X
$BEA4: 0F          .byte $0F
$BEA5: 1F          .byte $1F
$BEA6: 3F          .byte $3F
$BEA7: 7F          .byte $7F
$BEA8: 3F          .byte $3F
$BEA9: CF          .byte $CF
$BEAA: 40           RTI
$BEAB: B0 60        BCS $BF0D
$BEAD: C0 80        CPY #80
$BEAF: 30 D0        BMI $BE81
$BEB1: 9B          .byte $9B
$BEB2: C9 CC        CMP #CC
$BEB4: E4 E6        CPX $E6
$BEB6: F2          .byte $F2
$BEB7: F3          .byte $F3
$BEB8: F9 12 00     SBC $0012,Y
$BEBB: 08           PHP
$BEBC: 00           BRK
$BEBD: 04          .byte $04
$BEBE: 00           BRK
$BEBF: 02          .byte $02
$BEC0: 00           BRK
$BEC1: DB          .byte $DB
$BEC2: 5C          .byte $5C
$BEC3: 34          .byte $34
$BEC4: 90 81        BCC $BE47
$BEC6: 4D 79 26     EOR $2679
$BEC9: 3C          .byte $3C
$BECA: 5C          .byte $5C
$BECB: 35 10        AND $10,X
$BECD: 32          .byte $32
$BECE: 20 D4 0C     JSR $0CD4
$BED1: 04          .byte $04
$BED2: 00           BRK
$BED3: 80          .byte $80
$BED4: 2B          .byte $2B
$BED5: E2          .byte $E2
$BED6: E0 D4        CPX #D4
$BED8: 0D E5 19     ORA $19E5
$BEDB: B9 E2 DD     LDA $DDE2,Y
$BEDE: 2E 82 E2     ROL $E282      ; -> $E282
$BEE1: CC D1 EC     CPY $ECD1      ; -> $ECD1
$BEE4: 48           PHA
$BEE5: D1 DC        CMP ($DC),Y
$BEE7: 4D D4 F4     EOR $F4D4      ; -> $F4D4
$BEEA: F7          .byte $F7
$BEEB: F0 FE        BEQ $BEEB
$BEED: 42          .byte $42
$BEEE: 40           RTI
$BEEF: 41 D2        EOR ($D2,X)
$BEF1: 00           BRK
$BEF2: FF          .byte $FF
$BEF3: 20 41 40     JSR $4041
$BEF6: 41 D2        EOR ($D2,X)
$BEF8: 00           BRK
$BEF9: F6 20        INC $20,X
$BEFB: 41 40        EOR ($40,X)
$BEFD: 4A           LSR
$BEFE: D4          .byte $D4
$BEFF: 2F          .byte $2F
$BF00: EF          .byte $EF
$BF01: 0F          .byte $0F
$BF02: 7F          .byte $7F
$BF03: 43          .byte $43
$BF04: 40           RTI
$BF05: D1 80        CMP ($80),Y
$BF07: E7          .byte $E7
$BF08: B1 90        LDA ($90),Y
$BF0A: E7          .byte $E7
$BF0B: 1B          .byte $1B
$BF0C: 90 E7        BCC $BEF5
$BF0E: 11 80        ORA ($80),Y
$BF10: D1 01        CMP ($01),Y
$BF12: E7          .byte $E7
$BF13: 19 86 D8     ORA $D886,Y
$BF16: F7          .byte $F7
$BF17: EF          .byte $EF
$BF18: DE BF 3F     DEC $3FBF,X
$BF1B: CF          .byte $CF
$BF1C: E3          .byte $E3
$BF1D: F4          .byte $F4
$BF1E: 70 D9        BVS $BEF9
$BF20: 04          .byte $04
$BF21: BD 75 EB     LDA $EB75,X
$BF24: DA          .byte $DA
$BF25: B8           CLV
$BF26: F1 F3        SBC ($F3),Y
$BF28: FF          .byte $FF
$BF29: 30 DA        BMI $BF05
$BF2B: 01 00        ORA ($00,X)
$BF2D: 01 03        ORA ($03,X)
$BF2F: 00           BRK
$BF30: 43          .byte $43
$BF31: 87          .byte $87
$BF32: 0F          .byte $0F
$BF33: 1F          .byte $1F
$BF34: 7F          .byte $7F
$BF35: 31 D5        AND ($D5),Y
$BF37: 58           CLI
$BF38: 00           BRK
$BF39: E0 80        CPX #80
$BF3B: 7F          .byte $7F
$BF3C: 21 D9        AND ($D9,X)
$BF3E: 00           BRK
$BF3F: F3          .byte $F3
$BF40: FD FB F7     SBC $F7FB,X
$BF43: E7          .byte $E7
$BF44: DB          .byte $DB
$BF45: BB          .byte $BB
$BF46: 67          .byte $67
$BF47: 40           RTI
$BF48: D5 E6        CMP $E6,X
$BF4A: DB          .byte $DB
$BF4B: BB          .byte $BB
$BF4C: 66 F9        ROR $F9
$BF4E: 28           PLP
$BF4F: 29 31        AND #31
$BF51: D1 01        CMP ($01),Y
$BF53: 70 D8        BVS $BF2D
$BF55: 93          .byte $93
$BF56: 9E          .byte $9E
$BF57: D9 4F 6F     CMP $6F4F,Y
$BF5A: 24 21        BIT $21
$BF5C: 97          .byte $97
$BF5D: 20 D6 90     JSR $90D6      ; -> $90D6
$BF60: 00           BRK
$BF61: 48           PHA
$BF62: 24 20        BIT $20
$BF64: 00           BRK
$BF65: E2          .byte $E2
$BF66: 70 E2        BVS $BF4A
$BF68: B8           CLV
$BF69: D4          .byte $D4
$BF6A: 1C          .byte $1C
$BF6B: 5C          .byte $5C
$BF6C: E0 FF        CPX #FF
$BF6E: E2          .byte $E2
$BF6F: 77          .byte $77
$BF70: E2          .byte $E2
$BF71: 3B          .byte $3B
$BF72: E2          .byte $E2
$BF73: 1D 20 32     ORA $3220,X
$BF76: D3          .byte $D3
$BF77: 07          .byte $07
$BF78: 1F          .byte $1F
$BF79: 3F          .byte $3F
$BF7A: 21 D3        AND ($D3,X)
$BF7C: DC CC C8     CPY $C8CC,X
$BF7F: 2B          .byte $2B
$BF80: 30 29        BMI $BFAB
$BF82: D5 FF        CMP $FF,X
$BF84: F0 F4        BEQ $BF7A
$BF86: 00           BRK
$BF87: 5B          .byte $5B
$BF88: 50 D1        BVC $BF5B
$BF8A: 03          .byte $03
$BF8B: 50 D7        BVC $BF64
$BF8D: BF          .byte $BF
$BF8E: 00           BRK
$BF8F: 30 00        BMI $BF91
$BF91: 6D 00 FF     ADC $FF00      ; -> $FF00
$BF94: 30 D1        BMI $BF67
$BF96: CF          .byte $CF
$BF97: 50 D7        BVC $BF70
$BF99: FD 00 C2     SBC $C200,X
$BF9C: 00           BRK
$BF9D: B6 00        LDX $00,Y
$BF9F: FF          .byte $FF
$BFA0: 30 D1        BMI $BF73
$BFA2: 3D 30 E2     AND $E230,X
$BFA5: 7F          .byte $7F
$BFA6: D1 FF        CMP ($FF),Y
$BFA8: E2          .byte $E2
$BFA9: 1F          .byte $1F
$BFAA: D2          .byte $D2
$BFAB: 00           BRK
$BFAC: DA          .byte $DA
$BFAD: 50 D1        BVC $BF80
$BFAF: C0 30        CPY #30
$BFB1: D1 B1        CMP ($B1),Y
$BFB3: 65 D1        ADC $D1
$BFB5: 80          .byte $80
$BFB6: 80          .byte $80
$BFB7: D1 1B        CMP ($1B),Y
$BFB9: 65 90        ADC $90
$BFBB: D1 11        CMP ($11),Y
$BFBD: 65 90        ADC $90
$BFBF: D1 19        CMP ($19),Y
$BFC1: E5 B9        SBC $B9
$BFC3: D2          .byte $D2
$BFC4: BB          .byte $BB
$BFC5: 03          .byte $03
$BFC6: 66 20        ROR $20
$BFC8: D1 FB        CMP ($FB),Y
$BFCA: F3          .byte $F3
$BFCB: FD 41 D2     SBC $D241,X
$BFCE: 03          .byte $03
$BFCF: 01 60        ORA ($60,X)
$BFD1: D0 3F        BNE $C012
$BFD3: CF          .byte $CF
$BFD4: F3          .byte $F3
$BFD5: 7C          .byte $7C
$BFD6: BF          .byte $BF
$BFD7: DE E9 F7     DEC $F7E9,X
$BFDA: 00           BRK
$BFDB: C0 F0        CPY #F0
$BFDD: 7C          .byte $7C
$BFDE: 3F          .byte $3F
$BFDF: 1E 08 00     ASL $0008,X
$BFE2: D6 FE        DEC $FE,X
$BFE4: FC          .byte $FC
$BFE5: F9 F7 2F     SBC $2FF7,Y
$BFE8: 5F          .byte $5F
$BFE9: 21 20        AND ($20,X)
$BFEB: D8           CLD
$BFEC: 01 06        ORA ($06,X)
$BFEE: 0C          .byte $0C
$BFEF: 58           CLI
$BFF0: F0 20        BEQ $C012
$BFF2: 9F          .byte $9F
$BFF3: 7F          .byte $7F
$BFF4: 61 D3        ADC ($D3,X)
$BFF6: 80          .byte $80
$BFF7: 40           RTI
$BFF8: 80          .byte $80
$BFF9: 80          .byte $80
$BFFA: D1 16        CMP ($16),Y
$BFFC: 20 D4 34     JSR $34D4
$BFFF: 00           BRK
$C000: ??            .byte (no data)
$C001: ??            .byte (no data)
$C002: ??            .byte (no data)
$C003: ??            .byte (no data)
$C004: ??            .byte (no data)
$C005: ??            .byte (no data)
$C006: ??            .byte (no data)
$C007: ??            .byte (no data)
$C008: ??            .byte (no data)
$C009: ??            .byte (no data)
$C00A: ??            .byte (no data)
$C00B: ??            .byte (no data)
$C00C: ??            .byte (no data)
$C00D: ??            .byte (no data)
$C00E: ??            .byte (no data)
$C00F: ??            .byte (no data)
$C010: ??            .byte (no data)
$C011: ??            .byte (no data)
$C012: ??            .byte (no data)
$C013: ??            .byte (no data)
$C014: ??            .byte (no data)
$C015: ??            .byte (no data)
$C016: ??            .byte (no data)
$C017: ??            .byte (no data)
$C018: ??            .byte (no data)
$C019: ??            .byte (no data)
$C01A: ??            .byte (no data)
$C01B: ??            .byte (no data)
$C01C: ??            .byte (no data)
$C01D: ??            .byte (no data)
$C01E: ??            .byte (no data)
$C01F: ??            .byte (no data)
$C020: ??            .byte (no data)
$C021: ??            .byte (no data)
$C022: ??            .byte (no data)
$C023: ??            .byte (no data)
$C024: ??            .byte (no data)
$C025: ??            .byte (no data)
$C026: ??            .byte (no data)
$C027: ??            .byte (no data)
$C028: ??            .byte (no data)
$C029: ??            .byte (no data)
$C02A: ??            .byte (no data)
$C02B: ??            .byte (no data)
$C02C: ??            .byte (no data)
$C02D: ??            .byte (no data)
$C02E: ??            .byte (no data)
$C02F: ??            .byte (no data)
$C030: ??            .byte (no data)
$C031: ??            .byte (no data)
$C032: ??            .byte (no data)
$C033: ??            .byte (no data)
$C034: ??            .byte (no data)
$C035: ??            .byte (no data)
$C036: ??            .byte (no data)
$C037: ??            .byte (no data)
$C038: ??            .byte (no data)
$C039: ??            .byte (no data)
$C03A: ??            .byte (no data)
$C03B: ??            .byte (no data)
$C03C: ??            .byte (no data)
$C03D: ??            .byte (no data)
$C03E: ??            .byte (no data)
$C03F: ??            .byte (no data)
$C040: ??            .byte (no data)
$C041: ??            .byte (no data)
$C042: ??            .byte (no data)
$C043: ??            .byte (no data)
$C044: ??            .byte (no data)
$C045: ??            .byte (no data)
$C046: ??            .byte (no data)
$C047: ??            .byte (no data)
$C048: ??            .byte (no data)
$C049: ??            .byte (no data)
$C04A: ??            .byte (no data)
$C04B: ??            .byte (no data)
$C04C: ??            .byte (no data)
$C04D: ??            .byte (no data)
$C04E: ??            .byte (no data)
$C04F: ??            .byte (no data)
$C050: ??            .byte (no data)
$C051: ??            .byte (no data)
$C052: ??            .byte (no data)
$C053: ??            .byte (no data)
$C054: ??            .byte (no data)
$C055: ??            .byte (no data)
$C056: ??            .byte (no data)
$C057: ??            .byte (no data)
$C058: ??            .byte (no data)
$C059: ??            .byte (no data)
$C05A: ??            .byte (no data)
$C05B: ??            .byte (no data)
$C05C: ??            .byte (no data)
$C05D: ??            .byte (no data)
$C05E: ??            .byte (no data)
$C05F: ??            .byte (no data)
$C060: ??            .byte (no data)
$C061: ??            .byte (no data)
$C062: ??            .byte (no data)
$C063: ??            .byte (no data)
$C064: ??            .byte (no data)
$C065: ??            .byte (no data)
$C066: ??            .byte (no data)
$C067: ??            .byte (no data)
$C068: ??            .byte (no data)
$C069: ??            .byte (no data)
$C06A: ??            .byte (no data)
$C06B: ??            .byte (no data)
$C06C: ??            .byte (no data)
$C06D: ??            .byte (no data)
$C06E: ??            .byte (no data)
$C06F: ??            .byte (no data)
$C070: ??            .byte (no data)
$C071: ??            .byte (no data)
$C072: ??            .byte (no data)
$C073: ??            .byte (no data)
$C074: ??            .byte (no data)
$C075: ??            .byte (no data)
$C076: ??            .byte (no data)
$C077: ??            .byte (no data)
$C078: ??            .byte (no data)
$C079: ??            .byte (no data)
$C07A: ??            .byte (no data)
$C07B: ??            .byte (no data)
$C07C: ??            .byte (no data)
$C07D: ??            .byte (no data)
$C07E: ??            .byte (no data)
$C07F: ??            .byte (no data)
$C080: ??            .byte (no data)
$C081: ??            .byte (no data)
$C082: ??            .byte (no data)
$C083: ??            .byte (no data)
$C084: ??            .byte (no data)
$C085: ??            .byte (no data)
$C086: ??            .byte (no data)
$C087: ??            .byte (no data)
$C088: ??            .byte (no data)
$C089: ??            .byte (no data)
$C08A: ??            .byte (no data)
$C08B: ??            .byte (no data)
$C08C: ??            .byte (no data)
$C08D: ??            .byte (no data)
$C08E: ??            .byte (no data)
$C08F: ??            .byte (no data)
$C090: ??            .byte (no data)
$C091: ??            .byte (no data)
$C092: ??            .byte (no data)
$C093: ??            .byte (no data)
$C094: ??            .byte (no data)
$C095: ??            .byte (no data)
$C096: ??            .byte (no data)
$C097: ??            .byte (no data)
$C098: ??            .byte (no data)
$C099: ??            .byte (no data)
$C09A: ??            .byte (no data)
$C09B: ??            .byte (no data)
$C09C: ??            .byte (no data)
$C09D: ??            .byte (no data)
$C09E: ??            .byte (no data)
$C09F: ??            .byte (no data)
$C0A0: ??            .byte (no data)
$C0A1: ??            .byte (no data)
$C0A2: ??            .byte (no data)
$C0A3: ??            .byte (no data)
$C0A4: ??            .byte (no data)
$C0A5: ??            .byte (no data)
$C0A6: ??            .byte (no data)
$C0A7: ??            .byte (no data)
$C0A8: ??            .byte (no data)
$C0A9: ??            .byte (no data)
$C0AA: ??            .byte (no data)
$C0AB: ??            .byte (no data)
$C0AC: ??            .byte (no data)
$C0AD: ??            .byte (no data)
$C0AE: ??            .byte (no data)
$C0AF: ??            .byte (no data)
$C0B0: ??            .byte (no data)
$C0B1: ??            .byte (no data)
$C0B2: ??            .byte (no data)
$C0B3: ??            .byte (no data)
$C0B4: ??            .byte (no data)
$C0B5: ??            .byte (no data)
$C0B6: ??            .byte (no data)
$C0B7: ??            .byte (no data)
$C0B8: ??            .byte (no data)
$C0B9: ??            .byte (no data)
$C0BA: ??            .byte (no data)
$C0BB: ??            .byte (no data)
$C0BC: ??            .byte (no data)
$C0BD: ??            .byte (no data)
$C0BE: ??            .byte (no data)
$C0BF: ??            .byte (no data)
$C0C0: ??            .byte (no data)
$C0C1: ??            .byte (no data)
$C0C2: ??            .byte (no data)
$C0C3: ??            .byte (no data)
$C0C4: ??            .byte (no data)
$C0C5: ??            .byte (no data)
$C0C6: ??            .byte (no data)
$C0C7: ??            .byte (no data)
$C0C8: ??            .byte (no data)
$C0C9: ??            .byte (no data)
$C0CA: ??            .byte (no data)
$C0CB: ??            .byte (no data)
$C0CC: ??            .byte (no data)
$C0CD: ??            .byte (no data)
$C0CE: ??            .byte (no data)
$C0CF: ??            .byte (no data)
$C0D0: ??            .byte (no data)
$C0D1: ??            .byte (no data)
$C0D2: ??            .byte (no data)
$C0D3: ??            .byte (no data)
$C0D4: ??            .byte (no data)
$C0D5: ??            .byte (no data)
$C0D6: ??            .byte (no data)
$C0D7: ??            .byte (no data)
$C0D8: ??            .byte (no data)
$C0D9: ??            .byte (no data)
$C0DA: ??            .byte (no data)
$C0DB: ??            .byte (no data)
$C0DC: ??            .byte (no data)
$C0DD: ??            .byte (no data)
$C0DE: ??            .byte (no data)
$C0DF: ??            .byte (no data)
$C0E0: ??            .byte (no data)
$C0E1: ??            .byte (no data)
$C0E2: ??            .byte (no data)
$C0E3: ??            .byte (no data)
$C0E4: ??            .byte (no data)
$C0E5: ??            .byte (no data)
$C0E6: ??            .byte (no data)
$C0E7: ??            .byte (no data)
$C0E8: ??            .byte (no data)
$C0E9: ??            .byte (no data)
$C0EA: ??            .byte (no data)
$C0EB: ??            .byte (no data)
$C0EC: ??            .byte (no data)
$C0ED: ??            .byte (no data)
$C0EE: ??            .byte (no data)
$C0EF: ??            .byte (no data)
$C0F0: ??            .byte (no data)
$C0F1: ??            .byte (no data)
$C0F2: ??            .byte (no data)
$C0F3: ??            .byte (no data)
$C0F4: ??            .byte (no data)
$C0F5: ??            .byte (no data)
$C0F6: ??            .byte (no data)
$C0F7: ??            .byte (no data)
$C0F8: ??            .byte (no data)
$C0F9: ??            .byte (no data)
$C0FA: ??            .byte (no data)
$C0FB: ??            .byte (no data)
$C0FC: ??            .byte (no data)
$C0FD: ??            .byte (no data)
$C0FE: ??            .byte (no data)
$C0FF: ??            .byte (no data)
$C100: ??            .byte (no data)
$C101: ??            .byte (no data)
$C102: ??            .byte (no data)
$C103: ??            .byte (no data)
$C104: ??            .byte (no data)
$C105: ??            .byte (no data)
$C106: ??            .byte (no data)
$C107: ??            .byte (no data)
$C108: ??            .byte (no data)
$C109: ??            .byte (no data)
$C10A: ??            .byte (no data)
$C10B: ??            .byte (no data)
$C10C: ??            .byte (no data)
$C10D: ??            .byte (no data)
$C10E: ??            .byte (no data)
$C10F: ??            .byte (no data)
$C110: ??            .byte (no data)
$C111: ??            .byte (no data)
$C112: ??            .byte (no data)
$C113: ??            .byte (no data)
$C114: ??            .byte (no data)
$C115: ??            .byte (no data)
$C116: ??            .byte (no data)
$C117: ??            .byte (no data)
$C118: ??            .byte (no data)
$C119: ??            .byte (no data)
$C11A: ??            .byte (no data)
$C11B: ??            .byte (no data)
$C11C: ??            .byte (no data)
$C11D: ??            .byte (no data)
$C11E: ??            .byte (no data)
$C11F: ??            .byte (no data)
$C120: ??            .byte (no data)
$C121: ??            .byte (no data)
$C122: ??            .byte (no data)
$C123: ??            .byte (no data)
$C124: ??            .byte (no data)
$C125: ??            .byte (no data)
$C126: ??            .byte (no data)
$C127: ??            .byte (no data)
$C128: ??            .byte (no data)
$C129: ??            .byte (no data)
$C12A: ??            .byte (no data)
$C12B: ??            .byte (no data)
$C12C: ??            .byte (no data)
$C12D: ??            .byte (no data)
$C12E: ??            .byte (no data)
$C12F: ??            .byte (no data)
$C130: ??            .byte (no data)
$C131: ??            .byte (no data)
$C132: ??            .byte (no data)
$C133: ??            .byte (no data)
$C134: ??            .byte (no data)
$C135: ??            .byte (no data)
$C136: ??            .byte (no data)
$C137: ??            .byte (no data)
$C138: ??            .byte (no data)
$C139: ??            .byte (no data)
$C13A: ??            .byte (no data)
$C13B: ??            .byte (no data)
$C13C: ??            .byte (no data)
$C13D: ??            .byte (no data)
$C13E: ??            .byte (no data)
$C13F: ??            .byte (no data)
$C140: ??            .byte (no data)
$C141: ??            .byte (no data)
$C142: ??            .byte (no data)
$C143: ??            .byte (no data)
$C144: ??            .byte (no data)
$C145: ??            .byte (no data)
$C146: ??            .byte (no data)
$C147: ??            .byte (no data)
$C148: ??            .byte (no data)
$C149: ??            .byte (no data)
$C14A: ??            .byte (no data)
$C14B: ??            .byte (no data)
$C14C: ??            .byte (no data)
$C14D: ??            .byte (no data)
$C14E: ??            .byte (no data)
$C14F: ??            .byte (no data)
$C150: ??            .byte (no data)
$C151: ??            .byte (no data)
$C152: ??            .byte (no data)
$C153: ??            .byte (no data)
$C154: ??            .byte (no data)
$C155: ??            .byte (no data)
$C156: ??            .byte (no data)
$C157: ??            .byte (no data)
$C158: ??            .byte (no data)
$C159: ??            .byte (no data)
$C15A: ??            .byte (no data)
$C15B: ??            .byte (no data)
$C15C: ??            .byte (no data)
$C15D: ??            .byte (no data)
$C15E: ??            .byte (no data)
$C15F: ??            .byte (no data)
$C160: ??            .byte (no data)
$C161: ??            .byte (no data)
$C162: ??            .byte (no data)
$C163: ??            .byte (no data)
$C164: ??            .byte (no data)
$C165: ??            .byte (no data)
$C166: ??            .byte (no data)
$C167: ??            .byte (no data)
$C168: ??            .byte (no data)
$C169: ??            .byte (no data)
$C16A: ??            .byte (no data)
$C16B: ??            .byte (no data)
$C16C: ??            .byte (no data)
$C16D: ??            .byte (no data)
$C16E: ??            .byte (no data)
$C16F: ??            .byte (no data)
$C170: ??            .byte (no data)
$C171: ??            .byte (no data)
$C172: ??            .byte (no data)
$C173: ??            .byte (no data)
$C174: ??            .byte (no data)
$C175: ??            .byte (no data)
$C176: ??            .byte (no data)
$C177: ??            .byte (no data)
$C178: ??            .byte (no data)
$C179: ??            .byte (no data)
$C17A: ??            .byte (no data)
$C17B: ??            .byte (no data)
$C17C: ??            .byte (no data)
$C17D: ??            .byte (no data)
$C17E: ??            .byte (no data)
$C17F: ??            .byte (no data)
$C180: ??            .byte (no data)
$C181: ??            .byte (no data)
$C182: ??            .byte (no data)
$C183: ??            .byte (no data)
$C184: ??            .byte (no data)
$C185: ??            .byte (no data)
$C186: ??            .byte (no data)
$C187: ??            .byte (no data)
$C188: ??            .byte (no data)
$C189: ??            .byte (no data)
$C18A: ??            .byte (no data)
$C18B: ??            .byte (no data)
$C18C: ??            .byte (no data)
$C18D: ??            .byte (no data)
$C18E: ??            .byte (no data)
$C18F: ??            .byte (no data)
$C190: ??            .byte (no data)
$C191: ??            .byte (no data)
$C192: ??            .byte (no data)
$C193: ??            .byte (no data)
$C194: ??            .byte (no data)
$C195: ??            .byte (no data)
$C196: ??            .byte (no data)
$C197: ??            .byte (no data)
$C198: ??            .byte (no data)
$C199: ??            .byte (no data)
$C19A: ??            .byte (no data)
$C19B: ??            .byte (no data)
$C19C: ??            .byte (no data)
$C19D: ??            .byte (no data)
$C19E: ??            .byte (no data)
$C19F: ??            .byte (no data)
$C1A0: ??            .byte (no data)
$C1A1: ??            .byte (no data)
$C1A2: ??            .byte (no data)
$C1A3: ??            .byte (no data)
$C1A4: ??            .byte (no data)
$C1A5: ??            .byte (no data)
$C1A6: ??            .byte (no data)
$C1A7: ??            .byte (no data)
$C1A8: ??            .byte (no data)
$C1A9: ??            .byte (no data)
$C1AA: ??            .byte (no data)
$C1AB: ??            .byte (no data)
$C1AC: ??            .byte (no data)
$C1AD: ??            .byte (no data)
$C1AE: ??            .byte (no data)
$C1AF: ??            .byte (no data)
$C1B0: ??            .byte (no data)
$C1B1: ??            .byte (no data)
$C1B2: ??            .byte (no data)
$C1B3: ??            .byte (no data)
$C1B4: ??            .byte (no data)
$C1B5: ??            .byte (no data)
$C1B6: ??            .byte (no data)
$C1B7: ??            .byte (no data)
$C1B8: ??            .byte (no data)
$C1B9: ??            .byte (no data)
$C1BA: ??            .byte (no data)
$C1BB: ??            .byte (no data)
$C1BC: ??            .byte (no data)
$C1BD: ??            .byte (no data)
$C1BE: ??            .byte (no data)
$C1BF: ??            .byte (no data)
$C1C0: ??            .byte (no data)
$C1C1: ??            .byte (no data)
$C1C2: ??            .byte (no data)
$C1C3: ??            .byte (no data)
$C1C4: ??            .byte (no data)
$C1C5: ??            .byte (no data)
$C1C6: ??            .byte (no data)
$C1C7: ??            .byte (no data)
$C1C8: ??            .byte (no data)
$C1C9: ??            .byte (no data)
$C1CA: ??            .byte (no data)
$C1CB: ??            .byte (no data)
$C1CC: ??            .byte (no data)
$C1CD: ??            .byte (no data)
$C1CE: ??            .byte (no data)
$C1CF: ??            .byte (no data)
$C1D0: ??            .byte (no data)
$C1D1: ??            .byte (no data)
$C1D2: ??            .byte (no data)
$C1D3: ??            .byte (no data)
$C1D4: ??            .byte (no data)
$C1D5: ??            .byte (no data)
$C1D6: ??            .byte (no data)
$C1D7: ??            .byte (no data)
$C1D8: ??            .byte (no data)
$C1D9: ??            .byte (no data)
$C1DA: ??            .byte (no data)
$C1DB: ??            .byte (no data)
$C1DC: ??            .byte (no data)
$C1DD: ??            .byte (no data)
$C1DE: ??            .byte (no data)
$C1DF: ??            .byte (no data)
$C1E0: ??            .byte (no data)
$C1E1: ??            .byte (no data)
$C1E2: ??            .byte (no data)
$C1E3: ??            .byte (no data)
$C1E4: ??            .byte (no data)
$C1E5: ??            .byte (no data)
$C1E6: ??            .byte (no data)
$C1E7: ??            .byte (no data)
$C1E8: ??            .byte (no data)
$C1E9: ??            .byte (no data)
$C1EA: ??            .byte (no data)
$C1EB: ??            .byte (no data)
$C1EC: ??            .byte (no data)
$C1ED: ??            .byte (no data)
$C1EE: ??            .byte (no data)
$C1EF: ??            .byte (no data)
$C1F0: ??            .byte (no data)
$C1F1: ??            .byte (no data)
$C1F2: ??            .byte (no data)
$C1F3: ??            .byte (no data)
$C1F4: ??            .byte (no data)
$C1F5: ??            .byte (no data)
$C1F6: ??            .byte (no data)
$C1F7: ??            .byte (no data)
$C1F8: ??            .byte (no data)
$C1F9: ??            .byte (no data)
$C1FA: ??            .byte (no data)
$C1FB: ??            .byte (no data)
$C1FC: ??            .byte (no data)
$C1FD: ??            .byte (no data)
$C1FE: ??            .byte (no data)
$C1FF: ??            .byte (no data)
$C200: ??            .byte (no data)
$C201: ??            .byte (no data)
$C202: ??            .byte (no data)
$C203: ??            .byte (no data)
$C204: ??            .byte (no data)
$C205: ??            .byte (no data)
$C206: ??            .byte (no data)
$C207: ??            .byte (no data)
$C208: ??            .byte (no data)
$C209: ??            .byte (no data)
$C20A: ??            .byte (no data)
$C20B: ??            .byte (no data)
$C20C: ??            .byte (no data)
$C20D: ??            .byte (no data)
$C20E: ??            .byte (no data)
$C20F: ??            .byte (no data)
$C210: ??            .byte (no data)
$C211: ??            .byte (no data)
$C212: ??            .byte (no data)
$C213: ??            .byte (no data)
$C214: ??            .byte (no data)
$C215: ??            .byte (no data)
$C216: ??            .byte (no data)
$C217: ??            .byte (no data)
$C218: ??            .byte (no data)
$C219: ??            .byte (no data)
$C21A: ??            .byte (no data)
$C21B: ??            .byte (no data)
$C21C: ??            .byte (no data)
$C21D: ??            .byte (no data)
$C21E: ??            .byte (no data)
$C21F: ??            .byte (no data)
$C220: ??            .byte (no data)
$C221: ??            .byte (no data)
$C222: ??            .byte (no data)
$C223: ??            .byte (no data)
$C224: ??            .byte (no data)
$C225: ??            .byte (no data)
$C226: ??            .byte (no data)
$C227: ??            .byte (no data)
$C228: ??            .byte (no data)
$C229: ??            .byte (no data)
$C22A: ??            .byte (no data)
$C22B: ??            .byte (no data)
$C22C: ??            .byte (no data)
$C22D: ??            .byte (no data)
$C22E: ??            .byte (no data)
$C22F: ??            .byte (no data)
$C230: ??            .byte (no data)
$C231: ??            .byte (no data)
$C232: ??            .byte (no data)
$C233: ??            .byte (no data)
$C234: ??            .byte (no data)
$C235: ??            .byte (no data)
$C236: ??            .byte (no data)
$C237: ??            .byte (no data)
$C238: ??            .byte (no data)
$C239: ??            .byte (no data)
$C23A: ??            .byte (no data)
$C23B: ??            .byte (no data)
$C23C: ??            .byte (no data)
$C23D: ??            .byte (no data)
$C23E: ??            .byte (no data)
$C23F: ??            .byte (no data)
$C240: ??            .byte (no data)
$C241: ??            .byte (no data)
$C242: ??            .byte (no data)
$C243: ??            .byte (no data)
$C244: ??            .byte (no data)
$C245: ??            .byte (no data)
$C246: ??            .byte (no data)
$C247: ??            .byte (no data)
$C248: ??            .byte (no data)
$C249: ??            .byte (no data)
$C24A: ??            .byte (no data)
$C24B: ??            .byte (no data)
$C24C: ??            .byte (no data)
$C24D: ??            .byte (no data)
$C24E: ??            .byte (no data)
$C24F: ??            .byte (no data)
$C250: ??            .byte (no data)
$C251: ??            .byte (no data)
$C252: ??            .byte (no data)
$C253: ??            .byte (no data)
$C254: ??            .byte (no data)
$C255: ??            .byte (no data)
$C256: ??            .byte (no data)
$C257: ??            .byte (no data)
$C258: ??            .byte (no data)
$C259: ??            .byte (no data)
$C25A: ??            .byte (no data)
$C25B: ??            .byte (no data)
$C25C: ??            .byte (no data)
$C25D: ??            .byte (no data)
$C25E: ??            .byte (no data)
$C25F: ??            .byte (no data)
$C260: ??            .byte (no data)
$C261: ??            .byte (no data)
$C262: ??            .byte (no data)
$C263: ??            .byte (no data)
$C264: ??            .byte (no data)
$C265: ??            .byte (no data)
$C266: ??            .byte (no data)
$C267: ??            .byte (no data)
$C268: ??            .byte (no data)
$C269: ??            .byte (no data)
$C26A: ??            .byte (no data)
$C26B: ??            .byte (no data)
$C26C: ??            .byte (no data)
$C26D: ??            .byte (no data)
$C26E: ??            .byte (no data)
$C26F: ??            .byte (no data)
$C270: ??            .byte (no data)
$C271: ??            .byte (no data)
$C272: ??            .byte (no data)
$C273: ??            .byte (no data)
$C274: ??            .byte (no data)
$C275: ??            .byte (no data)
$C276: ??            .byte (no data)
$C277: ??            .byte (no data)
$C278: ??            .byte (no data)
$C279: ??            .byte (no data)
$C27A: ??            .byte (no data)
$C27B: ??            .byte (no data)
$C27C: ??            .byte (no data)
$C27D: ??            .byte (no data)
$C27E: ??            .byte (no data)
$C27F: ??            .byte (no data)
$C280: ??            .byte (no data)
$C281: ??            .byte (no data)
$C282: ??            .byte (no data)
$C283: ??            .byte (no data)
$C284: ??            .byte (no data)
$C285: ??            .byte (no data)
$C286: ??            .byte (no data)
$C287: ??            .byte (no data)
$C288: ??            .byte (no data)
$C289: ??            .byte (no data)
$C28A: ??            .byte (no data)
$C28B: ??            .byte (no data)
$C28C: ??            .byte (no data)
$C28D: ??            .byte (no data)
$C28E: ??            .byte (no data)
$C28F: ??            .byte (no data)
$C290: ??            .byte (no data)
$C291: ??            .byte (no data)
$C292: ??            .byte (no data)
$C293: ??            .byte (no data)
$C294: ??            .byte (no data)
$C295: ??            .byte (no data)
$C296: ??            .byte (no data)
$C297: ??            .byte (no data)
$C298: ??            .byte (no data)
$C299: ??            .byte (no data)
$C29A: ??            .byte (no data)
$C29B: ??            .byte (no data)
$C29C: ??            .byte (no data)
$C29D: ??            .byte (no data)
$C29E: ??            .byte (no data)
$C29F: ??            .byte (no data)
$C2A0: ??            .byte (no data)
$C2A1: ??            .byte (no data)
$C2A2: ??            .byte (no data)
$C2A3: ??            .byte (no data)
$C2A4: ??            .byte (no data)
$C2A5: ??            .byte (no data)
$C2A6: ??            .byte (no data)
$C2A7: ??            .byte (no data)
$C2A8: ??            .byte (no data)
$C2A9: ??            .byte (no data)
$C2AA: ??            .byte (no data)
$C2AB: ??            .byte (no data)
$C2AC: ??            .byte (no data)
$C2AD: ??            .byte (no data)
$C2AE: ??            .byte (no data)
$C2AF: ??            .byte (no data)
$C2B0: ??            .byte (no data)
$C2B1: ??            .byte (no data)
$C2B2: ??            .byte (no data)
$C2B3: ??            .byte (no data)
$C2B4: ??            .byte (no data)
$C2B5: ??            .byte (no data)
$C2B6: ??            .byte (no data)
$C2B7: ??            .byte (no data)
$C2B8: ??            .byte (no data)
$C2B9: ??            .byte (no data)
$C2BA: ??            .byte (no data)
$C2BB: ??            .byte (no data)
$C2BC: ??            .byte (no data)
$C2BD: ??            .byte (no data)
$C2BE: ??            .byte (no data)
$C2BF: ??            .byte (no data)
$C2C0: ??            .byte (no data)
$C2C1: ??            .byte (no data)
$C2C2: ??            .byte (no data)
$C2C3: ??            .byte (no data)
$C2C4: ??            .byte (no data)
$C2C5: ??            .byte (no data)
$C2C6: ??            .byte (no data)
$C2C7: ??            .byte (no data)
$C2C8: ??            .byte (no data)
$C2C9: ??            .byte (no data)
$C2CA: ??            .byte (no data)
$C2CB: ??            .byte (no data)
$C2CC: ??            .byte (no data)
$C2CD: ??            .byte (no data)
$C2CE: ??            .byte (no data)
$C2CF: ??            .byte (no data)
$C2D0: ??            .byte (no data)
$C2D1: ??            .byte (no data)
$C2D2: ??            .byte (no data)
$C2D3: ??            .byte (no data)
$C2D4: ??            .byte (no data)
$C2D5: ??            .byte (no data)
$C2D6: ??            .byte (no data)
$C2D7: ??            .byte (no data)
$C2D8: ??            .byte (no data)
$C2D9: ??            .byte (no data)
$C2DA: ??            .byte (no data)
$C2DB: ??            .byte (no data)
$C2DC: ??            .byte (no data)
$C2DD: ??            .byte (no data)
$C2DE: ??            .byte (no data)
$C2DF: ??            .byte (no data)
$C2E0: ??            .byte (no data)
$C2E1: ??            .byte (no data)
$C2E2: ??            .byte (no data)
$C2E3: ??            .byte (no data)
$C2E4: ??            .byte (no data)
$C2E5: ??            .byte (no data)
$C2E6: ??            .byte (no data)
$C2E7: ??            .byte (no data)
$C2E8: ??            .byte (no data)
$C2E9: ??            .byte (no data)
$C2EA: ??            .byte (no data)
$C2EB: ??            .byte (no data)
$C2EC: ??            .byte (no data)
$C2ED: ??            .byte (no data)
$C2EE: ??            .byte (no data)
$C2EF: ??            .byte (no data)
$C2F0: ??            .byte (no data)
$C2F1: ??            .byte (no data)
$C2F2: ??            .byte (no data)
$C2F3: ??            .byte (no data)
$C2F4: ??            .byte (no data)
$C2F5: ??            .byte (no data)
$C2F6: ??            .byte (no data)
$C2F7: ??            .byte (no data)
$C2F8: ??            .byte (no data)
$C2F9: ??            .byte (no data)
$C2FA: ??            .byte (no data)
$C2FB: ??            .byte (no data)
$C2FC: ??            .byte (no data)
$C2FD: ??            .byte (no data)
$C2FE: ??            .byte (no data)
$C2FF: ??            .byte (no data)
$C300: ??            .byte (no data)
$C301: ??            .byte (no data)
$C302: ??            .byte (no data)
$C303: ??            .byte (no data)
$C304: ??            .byte (no data)
$C305: ??            .byte (no data)
$C306: ??            .byte (no data)
$C307: ??            .byte (no data)
$C308: ??            .byte (no data)
$C309: ??            .byte (no data)
$C30A: ??            .byte (no data)
$C30B: ??            .byte (no data)
$C30C: ??            .byte (no data)
$C30D: ??            .byte (no data)
$C30E: ??            .byte (no data)
$C30F: ??            .byte (no data)
$C310: ??            .byte (no data)
$C311: ??            .byte (no data)
$C312: ??            .byte (no data)
$C313: ??            .byte (no data)
$C314: ??            .byte (no data)
$C315: ??            .byte (no data)
$C316: ??            .byte (no data)
$C317: ??            .byte (no data)
$C318: ??            .byte (no data)
$C319: ??            .byte (no data)
$C31A: ??            .byte (no data)
$C31B: ??            .byte (no data)
$C31C: ??            .byte (no data)
$C31D: ??            .byte (no data)
$C31E: ??            .byte (no data)
$C31F: ??            .byte (no data)
$C320: ??            .byte (no data)
$C321: ??            .byte (no data)
$C322: ??            .byte (no data)
$C323: ??            .byte (no data)
$C324: ??            .byte (no data)
$C325: ??            .byte (no data)
$C326: ??            .byte (no data)
$C327: ??            .byte (no data)
$C328: ??            .byte (no data)
$C329: ??            .byte (no data)
$C32A: ??            .byte (no data)
$C32B: ??            .byte (no data)
$C32C: ??            .byte (no data)
$C32D: ??            .byte (no data)
$C32E: ??            .byte (no data)
$C32F: ??            .byte (no data)
$C330: ??            .byte (no data)
$C331: ??            .byte (no data)
$C332: ??            .byte (no data)
$C333: ??            .byte (no data)
$C334: ??            .byte (no data)
$C335: ??            .byte (no data)
$C336: ??            .byte (no data)
$C337: ??            .byte (no data)
$C338: ??            .byte (no data)
$C339: ??            .byte (no data)
$C33A: ??            .byte (no data)
$C33B: ??            .byte (no data)
$C33C: ??            .byte (no data)
$C33D: ??            .byte (no data)
$C33E: ??            .byte (no data)
$C33F: ??            .byte (no data)
$C340: ??            .byte (no data)
$C341: ??            .byte (no data)
$C342: ??            .byte (no data)
$C343: ??            .byte (no data)
$C344: ??            .byte (no data)
$C345: ??            .byte (no data)
$C346: ??            .byte (no data)
$C347: ??            .byte (no data)
$C348: ??            .byte (no data)
$C349: ??            .byte (no data)
$C34A: ??            .byte (no data)
$C34B: ??            .byte (no data)
$C34C: ??            .byte (no data)
$C34D: ??            .byte (no data)
$C34E: ??            .byte (no data)
$C34F: ??            .byte (no data)
$C350: ??            .byte (no data)
$C351: ??            .byte (no data)
$C352: ??            .byte (no data)
$C353: ??            .byte (no data)
$C354: ??            .byte (no data)
$C355: ??            .byte (no data)
$C356: ??            .byte (no data)
$C357: ??            .byte (no data)
$C358: ??            .byte (no data)
$C359: ??            .byte (no data)
$C35A: ??            .byte (no data)
$C35B: ??            .byte (no data)
$C35C: ??            .byte (no data)
$C35D: ??            .byte (no data)
$C35E: ??            .byte (no data)
$C35F: ??            .byte (no data)
$C360: ??            .byte (no data)
$C361: ??            .byte (no data)
$C362: ??            .byte (no data)
$C363: ??            .byte (no data)
$C364: ??            .byte (no data)
$C365: ??            .byte (no data)
$C366: ??            .byte (no data)
$C367: ??            .byte (no data)
$C368: ??            .byte (no data)
$C369: ??            .byte (no data)
$C36A: ??            .byte (no data)
$C36B: ??            .byte (no data)
$C36C: ??            .byte (no data)
$C36D: ??            .byte (no data)
$C36E: ??            .byte (no data)
$C36F: ??            .byte (no data)
$C370: ??            .byte (no data)
$C371: ??            .byte (no data)
$C372: ??            .byte (no data)
$C373: ??            .byte (no data)
$C374: ??            .byte (no data)
$C375: ??            .byte (no data)
$C376: ??            .byte (no data)
$C377: ??            .byte (no data)
$C378: ??            .byte (no data)
$C379: ??            .byte (no data)
$C37A: ??            .byte (no data)
$C37B: ??            .byte (no data)
$C37C: ??            .byte (no data)
$C37D: ??            .byte (no data)
$C37E: ??            .byte (no data)
$C37F: ??            .byte (no data)
$C380: ??            .byte (no data)
$C381: ??            .byte (no data)
$C382: ??            .byte (no data)
$C383: ??            .byte (no data)
$C384: ??            .byte (no data)
$C385: ??            .byte (no data)
$C386: ??            .byte (no data)
$C387: ??            .byte (no data)
$C388: ??            .byte (no data)
$C389: ??            .byte (no data)
$C38A: ??            .byte (no data)
$C38B: ??            .byte (no data)
$C38C: ??            .byte (no data)
$C38D: ??            .byte (no data)
$C38E: ??            .byte (no data)
$C38F: ??            .byte (no data)
$C390: ??            .byte (no data)
$C391: ??            .byte (no data)
$C392: ??            .byte (no data)
$C393: ??            .byte (no data)
$C394: ??            .byte (no data)
$C395: ??            .byte (no data)
$C396: ??            .byte (no data)
$C397: ??            .byte (no data)
$C398: ??            .byte (no data)
$C399: ??            .byte (no data)
$C39A: ??            .byte (no data)
$C39B: ??            .byte (no data)
$C39C: ??            .byte (no data)
$C39D: ??            .byte (no data)
$C39E: ??            .byte (no data)
$C39F: ??            .byte (no data)
$C3A0: ??            .byte (no data)
$C3A1: ??            .byte (no data)
$C3A2: ??            .byte (no data)
$C3A3: ??            .byte (no data)
$C3A4: ??            .byte (no data)
$C3A5: ??            .byte (no data)
$C3A6: ??            .byte (no data)
$C3A7: ??            .byte (no data)
$C3A8: ??            .byte (no data)
$C3A9: ??            .byte (no data)
$C3AA: ??            .byte (no data)
$C3AB: ??            .byte (no data)
$C3AC: ??            .byte (no data)
$C3AD: ??            .byte (no data)
$C3AE: ??            .byte (no data)
$C3AF: ??            .byte (no data)
$C3B0: ??            .byte (no data)
$C3B1: ??            .byte (no data)
$C3B2: ??            .byte (no data)
$C3B3: ??            .byte (no data)
$C3B4: ??            .byte (no data)
$C3B5: ??            .byte (no data)
$C3B6: ??            .byte (no data)
$C3B7: ??            .byte (no data)
$C3B8: ??            .byte (no data)
$C3B9: ??            .byte (no data)
$C3BA: ??            .byte (no data)
$C3BB: ??            .byte (no data)
$C3BC: ??            .byte (no data)
$C3BD: ??            .byte (no data)
$C3BE: ??            .byte (no data)
$C3BF: ??            .byte (no data)
$C3C0: ??            .byte (no data)
$C3C1: ??            .byte (no data)
$C3C2: ??            .byte (no data)
$C3C3: ??            .byte (no data)
$C3C4: ??            .byte (no data)
$C3C5: ??            .byte (no data)
$C3C6: ??            .byte (no data)
$C3C7: ??            .byte (no data)
$C3C8: ??            .byte (no data)
$C3C9: ??            .byte (no data)
$C3CA: ??            .byte (no data)
$C3CB: ??            .byte (no data)
$C3CC: ??            .byte (no data)
$C3CD: ??            .byte (no data)
$C3CE: ??            .byte (no data)
$C3CF: ??            .byte (no data)
$C3D0: ??            .byte (no data)
$C3D1: ??            .byte (no data)
$C3D2: ??            .byte (no data)
$C3D3: ??            .byte (no data)
$C3D4: ??            .byte (no data)
$C3D5: ??            .byte (no data)
$C3D6: ??            .byte (no data)
$C3D7: ??            .byte (no data)
$C3D8: ??            .byte (no data)
$C3D9: ??            .byte (no data)
$C3DA: ??            .byte (no data)
$C3DB: ??            .byte (no data)
$C3DC: ??            .byte (no data)
$C3DD: ??            .byte (no data)
$C3DE: ??            .byte (no data)
$C3DF: ??            .byte (no data)
$C3E0: ??            .byte (no data)
$C3E1: ??            .byte (no data)
$C3E2: ??            .byte (no data)
$C3E3: ??            .byte (no data)
$C3E4: ??            .byte (no data)
$C3E5: ??            .byte (no data)
$C3E6: ??            .byte (no data)
$C3E7: ??            .byte (no data)
$C3E8: ??            .byte (no data)
$C3E9: ??            .byte (no data)
$C3EA: ??            .byte (no data)
$C3EB: ??            .byte (no data)
$C3EC: ??            .byte (no data)
$C3ED: ??            .byte (no data)
$C3EE: ??            .byte (no data)
$C3EF: ??            .byte (no data)
$C3F0: ??            .byte (no data)
$C3F1: ??            .byte (no data)
$C3F2: ??            .byte (no data)
$C3F3: ??            .byte (no data)
$C3F4: ??            .byte (no data)
$C3F5: ??            .byte (no data)
$C3F6: ??            .byte (no data)
$C3F7: ??            .byte (no data)
$C3F8: ??            .byte (no data)
$C3F9: ??            .byte (no data)
$C3FA: ??            .byte (no data)
$C3FB: ??            .byte (no data)
$C3FC: ??            .byte (no data)
$C3FD: ??            .byte (no data)
$C3FE: ??            .byte (no data)
$C3FF: ??            .byte (no data)
$C400: ??            .byte (no data)
$C401: ??            .byte (no data)
$C402: ??            .byte (no data)
$C403: ??            .byte (no data)
$C404: ??            .byte (no data)
$C405: ??            .byte (no data)
$C406: ??            .byte (no data)
$C407: ??            .byte (no data)
$C408: ??            .byte (no data)
$C409: ??            .byte (no data)
$C40A: ??            .byte (no data)
$C40B: ??            .byte (no data)
$C40C: ??            .byte (no data)
$C40D: ??            .byte (no data)
$C40E: ??            .byte (no data)
$C40F: ??            .byte (no data)
$C410: ??            .byte (no data)
$C411: ??            .byte (no data)
$C412: ??            .byte (no data)
$C413: ??            .byte (no data)
$C414: ??            .byte (no data)
$C415: ??            .byte (no data)
$C416: ??            .byte (no data)
$C417: ??            .byte (no data)
$C418: ??            .byte (no data)
$C419: ??            .byte (no data)
$C41A: ??            .byte (no data)
$C41B: ??            .byte (no data)
$C41C: ??            .byte (no data)
$C41D: ??            .byte (no data)
$C41E: ??            .byte (no data)
$C41F: ??            .byte (no data)
$C420: ??            .byte (no data)
$C421: ??            .byte (no data)
$C422: ??            .byte (no data)
$C423: ??            .byte (no data)
$C424: ??            .byte (no data)
$C425: ??            .byte (no data)
$C426: ??            .byte (no data)
$C427: ??            .byte (no data)
$C428: ??            .byte (no data)
$C429: ??            .byte (no data)
$C42A: ??            .byte (no data)
$C42B: ??            .byte (no data)
$C42C: ??            .byte (no data)
$C42D: ??            .byte (no data)
$C42E: ??            .byte (no data)
$C42F: ??            .byte (no data)
$C430: ??            .byte (no data)
$C431: ??            .byte (no data)
$C432: ??            .byte (no data)
$C433: ??            .byte (no data)
$C434: ??            .byte (no data)
$C435: ??            .byte (no data)
$C436: ??            .byte (no data)
$C437: ??            .byte (no data)
$C438: ??            .byte (no data)
$C439: ??            .byte (no data)
$C43A: ??            .byte (no data)
$C43B: ??            .byte (no data)
$C43C: ??            .byte (no data)
$C43D: ??            .byte (no data)
$C43E: ??            .byte (no data)
$C43F: ??            .byte (no data)
$C440: ??            .byte (no data)
$C441: ??            .byte (no data)
$C442: ??            .byte (no data)
$C443: ??            .byte (no data)
$C444: ??            .byte (no data)
$C445: ??            .byte (no data)
$C446: ??            .byte (no data)
$C447: ??            .byte (no data)
$C448: ??            .byte (no data)
$C449: ??            .byte (no data)
$C44A: ??            .byte (no data)
$C44B: ??            .byte (no data)
$C44C: ??            .byte (no data)
$C44D: ??            .byte (no data)
$C44E: ??            .byte (no data)
$C44F: ??            .byte (no data)
$C450: ??            .byte (no data)
$C451: ??            .byte (no data)
$C452: ??            .byte (no data)
$C453: ??            .byte (no data)
$C454: ??            .byte (no data)
$C455: ??            .byte (no data)
$C456: ??            .byte (no data)
$C457: ??            .byte (no data)
$C458: ??            .byte (no data)
$C459: ??            .byte (no data)
$C45A: ??            .byte (no data)
$C45B: ??            .byte (no data)
$C45C: ??            .byte (no data)
$C45D: ??            .byte (no data)
$C45E: ??            .byte (no data)
$C45F: ??            .byte (no data)
$C460: ??            .byte (no data)
$C461: ??            .byte (no data)
$C462: ??            .byte (no data)
$C463: ??            .byte (no data)
$C464: ??            .byte (no data)
$C465: ??            .byte (no data)
$C466: ??            .byte (no data)
$C467: ??            .byte (no data)
$C468: ??            .byte (no data)
$C469: ??            .byte (no data)
$C46A: ??            .byte (no data)
$C46B: ??            .byte (no data)
$C46C: ??            .byte (no data)
$C46D: ??            .byte (no data)
$C46E: ??            .byte (no data)
$C46F: ??            .byte (no data)
$C470: ??            .byte (no data)
$C471: ??            .byte (no data)
$C472: ??            .byte (no data)
$C473: ??            .byte (no data)
$C474: ??            .byte (no data)
$C475: ??            .byte (no data)
$C476: ??            .byte (no data)
$C477: ??            .byte (no data)
$C478: ??            .byte (no data)
$C479: ??            .byte (no data)
$C47A: ??            .byte (no data)
$C47B: ??            .byte (no data)
$C47C: ??            .byte (no data)
$C47D: ??            .byte (no data)
$C47E: ??            .byte (no data)
$C47F: ??            .byte (no data)
$C480: ??            .byte (no data)
$C481: ??            .byte (no data)
$C482: ??            .byte (no data)
$C483: ??            .byte (no data)
$C484: ??            .byte (no data)
$C485: ??            .byte (no data)
$C486: ??            .byte (no data)
$C487: ??            .byte (no data)
$C488: ??            .byte (no data)
$C489: ??            .byte (no data)
$C48A: ??            .byte (no data)
$C48B: ??            .byte (no data)
$C48C: ??            .byte (no data)
$C48D: ??            .byte (no data)
$C48E: ??            .byte (no data)
$C48F: ??            .byte (no data)
$C490: ??            .byte (no data)
$C491: ??            .byte (no data)
$C492: ??            .byte (no data)
$C493: ??            .byte (no data)
$C494: ??            .byte (no data)
$C495: ??            .byte (no data)
$C496: ??            .byte (no data)
$C497: ??            .byte (no data)
$C498: ??            .byte (no data)
$C499: ??            .byte (no data)
$C49A: ??            .byte (no data)
$C49B: ??            .byte (no data)
$C49C: ??            .byte (no data)
$C49D: ??            .byte (no data)
$C49E: ??            .byte (no data)
$C49F: ??            .byte (no data)
$C4A0: ??            .byte (no data)
$C4A1: ??            .byte (no data)
$C4A2: ??            .byte (no data)
$C4A3: ??            .byte (no data)
$C4A4: ??            .byte (no data)
$C4A5: ??            .byte (no data)
$C4A6: ??            .byte (no data)
$C4A7: ??            .byte (no data)
$C4A8: ??            .byte (no data)
$C4A9: ??            .byte (no data)
$C4AA: ??            .byte (no data)
$C4AB: ??            .byte (no data)
$C4AC: ??            .byte (no data)
$C4AD: ??            .byte (no data)
$C4AE: ??            .byte (no data)
$C4AF: ??            .byte (no data)
$C4B0: ??            .byte (no data)
$C4B1: ??            .byte (no data)
$C4B2: ??            .byte (no data)
$C4B3: ??            .byte (no data)
$C4B4: ??            .byte (no data)
$C4B5: ??            .byte (no data)
$C4B6: ??            .byte (no data)
$C4B7: ??            .byte (no data)
$C4B8: ??            .byte (no data)
$C4B9: ??            .byte (no data)
$C4BA: ??            .byte (no data)
$C4BB: ??            .byte (no data)
$C4BC: ??            .byte (no data)
$C4BD: ??            .byte (no data)
$C4BE: ??            .byte (no data)
$C4BF: ??            .byte (no data)
$C4C0: ??            .byte (no data)
$C4C1: ??            .byte (no data)
$C4C2: ??            .byte (no data)
$C4C3: ??            .byte (no data)
$C4C4: ??            .byte (no data)
$C4C5: ??            .byte (no data)
$C4C6: ??            .byte (no data)
$C4C7: ??            .byte (no data)
$C4C8: ??            .byte (no data)
$C4C9: ??            .byte (no data)
$C4CA: ??            .byte (no data)
$C4CB: ??            .byte (no data)
$C4CC: ??            .byte (no data)
$C4CD: ??            .byte (no data)
$C4CE: ??            .byte (no data)
$C4CF: ??            .byte (no data)
$C4D0: ??            .byte (no data)
$C4D1: ??            .byte (no data)
$C4D2: ??            .byte (no data)
$C4D3: ??            .byte (no data)
$C4D4: ??            .byte (no data)
$C4D5: ??            .byte (no data)
$C4D6: ??            .byte (no data)
$C4D7: ??            .byte (no data)
$C4D8: ??            .byte (no data)
$C4D9: ??            .byte (no data)
$C4DA: ??            .byte (no data)
$C4DB: ??            .byte (no data)
$C4DC: ??            .byte (no data)
$C4DD: ??            .byte (no data)
$C4DE: ??            .byte (no data)
$C4DF: ??            .byte (no data)
$C4E0: ??            .byte (no data)
$C4E1: ??            .byte (no data)
$C4E2: ??            .byte (no data)
$C4E3: ??            .byte (no data)
$C4E4: ??            .byte (no data)
$C4E5: ??            .byte (no data)
$C4E6: ??            .byte (no data)
$C4E7: ??            .byte (no data)
$C4E8: ??            .byte (no data)
$C4E9: ??            .byte (no data)
$C4EA: ??            .byte (no data)
$C4EB: ??            .byte (no data)
$C4EC: ??            .byte (no data)
$C4ED: ??            .byte (no data)
$C4EE: ??            .byte (no data)
$C4EF: ??            .byte (no data)
$C4F0: ??            .byte (no data)
$C4F1: ??            .byte (no data)
$C4F2: ??            .byte (no data)
$C4F3: ??            .byte (no data)
$C4F4: ??            .byte (no data)
$C4F5: ??            .byte (no data)
$C4F6: ??            .byte (no data)
$C4F7: ??            .byte (no data)
$C4F8: ??            .byte (no data)
$C4F9: ??            .byte (no data)
$C4FA: ??            .byte (no data)
$C4FB: ??            .byte (no data)
$C4FC: ??            .byte (no data)
$C4FD: ??            .byte (no data)
$C4FE: ??            .byte (no data)
$C4FF: ??            .byte (no data)
$C500: ??            .byte (no data)
$C501: ??            .byte (no data)
$C502: ??            .byte (no data)
$C503: ??            .byte (no data)
$C504: ??            .byte (no data)
$C505: ??            .byte (no data)
$C506: ??            .byte (no data)
$C507: ??            .byte (no data)
$C508: ??            .byte (no data)
$C509: ??            .byte (no data)
$C50A: ??            .byte (no data)
$C50B: ??            .byte (no data)
$C50C: ??            .byte (no data)
$C50D: ??            .byte (no data)
$C50E: ??            .byte (no data)
$C50F: ??            .byte (no data)
$C510: ??            .byte (no data)
$C511: ??            .byte (no data)
$C512: ??            .byte (no data)
$C513: ??            .byte (no data)
$C514: ??            .byte (no data)
$C515: ??            .byte (no data)
$C516: ??            .byte (no data)
$C517: ??            .byte (no data)
$C518: ??            .byte (no data)
$C519: ??            .byte (no data)
$C51A: ??            .byte (no data)
$C51B: ??            .byte (no data)
$C51C: ??            .byte (no data)
$C51D: ??            .byte (no data)
$C51E: ??            .byte (no data)
$C51F: ??            .byte (no data)
$C520: ??            .byte (no data)
$C521: ??            .byte (no data)
$C522: ??            .byte (no data)
$C523: ??            .byte (no data)
$C524: ??            .byte (no data)
$C525: ??            .byte (no data)
$C526: ??            .byte (no data)
$C527: ??            .byte (no data)
$C528: ??            .byte (no data)
$C529: ??            .byte (no data)
$C52A: ??            .byte (no data)
$C52B: ??            .byte (no data)
$C52C: ??            .byte (no data)
$C52D: ??            .byte (no data)
$C52E: ??            .byte (no data)
$C52F: ??            .byte (no data)
$C530: ??            .byte (no data)
$C531: ??            .byte (no data)
$C532: ??            .byte (no data)
$C533: ??            .byte (no data)
$C534: ??            .byte (no data)
$C535: ??            .byte (no data)
$C536: ??            .byte (no data)
$C537: ??            .byte (no data)
$C538: ??            .byte (no data)
$C539: ??            .byte (no data)
$C53A: ??            .byte (no data)
$C53B: ??            .byte (no data)
$C53C: ??            .byte (no data)
$C53D: ??            .byte (no data)
$C53E: ??            .byte (no data)
$C53F: ??            .byte (no data)
$C540: ??            .byte (no data)
$C541: ??            .byte (no data)
$C542: ??            .byte (no data)
$C543: ??            .byte (no data)
$C544: ??            .byte (no data)
$C545: ??            .byte (no data)
$C546: ??            .byte (no data)
$C547: ??            .byte (no data)
$C548: ??            .byte (no data)
$C549: ??            .byte (no data)
$C54A: ??            .byte (no data)
$C54B: ??            .byte (no data)
$C54C: ??            .byte (no data)
$C54D: ??            .byte (no data)
$C54E: ??            .byte (no data)
$C54F: ??            .byte (no data)
$C550: ??            .byte (no data)
$C551: ??            .byte (no data)
$C552: ??            .byte (no data)
$C553: ??            .byte (no data)
$C554: ??            .byte (no data)
$C555: ??            .byte (no data)
$C556: ??            .byte (no data)
$C557: ??            .byte (no data)
$C558: ??            .byte (no data)
$C559: ??            .byte (no data)
$C55A: ??            .byte (no data)
$C55B: ??            .byte (no data)
$C55C: ??            .byte (no data)
$C55D: ??            .byte (no data)
$C55E: ??            .byte (no data)
$C55F: ??            .byte (no data)
$C560: ??            .byte (no data)
$C561: ??            .byte (no data)
$C562: ??            .byte (no data)
$C563: ??            .byte (no data)
$C564: ??            .byte (no data)
$C565: ??            .byte (no data)
$C566: ??            .byte (no data)
$C567: ??            .byte (no data)
$C568: ??            .byte (no data)
$C569: ??            .byte (no data)
$C56A: ??            .byte (no data)
$C56B: ??            .byte (no data)
$C56C: ??            .byte (no data)
$C56D: ??            .byte (no data)
$C56E: ??            .byte (no data)
$C56F: ??            .byte (no data)
$C570: ??            .byte (no data)
$C571: ??            .byte (no data)
$C572: ??            .byte (no data)
$C573: ??            .byte (no data)
$C574: ??            .byte (no data)
$C575: ??            .byte (no data)
$C576: ??            .byte (no data)
$C577: ??            .byte (no data)
$C578: ??            .byte (no data)
$C579: ??            .byte (no data)
$C57A: ??            .byte (no data)
$C57B: ??            .byte (no data)
$C57C: ??            .byte (no data)
$C57D: ??            .byte (no data)
$C57E: ??            .byte (no data)
$C57F: ??            .byte (no data)
$C580: ??            .byte (no data)
$C581: ??            .byte (no data)
$C582: ??            .byte (no data)
$C583: ??            .byte (no data)
$C584: ??            .byte (no data)
$C585: ??            .byte (no data)
$C586: ??            .byte (no data)
$C587: ??            .byte (no data)
$C588: ??            .byte (no data)
$C589: ??            .byte (no data)
$C58A: ??            .byte (no data)
$C58B: ??            .byte (no data)
$C58C: ??            .byte (no data)
$C58D: ??            .byte (no data)
$C58E: ??            .byte (no data)
$C58F: ??            .byte (no data)
$C590: ??            .byte (no data)
$C591: ??            .byte (no data)
$C592: ??            .byte (no data)
$C593: ??            .byte (no data)
$C594: ??            .byte (no data)
$C595: ??            .byte (no data)
$C596: ??            .byte (no data)
$C597: ??            .byte (no data)
$C598: ??            .byte (no data)
$C599: ??            .byte (no data)
$C59A: ??            .byte (no data)
$C59B: ??            .byte (no data)
$C59C: ??            .byte (no data)
$C59D: ??            .byte (no data)
$C59E: ??            .byte (no data)
$C59F: ??            .byte (no data)
$C5A0: ??            .byte (no data)
$C5A1: ??            .byte (no data)
$C5A2: ??            .byte (no data)
$C5A3: ??            .byte (no data)
$C5A4: ??            .byte (no data)
$C5A5: ??            .byte (no data)
$C5A6: ??            .byte (no data)
$C5A7: ??            .byte (no data)
$C5A8: ??            .byte (no data)
$C5A9: ??            .byte (no data)
$C5AA: ??            .byte (no data)
$C5AB: ??            .byte (no data)
$C5AC: ??            .byte (no data)
$C5AD: ??            .byte (no data)
$C5AE: ??            .byte (no data)
$C5AF: ??            .byte (no data)
$C5B0: ??            .byte (no data)
$C5B1: ??            .byte (no data)
$C5B2: ??            .byte (no data)
$C5B3: ??            .byte (no data)
$C5B4: ??            .byte (no data)
$C5B5: ??            .byte (no data)
$C5B6: ??            .byte (no data)
$C5B7: ??            .byte (no data)
$C5B8: ??            .byte (no data)
$C5B9: ??            .byte (no data)
$C5BA: ??            .byte (no data)
$C5BB: ??            .byte (no data)
$C5BC: ??            .byte (no data)
$C5BD: ??            .byte (no data)
$C5BE: ??            .byte (no data)
$C5BF: ??            .byte (no data)
$C5C0: ??            .byte (no data)
$C5C1: ??            .byte (no data)
$C5C2: ??            .byte (no data)
$C5C3: ??            .byte (no data)
$C5C4: ??            .byte (no data)
$C5C5: ??            .byte (no data)
$C5C6: ??            .byte (no data)
$C5C7: ??            .byte (no data)
$C5C8: ??            .byte (no data)
$C5C9: ??            .byte (no data)
$C5CA: ??            .byte (no data)
$C5CB: ??            .byte (no data)
$C5CC: ??            .byte (no data)
$C5CD: ??            .byte (no data)
$C5CE: ??            .byte (no data)
$C5CF: ??            .byte (no data)
$C5D0: ??            .byte (no data)
$C5D1: ??            .byte (no data)
$C5D2: ??            .byte (no data)
$C5D3: ??            .byte (no data)
$C5D4: ??            .byte (no data)
$C5D5: ??            .byte (no data)
$C5D6: ??            .byte (no data)
$C5D7: ??            .byte (no data)
$C5D8: ??            .byte (no data)
$C5D9: ??            .byte (no data)
$C5DA: ??            .byte (no data)
$C5DB: ??            .byte (no data)
$C5DC: ??            .byte (no data)
$C5DD: ??            .byte (no data)
$C5DE: ??            .byte (no data)
$C5DF: ??            .byte (no data)
$C5E0: ??            .byte (no data)
$C5E1: ??            .byte (no data)
$C5E2: ??            .byte (no data)
$C5E3: ??            .byte (no data)
$C5E4: ??            .byte (no data)
$C5E5: ??            .byte (no data)
$C5E6: ??            .byte (no data)
$C5E7: ??            .byte (no data)
$C5E8: ??            .byte (no data)
$C5E9: ??            .byte (no data)
$C5EA: ??            .byte (no data)
$C5EB: ??            .byte (no data)
$C5EC: ??            .byte (no data)
$C5ED: ??            .byte (no data)
$C5EE: ??            .byte (no data)
$C5EF: ??            .byte (no data)
$C5F0: ??            .byte (no data)
$C5F1: ??            .byte (no data)
$C5F2: ??            .byte (no data)
$C5F3: ??            .byte (no data)
$C5F4: ??            .byte (no data)
$C5F5: ??            .byte (no data)
$C5F6: ??            .byte (no data)
$C5F7: ??            .byte (no data)
$C5F8: ??            .byte (no data)
$C5F9: ??            .byte (no data)
$C5FA: ??            .byte (no data)
$C5FB: ??            .byte (no data)
$C5FC: ??            .byte (no data)
$C5FD: ??            .byte (no data)
$C5FE: ??            .byte (no data)
$C5FF: ??            .byte (no data)
$C600: ??            .byte (no data)
$C601: ??            .byte (no data)
$C602: ??            .byte (no data)
$C603: ??            .byte (no data)
$C604: ??            .byte (no data)
$C605: ??            .byte (no data)
$C606: ??            .byte (no data)
$C607: ??            .byte (no data)
$C608: ??            .byte (no data)
$C609: ??            .byte (no data)
$C60A: ??            .byte (no data)
$C60B: ??            .byte (no data)
$C60C: ??            .byte (no data)
$C60D: ??            .byte (no data)
$C60E: ??            .byte (no data)
$C60F: ??            .byte (no data)
$C610: ??            .byte (no data)
$C611: ??            .byte (no data)
$C612: ??            .byte (no data)
$C613: ??            .byte (no data)
$C614: ??            .byte (no data)
$C615: ??            .byte (no data)
$C616: ??            .byte (no data)
$C617: ??            .byte (no data)
$C618: ??            .byte (no data)
$C619: ??            .byte (no data)
$C61A: ??            .byte (no data)
$C61B: ??            .byte (no data)
$C61C: ??            .byte (no data)
$C61D: ??            .byte (no data)
$C61E: ??            .byte (no data)
$C61F: ??            .byte (no data)
$C620: ??            .byte (no data)
$C621: ??            .byte (no data)
$C622: ??            .byte (no data)
$C623: ??            .byte (no data)
$C624: ??            .byte (no data)
$C625: ??            .byte (no data)
$C626: ??            .byte (no data)
$C627: ??            .byte (no data)
$C628: ??            .byte (no data)
$C629: ??            .byte (no data)
$C62A: ??            .byte (no data)
$C62B: ??            .byte (no data)
$C62C: ??            .byte (no data)
$C62D: ??            .byte (no data)
$C62E: ??            .byte (no data)
$C62F: ??            .byte (no data)
$C630: ??            .byte (no data)
$C631: ??            .byte (no data)
$C632: ??            .byte (no data)
$C633: ??            .byte (no data)
$C634: ??            .byte (no data)
$C635: ??            .byte (no data)
$C636: ??            .byte (no data)
$C637: ??            .byte (no data)
$C638: ??            .byte (no data)
$C639: ??            .byte (no data)
$C63A: ??            .byte (no data)
$C63B: ??            .byte (no data)
$C63C: ??            .byte (no data)
$C63D: ??            .byte (no data)
$C63E: ??            .byte (no data)
$C63F: ??            .byte (no data)
$C640: ??            .byte (no data)
$C641: ??            .byte (no data)
$C642: ??            .byte (no data)
$C643: ??            .byte (no data)
$C644: ??            .byte (no data)
$C645: ??            .byte (no data)
$C646: ??            .byte (no data)
$C647: ??            .byte (no data)
$C648: ??            .byte (no data)
$C649: ??            .byte (no data)
$C64A: ??            .byte (no data)
$C64B: ??            .byte (no data)
$C64C: ??            .byte (no data)
$C64D: ??            .byte (no data)
$C64E: ??            .byte (no data)
$C64F: ??            .byte (no data)
$C650: ??            .byte (no data)
$C651: ??            .byte (no data)
$C652: ??            .byte (no data)
$C653: ??            .byte (no data)
$C654: ??            .byte (no data)
$C655: ??            .byte (no data)
$C656: ??            .byte (no data)
$C657: ??            .byte (no data)
$C658: ??            .byte (no data)
$C659: ??            .byte (no data)
$C65A: ??            .byte (no data)
$C65B: ??            .byte (no data)
$C65C: ??            .byte (no data)
$C65D: ??            .byte (no data)
$C65E: ??            .byte (no data)
$C65F: ??            .byte (no data)
$C660: ??            .byte (no data)
$C661: ??            .byte (no data)
$C662: ??            .byte (no data)
$C663: ??            .byte (no data)
$C664: ??            .byte (no data)
$C665: ??            .byte (no data)
$C666: ??            .byte (no data)
$C667: ??            .byte (no data)
$C668: ??            .byte (no data)
$C669: ??            .byte (no data)
$C66A: ??            .byte (no data)
$C66B: ??            .byte (no data)
$C66C: ??            .byte (no data)
$C66D: ??            .byte (no data)
$C66E: ??            .byte (no data)
$C66F: ??            .byte (no data)
$C670: ??            .byte (no data)
$C671: ??            .byte (no data)
$C672: ??            .byte (no data)
$C673: ??            .byte (no data)
$C674: ??            .byte (no data)
$C675: ??            .byte (no data)
$C676: ??            .byte (no data)
$C677: ??            .byte (no data)
$C678: ??            .byte (no data)
$C679: ??            .byte (no data)
$C67A: ??            .byte (no data)
$C67B: ??            .byte (no data)
$C67C: ??            .byte (no data)
$C67D: ??            .byte (no data)
$C67E: ??            .byte (no data)
$C67F: ??            .byte (no data)
$C680: ??            .byte (no data)
$C681: ??            .byte (no data)
$C682: ??            .byte (no data)
$C683: ??            .byte (no data)
$C684: ??            .byte (no data)
$C685: ??            .byte (no data)
$C686: ??            .byte (no data)
$C687: ??            .byte (no data)
$C688: ??            .byte (no data)
$C689: ??            .byte (no data)
$C68A: ??            .byte (no data)
$C68B: ??            .byte (no data)
$C68C: ??            .byte (no data)
$C68D: ??            .byte (no data)
$C68E: ??            .byte (no data)
$C68F: ??            .byte (no data)
$C690: ??            .byte (no data)
$C691: ??            .byte (no data)
$C692: ??            .byte (no data)
$C693: ??            .byte (no data)
$C694: ??            .byte (no data)
$C695: ??            .byte (no data)
$C696: ??            .byte (no data)
$C697: ??            .byte (no data)
$C698: ??            .byte (no data)
$C699: ??            .byte (no data)
$C69A: ??            .byte (no data)
$C69B: ??            .byte (no data)
$C69C: ??            .byte (no data)
$C69D: ??            .byte (no data)
$C69E: ??            .byte (no data)
$C69F: ??            .byte (no data)
$C6A0: ??            .byte (no data)
$C6A1: ??            .byte (no data)
$C6A2: ??            .byte (no data)
$C6A3: ??            .byte (no data)
$C6A4: ??            .byte (no data)
$C6A5: ??            .byte (no data)
$C6A6: ??            .byte (no data)
$C6A7: ??            .byte (no data)
$C6A8: ??            .byte (no data)
$C6A9: ??            .byte (no data)
$C6AA: ??            .byte (no data)
$C6AB: ??            .byte (no data)
$C6AC: ??            .byte (no data)
$C6AD: ??            .byte (no data)
$C6AE: ??            .byte (no data)
$C6AF: ??            .byte (no data)
$C6B0: ??            .byte (no data)
$C6B1: ??            .byte (no data)
$C6B2: ??            .byte (no data)
$C6B3: ??            .byte (no data)
$C6B4: ??            .byte (no data)
$C6B5: ??            .byte (no data)
$C6B6: ??            .byte (no data)
$C6B7: ??            .byte (no data)
$C6B8: ??            .byte (no data)
$C6B9: ??            .byte (no data)
$C6BA: ??            .byte (no data)
$C6BB: ??            .byte (no data)
$C6BC: ??            .byte (no data)
$C6BD: ??            .byte (no data)
$C6BE: ??            .byte (no data)
$C6BF: ??            .byte (no data)
$C6C0: ??            .byte (no data)
$C6C1: ??            .byte (no data)
$C6C2: ??            .byte (no data)
$C6C3: ??            .byte (no data)
$C6C4: ??            .byte (no data)
$C6C5: ??            .byte (no data)
$C6C6: ??            .byte (no data)
$C6C7: ??            .byte (no data)
$C6C8: ??            .byte (no data)
$C6C9: ??            .byte (no data)
$C6CA: ??            .byte (no data)
$C6CB: ??            .byte (no data)
$C6CC: ??            .byte (no data)
$C6CD: ??            .byte (no data)
$C6CE: ??            .byte (no data)
$C6CF: ??            .byte (no data)
$C6D0: ??            .byte (no data)
$C6D1: ??            .byte (no data)
$C6D2: ??            .byte (no data)
$C6D3: ??            .byte (no data)
$C6D4: ??            .byte (no data)
$C6D5: ??            .byte (no data)
$C6D6: ??            .byte (no data)
$C6D7: ??            .byte (no data)
$C6D8: ??            .byte (no data)
$C6D9: ??            .byte (no data)
$C6DA: ??            .byte (no data)
$C6DB: ??            .byte (no data)
$C6DC: ??            .byte (no data)
$C6DD: ??            .byte (no data)
$C6DE: ??            .byte (no data)
$C6DF: ??            .byte (no data)
$C6E0: ??            .byte (no data)
$C6E1: ??            .byte (no data)
$C6E2: ??            .byte (no data)
$C6E3: ??            .byte (no data)
$C6E4: ??            .byte (no data)
$C6E5: ??            .byte (no data)
$C6E6: ??            .byte (no data)
$C6E7: ??            .byte (no data)
$C6E8: ??            .byte (no data)
$C6E9: ??            .byte (no data)
$C6EA: ??            .byte (no data)
$C6EB: ??            .byte (no data)
$C6EC: ??            .byte (no data)
$C6ED: ??            .byte (no data)
$C6EE: ??            .byte (no data)
$C6EF: ??            .byte (no data)
$C6F0: ??            .byte (no data)
$C6F1: ??            .byte (no data)
$C6F2: ??            .byte (no data)
$C6F3: ??            .byte (no data)
$C6F4: ??            .byte (no data)
$C6F5: ??            .byte (no data)
$C6F6: ??            .byte (no data)
$C6F7: ??            .byte (no data)
$C6F8: ??            .byte (no data)
$C6F9: ??            .byte (no data)
$C6FA: ??            .byte (no data)
$C6FB: ??            .byte (no data)
$C6FC: ??            .byte (no data)
$C6FD: ??            .byte (no data)
$C6FE: ??            .byte (no data)
$C6FF: ??            .byte (no data)
$C700: ??            .byte (no data)
$C701: ??            .byte (no data)
$C702: ??            .byte (no data)
$C703: ??            .byte (no data)
$C704: ??            .byte (no data)
$C705: ??            .byte (no data)
$C706: ??            .byte (no data)
$C707: ??            .byte (no data)
$C708: ??            .byte (no data)
$C709: ??            .byte (no data)
$C70A: ??            .byte (no data)
$C70B: ??            .byte (no data)
$C70C: ??            .byte (no data)
$C70D: ??            .byte (no data)
$C70E: ??            .byte (no data)
$C70F: ??            .byte (no data)
$C710: ??            .byte (no data)
$C711: ??            .byte (no data)
$C712: ??            .byte (no data)
$C713: ??            .byte (no data)
$C714: ??            .byte (no data)
$C715: ??            .byte (no data)
$C716: ??            .byte (no data)
$C717: ??            .byte (no data)
$C718: ??            .byte (no data)
$C719: ??            .byte (no data)
$C71A: ??            .byte (no data)
$C71B: ??            .byte (no data)
$C71C: ??            .byte (no data)
$C71D: ??            .byte (no data)
$C71E: ??            .byte (no data)
$C71F: ??            .byte (no data)
$C720: ??            .byte (no data)
$C721: ??            .byte (no data)
$C722: ??            .byte (no data)
$C723: ??            .byte (no data)
$C724: ??            .byte (no data)
$C725: ??            .byte (no data)
$C726: ??            .byte (no data)
$C727: ??            .byte (no data)
$C728: ??            .byte (no data)
$C729: ??            .byte (no data)
$C72A: ??            .byte (no data)
$C72B: ??            .byte (no data)
$C72C: ??            .byte (no data)
$C72D: ??            .byte (no data)
$C72E: ??            .byte (no data)
$C72F: ??            .byte (no data)
$C730: ??            .byte (no data)
$C731: ??            .byte (no data)
$C732: ??            .byte (no data)
$C733: ??            .byte (no data)
$C734: ??            .byte (no data)
$C735: ??            .byte (no data)
$C736: ??            .byte (no data)
$C737: ??            .byte (no data)
$C738: ??            .byte (no data)
$C739: ??            .byte (no data)
$C73A: ??            .byte (no data)
$C73B: ??            .byte (no data)
$C73C: ??            .byte (no data)
$C73D: ??            .byte (no data)
$C73E: ??            .byte (no data)
$C73F: ??            .byte (no data)
$C740: ??            .byte (no data)
$C741: ??            .byte (no data)
$C742: ??            .byte (no data)
$C743: ??            .byte (no data)
$C744: ??            .byte (no data)
$C745: ??            .byte (no data)
$C746: ??            .byte (no data)
$C747: ??            .byte (no data)
$C748: ??            .byte (no data)
$C749: ??            .byte (no data)
$C74A: ??            .byte (no data)
$C74B: ??            .byte (no data)
$C74C: ??            .byte (no data)
$C74D: ??            .byte (no data)
$C74E: ??            .byte (no data)
$C74F: ??            .byte (no data)
$C750: ??            .byte (no data)
$C751: ??            .byte (no data)
$C752: ??            .byte (no data)
$C753: ??            .byte (no data)
$C754: ??            .byte (no data)
$C755: ??            .byte (no data)
$C756: ??            .byte (no data)
$C757: ??            .byte (no data)
$C758: ??            .byte (no data)
$C759: ??            .byte (no data)
$C75A: ??            .byte (no data)
$C75B: ??            .byte (no data)
$C75C: ??            .byte (no data)
$C75D: ??            .byte (no data)
$C75E: ??            .byte (no data)
$C75F: ??            .byte (no data)
$C760: ??            .byte (no data)
$C761: ??            .byte (no data)
$C762: ??            .byte (no data)
$C763: ??            .byte (no data)
$C764: ??            .byte (no data)
$C765: ??            .byte (no data)
$C766: ??            .byte (no data)
$C767: ??            .byte (no data)
$C768: ??            .byte (no data)
$C769: ??            .byte (no data)
$C76A: ??            .byte (no data)
$C76B: ??            .byte (no data)
$C76C: ??            .byte (no data)
$C76D: ??            .byte (no data)
$C76E: ??            .byte (no data)
$C76F: ??            .byte (no data)
$C770: ??            .byte (no data)
$C771: ??            .byte (no data)
$C772: ??            .byte (no data)
$C773: ??            .byte (no data)
$C774: ??            .byte (no data)
$C775: ??            .byte (no data)
$C776: ??            .byte (no data)
$C777: ??            .byte (no data)
$C778: ??            .byte (no data)
$C779: ??            .byte (no data)
$C77A: ??            .byte (no data)
$C77B: ??            .byte (no data)
$C77C: ??            .byte (no data)
$C77D: ??            .byte (no data)
$C77E: ??            .byte (no data)
$C77F: ??            .byte (no data)
$C780: ??            .byte (no data)
$C781: ??            .byte (no data)
$C782: ??            .byte (no data)
$C783: ??            .byte (no data)
$C784: ??            .byte (no data)
$C785: ??            .byte (no data)
$C786: ??            .byte (no data)
$C787: ??            .byte (no data)
$C788: ??            .byte (no data)
$C789: ??            .byte (no data)
$C78A: ??            .byte (no data)
$C78B: ??            .byte (no data)
$C78C: ??            .byte (no data)
$C78D: ??            .byte (no data)
$C78E: ??            .byte (no data)
$C78F: ??            .byte (no data)
$C790: ??            .byte (no data)
$C791: ??            .byte (no data)
$C792: ??            .byte (no data)
$C793: ??            .byte (no data)
$C794: ??            .byte (no data)
$C795: ??            .byte (no data)
$C796: ??            .byte (no data)
$C797: ??            .byte (no data)
$C798: ??            .byte (no data)
$C799: ??            .byte (no data)
$C79A: ??            .byte (no data)
$C79B: ??            .byte (no data)
$C79C: ??            .byte (no data)
$C79D: ??            .byte (no data)
$C79E: ??            .byte (no data)
$C79F: ??            .byte (no data)
$C7A0: ??            .byte (no data)
$C7A1: ??            .byte (no data)
$C7A2: ??            .byte (no data)
$C7A3: ??            .byte (no data)
$C7A4: ??            .byte (no data)
$C7A5: ??            .byte (no data)
$C7A6: ??            .byte (no data)
$C7A7: ??            .byte (no data)
$C7A8: ??            .byte (no data)
$C7A9: ??            .byte (no data)
$C7AA: ??            .byte (no data)
$C7AB: ??            .byte (no data)
$C7AC: ??            .byte (no data)
$C7AD: ??            .byte (no data)
$C7AE: ??            .byte (no data)
$C7AF: ??            .byte (no data)
$C7B0: ??            .byte (no data)
$C7B1: ??            .byte (no data)
$C7B2: ??            .byte (no data)
$C7B3: ??            .byte (no data)
$C7B4: ??            .byte (no data)
$C7B5: ??            .byte (no data)
$C7B6: ??            .byte (no data)
$C7B7: ??            .byte (no data)
$C7B8: ??            .byte (no data)
$C7B9: ??            .byte (no data)
$C7BA: ??            .byte (no data)
$C7BB: ??            .byte (no data)
$C7BC: ??            .byte (no data)
$C7BD: ??            .byte (no data)
$C7BE: ??            .byte (no data)
$C7BF: ??            .byte (no data)
$C7C0: ??            .byte (no data)
$C7C1: ??            .byte (no data)
$C7C2: ??            .byte (no data)
$C7C3: ??            .byte (no data)
$C7C4: ??            .byte (no data)
$C7C5: ??            .byte (no data)
$C7C6: ??            .byte (no data)
$C7C7: ??            .byte (no data)
$C7C8: ??            .byte (no data)
$C7C9: ??            .byte (no data)
$C7CA: ??            .byte (no data)
$C7CB: ??            .byte (no data)
$C7CC: ??            .byte (no data)
$C7CD: ??            .byte (no data)
$C7CE: ??            .byte (no data)
$C7CF: ??            .byte (no data)
$C7D0: ??            .byte (no data)
$C7D1: ??            .byte (no data)
$C7D2: ??            .byte (no data)
$C7D3: ??            .byte (no data)
$C7D4: ??            .byte (no data)
$C7D5: ??            .byte (no data)
$C7D6: ??            .byte (no data)
$C7D7: ??            .byte (no data)
$C7D8: ??            .byte (no data)
$C7D9: ??            .byte (no data)
$C7DA: ??            .byte (no data)
$C7DB: ??            .byte (no data)
$C7DC: ??            .byte (no data)
$C7DD: ??            .byte (no data)
$C7DE: ??            .byte (no data)
$C7DF: ??            .byte (no data)
$C7E0: ??            .byte (no data)
$C7E1: ??            .byte (no data)
$C7E2: ??            .byte (no data)
$C7E3: ??            .byte (no data)
$C7E4: ??            .byte (no data)
$C7E5: ??            .byte (no data)
$C7E6: ??            .byte (no data)
$C7E7: ??            .byte (no data)
$C7E8: ??            .byte (no data)
$C7E9: ??            .byte (no data)
$C7EA: ??            .byte (no data)
$C7EB: ??            .byte (no data)
$C7EC: ??            .byte (no data)
$C7ED: ??            .byte (no data)
$C7EE: ??            .byte (no data)
$C7EF: ??            .byte (no data)
$C7F0: ??            .byte (no data)
$C7F1: ??            .byte (no data)
$C7F2: ??            .byte (no data)
$C7F3: ??            .byte (no data)
$C7F4: ??            .byte (no data)
$C7F5: ??            .byte (no data)
$C7F6: ??            .byte (no data)
$C7F7: ??            .byte (no data)
$C7F8: ??            .byte (no data)
$C7F9: ??            .byte (no data)
$C7FA: ??            .byte (no data)
$C7FB: ??            .byte (no data)
$C7FC: ??            .byte (no data)
$C7FD: ??            .byte (no data)
$C7FE: ??            .byte (no data)
$C7FF: ??            .byte (no data)
$C800: ??            .byte (no data)
$C801: ??            .byte (no data)
$C802: ??            .byte (no data)
$C803: ??            .byte (no data)
$C804: ??            .byte (no data)
$C805: ??            .byte (no data)
$C806: ??            .byte (no data)
$C807: ??            .byte (no data)
$C808: ??            .byte (no data)
$C809: ??            .byte (no data)
$C80A: ??            .byte (no data)
$C80B: ??            .byte (no data)
$C80C: ??            .byte (no data)
$C80D: ??            .byte (no data)
$C80E: ??            .byte (no data)
$C80F: ??            .byte (no data)
$C810: ??            .byte (no data)
$C811: ??            .byte (no data)
$C812: ??            .byte (no data)
$C813: ??            .byte (no data)
$C814: ??            .byte (no data)
$C815: ??            .byte (no data)
$C816: ??            .byte (no data)
$C817: ??            .byte (no data)
$C818: ??            .byte (no data)
$C819: ??            .byte (no data)
$C81A: ??            .byte (no data)
$C81B: ??            .byte (no data)
$C81C: ??            .byte (no data)
$C81D: ??            .byte (no data)
$C81E: ??            .byte (no data)
$C81F: ??            .byte (no data)
$C820: ??            .byte (no data)
$C821: ??            .byte (no data)
$C822: ??            .byte (no data)
$C823: ??            .byte (no data)
$C824: ??            .byte (no data)
$C825: ??            .byte (no data)
$C826: ??            .byte (no data)
$C827: ??            .byte (no data)
$C828: ??            .byte (no data)
$C829: ??            .byte (no data)
$C82A: ??            .byte (no data)
$C82B: ??            .byte (no data)
$C82C: ??            .byte (no data)
$C82D: ??            .byte (no data)
$C82E: ??            .byte (no data)
$C82F: ??            .byte (no data)
$C830: ??            .byte (no data)
$C831: ??            .byte (no data)
$C832: ??            .byte (no data)
$C833: ??            .byte (no data)
$C834: ??            .byte (no data)
$C835: ??            .byte (no data)
$C836: ??            .byte (no data)
$C837: ??            .byte (no data)
$C838: ??            .byte (no data)
$C839: ??            .byte (no data)
$C83A: ??            .byte (no data)
$C83B: ??            .byte (no data)
$C83C: ??            .byte (no data)
$C83D: ??            .byte (no data)
$C83E: ??            .byte (no data)
$C83F: ??            .byte (no data)
$C840: ??            .byte (no data)
$C841: ??            .byte (no data)
$C842: ??            .byte (no data)
$C843: ??            .byte (no data)
$C844: ??            .byte (no data)
$C845: ??            .byte (no data)
$C846: ??            .byte (no data)
$C847: ??            .byte (no data)
$C848: ??            .byte (no data)
$C849: ??            .byte (no data)
$C84A: ??            .byte (no data)
$C84B: ??            .byte (no data)
$C84C: ??            .byte (no data)
$C84D: ??            .byte (no data)
$C84E: ??            .byte (no data)
$C84F: ??            .byte (no data)
$C850: ??            .byte (no data)
$C851: ??            .byte (no data)
$C852: ??            .byte (no data)
$C853: ??            .byte (no data)
$C854: ??            .byte (no data)
$C855: ??            .byte (no data)
$C856: ??            .byte (no data)
$C857: ??            .byte (no data)
$C858: ??            .byte (no data)
$C859: ??            .byte (no data)
$C85A: ??            .byte (no data)
$C85B: ??            .byte (no data)
$C85C: ??            .byte (no data)
$C85D: ??            .byte (no data)
$C85E: ??            .byte (no data)
$C85F: ??            .byte (no data)
$C860: ??            .byte (no data)
$C861: ??            .byte (no data)
$C862: ??            .byte (no data)
$C863: ??            .byte (no data)
$C864: ??            .byte (no data)
$C865: ??            .byte (no data)
$C866: ??            .byte (no data)
$C867: ??            .byte (no data)
$C868: ??            .byte (no data)
$C869: ??            .byte (no data)
$C86A: ??            .byte (no data)
$C86B: ??            .byte (no data)
$C86C: ??            .byte (no data)
$C86D: ??            .byte (no data)
$C86E: ??            .byte (no data)
$C86F: ??            .byte (no data)
$C870: ??            .byte (no data)
$C871: ??            .byte (no data)
$C872: ??            .byte (no data)
$C873: ??            .byte (no data)
$C874: ??            .byte (no data)
$C875: ??            .byte (no data)
$C876: ??            .byte (no data)
$C877: ??            .byte (no data)
$C878: ??            .byte (no data)
$C879: ??            .byte (no data)
$C87A: ??            .byte (no data)
$C87B: ??            .byte (no data)
$C87C: ??            .byte (no data)
$C87D: ??            .byte (no data)
$C87E: ??            .byte (no data)
$C87F: ??            .byte (no data)
$C880: ??            .byte (no data)
$C881: ??            .byte (no data)
$C882: ??            .byte (no data)
$C883: ??            .byte (no data)
$C884: ??            .byte (no data)
$C885: ??            .byte (no data)
$C886: ??            .byte (no data)
$C887: ??            .byte (no data)
$C888: ??            .byte (no data)
$C889: ??            .byte (no data)
$C88A: ??            .byte (no data)
$C88B: ??            .byte (no data)
$C88C: ??            .byte (no data)
$C88D: ??            .byte (no data)
$C88E: ??            .byte (no data)
$C88F: ??            .byte (no data)
$C890: ??            .byte (no data)
$C891: ??            .byte (no data)
$C892: ??            .byte (no data)
$C893: ??            .byte (no data)
$C894: ??            .byte (no data)
$C895: ??            .byte (no data)
$C896: ??            .byte (no data)
$C897: ??            .byte (no data)
$C898: ??            .byte (no data)
$C899: ??            .byte (no data)
$C89A: ??            .byte (no data)
$C89B: ??            .byte (no data)
$C89C: ??            .byte (no data)
$C89D: ??            .byte (no data)
$C89E: ??            .byte (no data)
$C89F: ??            .byte (no data)
$C8A0: ??            .byte (no data)
$C8A1: ??            .byte (no data)
$C8A2: ??            .byte (no data)
$C8A3: ??            .byte (no data)
$C8A4: ??            .byte (no data)
$C8A5: ??            .byte (no data)
$C8A6: ??            .byte (no data)
$C8A7: ??            .byte (no data)
$C8A8: ??            .byte (no data)
$C8A9: ??            .byte (no data)
$C8AA: ??            .byte (no data)
$C8AB: ??            .byte (no data)
$C8AC: ??            .byte (no data)
$C8AD: ??            .byte (no data)
$C8AE: ??            .byte (no data)
$C8AF: ??            .byte (no data)
$C8B0: ??            .byte (no data)
$C8B1: ??            .byte (no data)
$C8B2: ??            .byte (no data)
$C8B3: ??            .byte (no data)
$C8B4: ??            .byte (no data)
$C8B5: ??            .byte (no data)
$C8B6: ??            .byte (no data)
$C8B7: ??            .byte (no data)
$C8B8: ??            .byte (no data)
$C8B9: ??            .byte (no data)
$C8BA: ??            .byte (no data)
$C8BB: ??            .byte (no data)
$C8BC: ??            .byte (no data)
$C8BD: ??            .byte (no data)
$C8BE: ??            .byte (no data)
$C8BF: ??            .byte (no data)
$C8C0: ??            .byte (no data)
$C8C1: ??            .byte (no data)
$C8C2: ??            .byte (no data)
$C8C3: ??            .byte (no data)
$C8C4: ??            .byte (no data)
$C8C5: ??            .byte (no data)
$C8C6: ??            .byte (no data)
$C8C7: ??            .byte (no data)
$C8C8: ??            .byte (no data)
$C8C9: ??            .byte (no data)
$C8CA: ??            .byte (no data)
$C8CB: ??            .byte (no data)
$C8CC: ??            .byte (no data)
$C8CD: ??            .byte (no data)
$C8CE: ??            .byte (no data)
$C8CF: ??            .byte (no data)
$C8D0: ??            .byte (no data)
$C8D1: ??            .byte (no data)
$C8D2: ??            .byte (no data)
$C8D3: ??            .byte (no data)
$C8D4: ??            .byte (no data)
$C8D5: ??            .byte (no data)
$C8D6: ??            .byte (no data)
$C8D7: ??            .byte (no data)
$C8D8: ??            .byte (no data)
$C8D9: ??            .byte (no data)
$C8DA: ??            .byte (no data)
$C8DB: ??            .byte (no data)
$C8DC: ??            .byte (no data)
$C8DD: ??            .byte (no data)
$C8DE: ??            .byte (no data)
$C8DF: ??            .byte (no data)
$C8E0: ??            .byte (no data)
$C8E1: ??            .byte (no data)
$C8E2: ??            .byte (no data)
$C8E3: ??            .byte (no data)
$C8E4: ??            .byte (no data)
$C8E5: ??            .byte (no data)
$C8E6: ??            .byte (no data)
$C8E7: ??            .byte (no data)
$C8E8: ??            .byte (no data)
$C8E9: ??            .byte (no data)
$C8EA: ??            .byte (no data)
$C8EB: ??            .byte (no data)
$C8EC: ??            .byte (no data)
$C8ED: ??            .byte (no data)
$C8EE: ??            .byte (no data)
$C8EF: ??            .byte (no data)
$C8F0: ??            .byte (no data)
$C8F1: ??            .byte (no data)
$C8F2: ??            .byte (no data)
$C8F3: ??            .byte (no data)
$C8F4: ??            .byte (no data)
$C8F5: ??            .byte (no data)
$C8F6: ??            .byte (no data)
$C8F7: ??            .byte (no data)
$C8F8: ??            .byte (no data)
$C8F9: ??            .byte (no data)
$C8FA: ??            .byte (no data)
$C8FB: ??            .byte (no data)
$C8FC: ??            .byte (no data)
$C8FD: ??            .byte (no data)
$C8FE: ??            .byte (no data)
$C8FF: ??            .byte (no data)
$C900: ??            .byte (no data)
$C901: ??            .byte (no data)
$C902: ??            .byte (no data)
$C903: ??            .byte (no data)
$C904: ??            .byte (no data)
$C905: ??            .byte (no data)
$C906: ??            .byte (no data)
$C907: ??            .byte (no data)
$C908: ??            .byte (no data)
$C909: ??            .byte (no data)
$C90A: ??            .byte (no data)
$C90B: ??            .byte (no data)
$C90C: ??            .byte (no data)
$C90D: ??            .byte (no data)
$C90E: ??            .byte (no data)
$C90F: ??            .byte (no data)
$C910: ??            .byte (no data)
$C911: ??            .byte (no data)
$C912: ??            .byte (no data)
$C913: ??            .byte (no data)
$C914: ??            .byte (no data)
$C915: ??            .byte (no data)
$C916: ??            .byte (no data)
$C917: ??            .byte (no data)
$C918: ??            .byte (no data)
$C919: ??            .byte (no data)
$C91A: ??            .byte (no data)
$C91B: ??            .byte (no data)
$C91C: ??            .byte (no data)
$C91D: ??            .byte (no data)
$C91E: ??            .byte (no data)
$C91F: ??            .byte (no data)
$C920: ??            .byte (no data)
$C921: ??            .byte (no data)
$C922: ??            .byte (no data)
$C923: ??            .byte (no data)
$C924: ??            .byte (no data)
$C925: ??            .byte (no data)
$C926: ??            .byte (no data)
$C927: ??            .byte (no data)
$C928: ??            .byte (no data)
$C929: ??            .byte (no data)
$C92A: ??            .byte (no data)
$C92B: ??            .byte (no data)
$C92C: ??            .byte (no data)
$C92D: ??            .byte (no data)
$C92E: ??            .byte (no data)
$C92F: ??            .byte (no data)
$C930: ??            .byte (no data)
$C931: ??            .byte (no data)
$C932: ??            .byte (no data)
$C933: ??            .byte (no data)
$C934: ??            .byte (no data)
$C935: ??            .byte (no data)
$C936: ??            .byte (no data)
$C937: ??            .byte (no data)
$C938: ??            .byte (no data)
$C939: ??            .byte (no data)
$C93A: ??            .byte (no data)
$C93B: ??            .byte (no data)
$C93C: ??            .byte (no data)
$C93D: ??            .byte (no data)
$C93E: ??            .byte (no data)
$C93F: ??            .byte (no data)
$C940: ??            .byte (no data)
$C941: ??            .byte (no data)
$C942: ??            .byte (no data)
$C943: ??            .byte (no data)
$C944: ??            .byte (no data)
$C945: ??            .byte (no data)
$C946: ??            .byte (no data)
$C947: ??            .byte (no data)
$C948: ??            .byte (no data)
$C949: ??            .byte (no data)
$C94A: ??            .byte (no data)
$C94B: ??            .byte (no data)
$C94C: ??            .byte (no data)
$C94D: ??            .byte (no data)
$C94E: ??            .byte (no data)
$C94F: ??            .byte (no data)
$C950: ??            .byte (no data)
$C951: ??            .byte (no data)
$C952: ??            .byte (no data)
$C953: ??            .byte (no data)
$C954: ??            .byte (no data)
$C955: ??            .byte (no data)
$C956: ??            .byte (no data)
$C957: ??            .byte (no data)
$C958: ??            .byte (no data)
$C959: ??            .byte (no data)
$C95A: ??            .byte (no data)
$C95B: ??            .byte (no data)
$C95C: ??            .byte (no data)
$C95D: ??            .byte (no data)
$C95E: ??            .byte (no data)
$C95F: ??            .byte (no data)
$C960: ??            .byte (no data)
$C961: ??            .byte (no data)
$C962: ??            .byte (no data)
$C963: ??            .byte (no data)
$C964: ??            .byte (no data)
$C965: ??            .byte (no data)
$C966: ??            .byte (no data)
$C967: ??            .byte (no data)
$C968: ??            .byte (no data)
$C969: ??            .byte (no data)
$C96A: ??            .byte (no data)
$C96B: ??            .byte (no data)
$C96C: ??            .byte (no data)
$C96D: ??            .byte (no data)
$C96E: ??            .byte (no data)
$C96F: ??            .byte (no data)
$C970: ??            .byte (no data)
$C971: ??            .byte (no data)
$C972: ??            .byte (no data)
$C973: ??            .byte (no data)
$C974: ??            .byte (no data)
$C975: ??            .byte (no data)
$C976: ??            .byte (no data)
$C977: ??            .byte (no data)
$C978: ??            .byte (no data)
$C979: ??            .byte (no data)
$C97A: ??            .byte (no data)
$C97B: ??            .byte (no data)
$C97C: ??            .byte (no data)
$C97D: ??            .byte (no data)
$C97E: ??            .byte (no data)
$C97F: ??            .byte (no data)
$C980: ??            .byte (no data)
$C981: ??            .byte (no data)
$C982: ??            .byte (no data)
$C983: ??            .byte (no data)
$C984: ??            .byte (no data)
$C985: ??            .byte (no data)
$C986: ??            .byte (no data)
$C987: ??            .byte (no data)
$C988: ??            .byte (no data)
$C989: ??            .byte (no data)
$C98A: ??            .byte (no data)
$C98B: ??            .byte (no data)
$C98C: ??            .byte (no data)
$C98D: ??            .byte (no data)
$C98E: ??            .byte (no data)
$C98F: ??            .byte (no data)
$C990: ??            .byte (no data)
$C991: ??            .byte (no data)
$C992: ??            .byte (no data)
$C993: ??            .byte (no data)
$C994: ??            .byte (no data)
$C995: ??            .byte (no data)
$C996: ??            .byte (no data)
$C997: ??            .byte (no data)
$C998: ??            .byte (no data)
$C999: ??            .byte (no data)
$C99A: ??            .byte (no data)
$C99B: ??            .byte (no data)
$C99C: ??            .byte (no data)
$C99D: ??            .byte (no data)
$C99E: ??            .byte (no data)
$C99F: ??            .byte (no data)
$C9A0: ??            .byte (no data)
$C9A1: ??            .byte (no data)
$C9A2: ??            .byte (no data)
$C9A3: ??            .byte (no data)
$C9A4: ??            .byte (no data)
$C9A5: ??            .byte (no data)
$C9A6: ??            .byte (no data)
$C9A7: ??            .byte (no data)
$C9A8: ??            .byte (no data)
$C9A9: ??            .byte (no data)
$C9AA: ??            .byte (no data)
$C9AB: ??            .byte (no data)
$C9AC: ??            .byte (no data)
$C9AD: ??            .byte (no data)
$C9AE: ??            .byte (no data)
$C9AF: ??            .byte (no data)
$C9B0: ??            .byte (no data)
$C9B1: ??            .byte (no data)
$C9B2: ??            .byte (no data)
$C9B3: ??            .byte (no data)
$C9B4: ??            .byte (no data)
$C9B5: ??            .byte (no data)
$C9B6: ??            .byte (no data)
$C9B7: ??            .byte (no data)
$C9B8: ??            .byte (no data)
$C9B9: ??            .byte (no data)
$C9BA: ??            .byte (no data)
$C9BB: ??            .byte (no data)
$C9BC: ??            .byte (no data)
$C9BD: ??            .byte (no data)
$C9BE: ??            .byte (no data)
$C9BF: ??            .byte (no data)
$C9C0: ??            .byte (no data)
$C9C1: ??            .byte (no data)
$C9C2: ??            .byte (no data)
$C9C3: ??            .byte (no data)
$C9C4: ??            .byte (no data)
$C9C5: ??            .byte (no data)
$C9C6: ??            .byte (no data)
$C9C7: ??            .byte (no data)
$C9C8: ??            .byte (no data)
$C9C9: ??            .byte (no data)
$C9CA: ??            .byte (no data)
$C9CB: ??            .byte (no data)
$C9CC: ??            .byte (no data)
$C9CD: ??            .byte (no data)
$C9CE: ??            .byte (no data)
$C9CF: ??            .byte (no data)
$C9D0: ??            .byte (no data)
$C9D1: ??            .byte (no data)
$C9D2: ??            .byte (no data)
$C9D3: ??            .byte (no data)
$C9D4: ??            .byte (no data)
$C9D5: ??            .byte (no data)
$C9D6: ??            .byte (no data)
$C9D7: ??            .byte (no data)
$C9D8: ??            .byte (no data)
$C9D9: ??            .byte (no data)
$C9DA: ??            .byte (no data)
$C9DB: ??            .byte (no data)
$C9DC: ??            .byte (no data)
$C9DD: ??            .byte (no data)
$C9DE: ??            .byte (no data)
$C9DF: ??            .byte (no data)
$C9E0: ??            .byte (no data)
$C9E1: ??            .byte (no data)
$C9E2: ??            .byte (no data)
$C9E3: ??            .byte (no data)
$C9E4: ??            .byte (no data)
$C9E5: ??            .byte (no data)
$C9E6: ??            .byte (no data)
$C9E7: ??            .byte (no data)
$C9E8: ??            .byte (no data)
$C9E9: ??            .byte (no data)
$C9EA: ??            .byte (no data)
$C9EB: ??            .byte (no data)
$C9EC: ??            .byte (no data)
$C9ED: ??            .byte (no data)
$C9EE: ??            .byte (no data)
$C9EF: ??            .byte (no data)
$C9F0: ??            .byte (no data)
$C9F1: ??            .byte (no data)
$C9F2: ??            .byte (no data)
$C9F3: ??            .byte (no data)
$C9F4: ??            .byte (no data)
$C9F5: ??            .byte (no data)
$C9F6: ??            .byte (no data)
$C9F7: ??            .byte (no data)
$C9F8: ??            .byte (no data)
$C9F9: ??            .byte (no data)
$C9FA: ??            .byte (no data)
$C9FB: ??            .byte (no data)
$C9FC: ??            .byte (no data)
$C9FD: ??            .byte (no data)
$C9FE: ??            .byte (no data)
$C9FF: ??            .byte (no data)
$CA00: ??            .byte (no data)
$CA01: ??            .byte (no data)
$CA02: ??            .byte (no data)
$CA03: ??            .byte (no data)
$CA04: ??            .byte (no data)
$CA05: ??            .byte (no data)
$CA06: ??            .byte (no data)
$CA07: ??            .byte (no data)
$CA08: ??            .byte (no data)
$CA09: ??            .byte (no data)
$CA0A: ??            .byte (no data)
$CA0B: ??            .byte (no data)
$CA0C: ??            .byte (no data)
$CA0D: ??            .byte (no data)
$CA0E: ??            .byte (no data)
$CA0F: ??            .byte (no data)
$CA10: ??            .byte (no data)
$CA11: ??            .byte (no data)
$CA12: ??            .byte (no data)
$CA13: ??            .byte (no data)
$CA14: ??            .byte (no data)
$CA15: ??            .byte (no data)
$CA16: ??            .byte (no data)
$CA17: ??            .byte (no data)
$CA18: ??            .byte (no data)
$CA19: ??            .byte (no data)
$CA1A: ??            .byte (no data)
$CA1B: ??            .byte (no data)
$CA1C: ??            .byte (no data)
$CA1D: ??            .byte (no data)
$CA1E: ??            .byte (no data)
$CA1F: ??            .byte (no data)
$CA20: ??            .byte (no data)
$CA21: ??            .byte (no data)
$CA22: ??            .byte (no data)
$CA23: ??            .byte (no data)
$CA24: ??            .byte (no data)
$CA25: ??            .byte (no data)
$CA26: ??            .byte (no data)
$CA27: ??            .byte (no data)
$CA28: ??            .byte (no data)
$CA29: ??            .byte (no data)
$CA2A: ??            .byte (no data)
$CA2B: ??            .byte (no data)
$CA2C: ??            .byte (no data)
$CA2D: ??            .byte (no data)
$CA2E: ??            .byte (no data)
$CA2F: ??            .byte (no data)
$CA30: ??            .byte (no data)
$CA31: ??            .byte (no data)
$CA32: ??            .byte (no data)
$CA33: ??            .byte (no data)
$CA34: ??            .byte (no data)
$CA35: ??            .byte (no data)
$CA36: ??            .byte (no data)
$CA37: ??            .byte (no data)
$CA38: ??            .byte (no data)
$CA39: ??            .byte (no data)
$CA3A: ??            .byte (no data)
$CA3B: ??            .byte (no data)
$CA3C: ??            .byte (no data)
$CA3D: ??            .byte (no data)
$CA3E: ??            .byte (no data)
$CA3F: ??            .byte (no data)
$CA40: ??            .byte (no data)
$CA41: ??            .byte (no data)
$CA42: ??            .byte (no data)
$CA43: ??            .byte (no data)
$CA44: ??            .byte (no data)
$CA45: ??            .byte (no data)
$CA46: ??            .byte (no data)
$CA47: ??            .byte (no data)
$CA48: ??            .byte (no data)
$CA49: ??            .byte (no data)
$CA4A: ??            .byte (no data)
$CA4B: ??            .byte (no data)
$CA4C: ??            .byte (no data)
$CA4D: ??            .byte (no data)
$CA4E: ??            .byte (no data)
$CA4F: ??            .byte (no data)
$CA50: ??            .byte (no data)
$CA51: ??            .byte (no data)
$CA52: ??            .byte (no data)
$CA53: ??            .byte (no data)
$CA54: ??            .byte (no data)
$CA55: ??            .byte (no data)
$CA56: ??            .byte (no data)
$CA57: ??            .byte (no data)
$CA58: ??            .byte (no data)
$CA59: ??            .byte (no data)
$CA5A: ??            .byte (no data)
$CA5B: ??            .byte (no data)
$CA5C: ??            .byte (no data)
$CA5D: ??            .byte (no data)
$CA5E: ??            .byte (no data)
$CA5F: ??            .byte (no data)
$CA60: ??            .byte (no data)
$CA61: ??            .byte (no data)
$CA62: ??            .byte (no data)
$CA63: ??            .byte (no data)
$CA64: ??            .byte (no data)
$CA65: ??            .byte (no data)
$CA66: ??            .byte (no data)
$CA67: ??            .byte (no data)
$CA68: ??            .byte (no data)
$CA69: ??            .byte (no data)
$CA6A: ??            .byte (no data)
$CA6B: ??            .byte (no data)
$CA6C: ??            .byte (no data)
$CA6D: ??            .byte (no data)
$CA6E: ??            .byte (no data)
$CA6F: ??            .byte (no data)
$CA70: ??            .byte (no data)
$CA71: ??            .byte (no data)
$CA72: ??            .byte (no data)
$CA73: ??            .byte (no data)
$CA74: ??            .byte (no data)
$CA75: ??            .byte (no data)
$CA76: ??            .byte (no data)
$CA77: ??            .byte (no data)
$CA78: ??            .byte (no data)
$CA79: ??            .byte (no data)
$CA7A: ??            .byte (no data)
$CA7B: ??            .byte (no data)
$CA7C: ??            .byte (no data)
$CA7D: ??            .byte (no data)
$CA7E: ??            .byte (no data)
$CA7F: ??            .byte (no data)
$CA80: ??            .byte (no data)
$CA81: ??            .byte (no data)
$CA82: ??            .byte (no data)
$CA83: ??            .byte (no data)
$CA84: ??            .byte (no data)
$CA85: ??            .byte (no data)
$CA86: ??            .byte (no data)
$CA87: ??            .byte (no data)
$CA88: ??            .byte (no data)
$CA89: ??            .byte (no data)
$CA8A: ??            .byte (no data)
$CA8B: ??            .byte (no data)
$CA8C: ??            .byte (no data)
$CA8D: ??            .byte (no data)
$CA8E: ??            .byte (no data)
$CA8F: ??            .byte (no data)
$CA90: ??            .byte (no data)
$CA91: ??            .byte (no data)
$CA92: ??            .byte (no data)
$CA93: ??            .byte (no data)
$CA94: ??            .byte (no data)
$CA95: ??            .byte (no data)
$CA96: ??            .byte (no data)
$CA97: ??            .byte (no data)
$CA98: ??            .byte (no data)
$CA99: ??            .byte (no data)
$CA9A: ??            .byte (no data)
$CA9B: ??            .byte (no data)
$CA9C: ??            .byte (no data)
$CA9D: ??            .byte (no data)
$CA9E: ??            .byte (no data)
$CA9F: ??            .byte (no data)
$CAA0: ??            .byte (no data)
$CAA1: ??            .byte (no data)
$CAA2: ??            .byte (no data)
$CAA3: ??            .byte (no data)
$CAA4: ??            .byte (no data)
$CAA5: ??            .byte (no data)
$CAA6: ??            .byte (no data)
$CAA7: ??            .byte (no data)
$CAA8: ??            .byte (no data)
$CAA9: ??            .byte (no data)
$CAAA: ??            .byte (no data)
$CAAB: ??            .byte (no data)
$CAAC: ??            .byte (no data)
$CAAD: ??            .byte (no data)
$CAAE: ??            .byte (no data)
$CAAF: ??            .byte (no data)
$CAB0: ??            .byte (no data)
$CAB1: ??            .byte (no data)
$CAB2: ??            .byte (no data)
$CAB3: ??            .byte (no data)
$CAB4: ??            .byte (no data)
$CAB5: ??            .byte (no data)
$CAB6: ??            .byte (no data)
$CAB7: ??            .byte (no data)
$CAB8: ??            .byte (no data)
$CAB9: ??            .byte (no data)
$CABA: ??            .byte (no data)
$CABB: ??            .byte (no data)
$CABC: ??            .byte (no data)
$CABD: ??            .byte (no data)
$CABE: ??            .byte (no data)
$CABF: ??            .byte (no data)
$CAC0: ??            .byte (no data)
$CAC1: ??            .byte (no data)
$CAC2: ??            .byte (no data)
$CAC3: ??            .byte (no data)
$CAC4: ??            .byte (no data)
$CAC5: ??            .byte (no data)
$CAC6: ??            .byte (no data)
$CAC7: ??            .byte (no data)
$CAC8: ??            .byte (no data)
$CAC9: ??            .byte (no data)
$CACA: ??            .byte (no data)
$CACB: ??            .byte (no data)
$CACC: ??            .byte (no data)
$CACD: ??            .byte (no data)
$CACE: ??            .byte (no data)
$CACF: ??            .byte (no data)
$CAD0: ??            .byte (no data)
$CAD1: ??            .byte (no data)
$CAD2: ??            .byte (no data)
$CAD3: ??            .byte (no data)
$CAD4: ??            .byte (no data)
$CAD5: ??            .byte (no data)
$CAD6: ??            .byte (no data)
$CAD7: ??            .byte (no data)
$CAD8: ??            .byte (no data)
$CAD9: ??            .byte (no data)
$CADA: ??            .byte (no data)
$CADB: ??            .byte (no data)
$CADC: ??            .byte (no data)
$CADD: ??            .byte (no data)
$CADE: ??            .byte (no data)
$CADF: ??            .byte (no data)
$CAE0: ??            .byte (no data)
$CAE1: ??            .byte (no data)
$CAE2: ??            .byte (no data)
$CAE3: ??            .byte (no data)
$CAE4: ??            .byte (no data)
$CAE5: ??            .byte (no data)
$CAE6: ??            .byte (no data)
$CAE7: ??            .byte (no data)
$CAE8: ??            .byte (no data)
$CAE9: ??            .byte (no data)
$CAEA: ??            .byte (no data)
$CAEB: ??            .byte (no data)
$CAEC: ??            .byte (no data)
$CAED: ??            .byte (no data)
$CAEE: ??            .byte (no data)
$CAEF: ??            .byte (no data)
$CAF0: ??            .byte (no data)
$CAF1: ??            .byte (no data)
$CAF2: ??            .byte (no data)
$CAF3: ??            .byte (no data)
$CAF4: ??            .byte (no data)
$CAF5: ??            .byte (no data)
$CAF6: ??            .byte (no data)
$CAF7: ??            .byte (no data)
$CAF8: ??            .byte (no data)
$CAF9: ??            .byte (no data)
$CAFA: ??            .byte (no data)
$CAFB: ??            .byte (no data)
$CAFC: ??            .byte (no data)
$CAFD: ??            .byte (no data)
$CAFE: ??            .byte (no data)
$CAFF: ??            .byte (no data)
$CB00: ??            .byte (no data)
$CB01: ??            .byte (no data)
$CB02: ??            .byte (no data)
$CB03: ??            .byte (no data)
$CB04: ??            .byte (no data)
$CB05: ??            .byte (no data)
$CB06: ??            .byte (no data)
$CB07: ??            .byte (no data)
$CB08: ??            .byte (no data)
$CB09: ??            .byte (no data)
$CB0A: ??            .byte (no data)
$CB0B: ??            .byte (no data)
$CB0C: ??            .byte (no data)
$CB0D: ??            .byte (no data)
$CB0E: ??            .byte (no data)
$CB0F: ??            .byte (no data)
$CB10: ??            .byte (no data)
$CB11: ??            .byte (no data)
$CB12: ??            .byte (no data)
$CB13: ??            .byte (no data)
$CB14: ??            .byte (no data)
$CB15: ??            .byte (no data)
$CB16: ??            .byte (no data)
$CB17: ??            .byte (no data)
$CB18: ??            .byte (no data)
$CB19: ??            .byte (no data)
$CB1A: ??            .byte (no data)
$CB1B: ??            .byte (no data)
$CB1C: ??            .byte (no data)
$CB1D: ??            .byte (no data)
$CB1E: ??            .byte (no data)
$CB1F: ??            .byte (no data)
$CB20: ??            .byte (no data)
$CB21: ??            .byte (no data)
$CB22: ??            .byte (no data)
$CB23: ??            .byte (no data)
$CB24: ??            .byte (no data)
$CB25: ??            .byte (no data)
$CB26: ??            .byte (no data)
$CB27: ??            .byte (no data)
$CB28: ??            .byte (no data)
$CB29: ??            .byte (no data)
$CB2A: ??            .byte (no data)
$CB2B: ??            .byte (no data)
$CB2C: ??            .byte (no data)
$CB2D: ??            .byte (no data)
$CB2E: ??            .byte (no data)
$CB2F: ??            .byte (no data)
$CB30: ??            .byte (no data)
$CB31: ??            .byte (no data)
$CB32: ??            .byte (no data)
$CB33: ??            .byte (no data)
$CB34: ??            .byte (no data)
$CB35: ??            .byte (no data)
$CB36: ??            .byte (no data)
$CB37: ??            .byte (no data)
$CB38: ??            .byte (no data)
$CB39: ??            .byte (no data)
$CB3A: ??            .byte (no data)
$CB3B: ??            .byte (no data)
$CB3C: ??            .byte (no data)
$CB3D: ??            .byte (no data)
$CB3E: ??            .byte (no data)
$CB3F: ??            .byte (no data)
$CB40: ??            .byte (no data)
$CB41: ??            .byte (no data)
$CB42: ??            .byte (no data)
$CB43: ??            .byte (no data)
$CB44: ??            .byte (no data)
$CB45: ??            .byte (no data)
$CB46: ??            .byte (no data)
$CB47: ??            .byte (no data)
$CB48: ??            .byte (no data)
$CB49: ??            .byte (no data)
$CB4A: ??            .byte (no data)
$CB4B: ??            .byte (no data)
$CB4C: ??            .byte (no data)
$CB4D: ??            .byte (no data)
$CB4E: ??            .byte (no data)
$CB4F: ??            .byte (no data)
$CB50: ??            .byte (no data)
$CB51: ??            .byte (no data)
$CB52: ??            .byte (no data)
$CB53: ??            .byte (no data)
$CB54: ??            .byte (no data)
$CB55: ??            .byte (no data)
$CB56: ??            .byte (no data)
$CB57: ??            .byte (no data)
$CB58: ??            .byte (no data)
$CB59: ??            .byte (no data)
$CB5A: ??            .byte (no data)
$CB5B: ??            .byte (no data)
$CB5C: ??            .byte (no data)
$CB5D: ??            .byte (no data)
$CB5E: ??            .byte (no data)
$CB5F: ??            .byte (no data)
$CB60: ??            .byte (no data)
$CB61: ??            .byte (no data)
$CB62: ??            .byte (no data)
$CB63: ??            .byte (no data)
$CB64: ??            .byte (no data)
$CB65: ??            .byte (no data)
$CB66: ??            .byte (no data)
$CB67: ??            .byte (no data)
$CB68: ??            .byte (no data)
$CB69: ??            .byte (no data)
$CB6A: ??            .byte (no data)
$CB6B: ??            .byte (no data)
$CB6C: ??            .byte (no data)
$CB6D: ??            .byte (no data)
$CB6E: ??            .byte (no data)
$CB6F: ??            .byte (no data)
$CB70: ??            .byte (no data)
$CB71: ??            .byte (no data)
$CB72: ??            .byte (no data)
$CB73: ??            .byte (no data)
$CB74: ??            .byte (no data)
$CB75: ??            .byte (no data)
$CB76: ??            .byte (no data)
$CB77: ??            .byte (no data)
$CB78: ??            .byte (no data)
$CB79: ??            .byte (no data)
$CB7A: ??            .byte (no data)
$CB7B: ??            .byte (no data)
$CB7C: ??            .byte (no data)
$CB7D: ??            .byte (no data)
$CB7E: ??            .byte (no data)
$CB7F: ??            .byte (no data)
$CB80: ??            .byte (no data)
$CB81: ??            .byte (no data)
$CB82: ??            .byte (no data)
$CB83: ??            .byte (no data)
$CB84: ??            .byte (no data)
$CB85: ??            .byte (no data)
$CB86: ??            .byte (no data)
$CB87: ??            .byte (no data)
$CB88: ??            .byte (no data)
$CB89: ??            .byte (no data)
$CB8A: ??            .byte (no data)
$CB8B: ??            .byte (no data)
$CB8C: ??            .byte (no data)
$CB8D: ??            .byte (no data)
$CB8E: ??            .byte (no data)
$CB8F: ??            .byte (no data)
$CB90: ??            .byte (no data)
$CB91: ??            .byte (no data)
$CB92: ??            .byte (no data)
$CB93: ??            .byte (no data)
$CB94: ??            .byte (no data)
$CB95: ??            .byte (no data)
$CB96: ??            .byte (no data)
$CB97: ??            .byte (no data)
$CB98: ??            .byte (no data)
$CB99: ??            .byte (no data)
$CB9A: ??            .byte (no data)
$CB9B: ??            .byte (no data)
$CB9C: ??            .byte (no data)
$CB9D: ??            .byte (no data)
$CB9E: ??            .byte (no data)
$CB9F: ??            .byte (no data)
$CBA0: ??            .byte (no data)
$CBA1: ??            .byte (no data)
$CBA2: ??            .byte (no data)
$CBA3: ??            .byte (no data)
$CBA4: ??            .byte (no data)
$CBA5: ??            .byte (no data)
$CBA6: ??            .byte (no data)
$CBA7: ??            .byte (no data)
$CBA8: ??            .byte (no data)
$CBA9: ??            .byte (no data)
$CBAA: ??            .byte (no data)
$CBAB: ??            .byte (no data)
$CBAC: ??            .byte (no data)
$CBAD: ??            .byte (no data)
$CBAE: ??            .byte (no data)
$CBAF: ??            .byte (no data)
$CBB0: ??            .byte (no data)
$CBB1: ??            .byte (no data)
$CBB2: ??            .byte (no data)
$CBB3: ??            .byte (no data)
$CBB4: ??            .byte (no data)
$CBB5: ??            .byte (no data)
$CBB6: ??            .byte (no data)
$CBB7: ??            .byte (no data)
$CBB8: ??            .byte (no data)
$CBB9: ??            .byte (no data)
$CBBA: ??            .byte (no data)
$CBBB: ??            .byte (no data)
$CBBC: ??            .byte (no data)
$CBBD: ??            .byte (no data)
$CBBE: ??            .byte (no data)
$CBBF: ??            .byte (no data)
$CBC0: ??            .byte (no data)
$CBC1: ??            .byte (no data)
$CBC2: ??            .byte (no data)
$CBC3: ??            .byte (no data)
$CBC4: ??            .byte (no data)
$CBC5: ??            .byte (no data)
$CBC6: ??            .byte (no data)
$CBC7: ??            .byte (no data)
$CBC8: ??            .byte (no data)
$CBC9: ??            .byte (no data)
$CBCA: ??            .byte (no data)
$CBCB: ??            .byte (no data)
$CBCC: ??            .byte (no data)
$CBCD: ??            .byte (no data)
$CBCE: ??            .byte (no data)
$CBCF: ??            .byte (no data)
$CBD0: ??            .byte (no data)
$CBD1: ??            .byte (no data)
$CBD2: ??            .byte (no data)
$CBD3: ??            .byte (no data)
$CBD4: ??            .byte (no data)
$CBD5: ??            .byte (no data)
$CBD6: ??            .byte (no data)
$CBD7: ??            .byte (no data)
$CBD8: ??            .byte (no data)
$CBD9: ??            .byte (no data)
$CBDA: ??            .byte (no data)
$CBDB: ??            .byte (no data)
$CBDC: ??            .byte (no data)
$CBDD: ??            .byte (no data)
$CBDE: ??            .byte (no data)
$CBDF: ??            .byte (no data)
$CBE0: ??            .byte (no data)
$CBE1: ??            .byte (no data)
$CBE2: ??            .byte (no data)
$CBE3: ??            .byte (no data)
$CBE4: ??            .byte (no data)
$CBE5: ??            .byte (no data)
$CBE6: ??            .byte (no data)
$CBE7: ??            .byte (no data)
$CBE8: ??            .byte (no data)
$CBE9: ??            .byte (no data)
$CBEA: ??            .byte (no data)
$CBEB: ??            .byte (no data)
$CBEC: ??            .byte (no data)
$CBED: ??            .byte (no data)
$CBEE: ??            .byte (no data)
$CBEF: ??            .byte (no data)
$CBF0: ??            .byte (no data)
$CBF1: ??            .byte (no data)
$CBF2: ??            .byte (no data)
$CBF3: ??            .byte (no data)
$CBF4: ??            .byte (no data)
$CBF5: ??            .byte (no data)
$CBF6: ??            .byte (no data)
$CBF7: ??            .byte (no data)
$CBF8: ??            .byte (no data)
$CBF9: ??            .byte (no data)
$CBFA: ??            .byte (no data)
$CBFB: ??            .byte (no data)
$CBFC: ??            .byte (no data)
$CBFD: ??            .byte (no data)
$CBFE: ??            .byte (no data)
$CBFF: ??            .byte (no data)
$CC00: ??            .byte (no data)
$CC01: ??            .byte (no data)
$CC02: ??            .byte (no data)
$CC03: ??            .byte (no data)
$CC04: ??            .byte (no data)
$CC05: ??            .byte (no data)
$CC06: ??            .byte (no data)
$CC07: ??            .byte (no data)
$CC08: ??            .byte (no data)
$CC09: ??            .byte (no data)
$CC0A: ??            .byte (no data)
$CC0B: ??            .byte (no data)
$CC0C: ??            .byte (no data)
$CC0D: ??            .byte (no data)
$CC0E: ??            .byte (no data)
$CC0F: ??            .byte (no data)
$CC10: ??            .byte (no data)
$CC11: ??            .byte (no data)
$CC12: ??            .byte (no data)
$CC13: ??            .byte (no data)
$CC14: ??            .byte (no data)
$CC15: ??            .byte (no data)
$CC16: ??            .byte (no data)
$CC17: ??            .byte (no data)
$CC18: ??            .byte (no data)
$CC19: ??            .byte (no data)
$CC1A: ??            .byte (no data)
$CC1B: ??            .byte (no data)
$CC1C: ??            .byte (no data)
$CC1D: ??            .byte (no data)
$CC1E: ??            .byte (no data)
$CC1F: ??            .byte (no data)
$CC20: ??            .byte (no data)
$CC21: ??            .byte (no data)
$CC22: ??            .byte (no data)
$CC23: ??            .byte (no data)
$CC24: ??            .byte (no data)
$CC25: ??            .byte (no data)
$CC26: ??            .byte (no data)
$CC27: ??            .byte (no data)
$CC28: ??            .byte (no data)
$CC29: ??            .byte (no data)
$CC2A: ??            .byte (no data)
$CC2B: ??            .byte (no data)
$CC2C: ??            .byte (no data)
$CC2D: ??            .byte (no data)
$CC2E: ??            .byte (no data)
$CC2F: ??            .byte (no data)
$CC30: ??            .byte (no data)
$CC31: ??            .byte (no data)
$CC32: ??            .byte (no data)
$CC33: ??            .byte (no data)
$CC34: ??            .byte (no data)
$CC35: ??            .byte (no data)
$CC36: ??            .byte (no data)
$CC37: ??            .byte (no data)
$CC38: ??            .byte (no data)
$CC39: ??            .byte (no data)
$CC3A: ??            .byte (no data)
$CC3B: ??            .byte (no data)
$CC3C: ??            .byte (no data)
$CC3D: ??            .byte (no data)
$CC3E: ??            .byte (no data)
$CC3F: ??            .byte (no data)
$CC40: ??            .byte (no data)
$CC41: ??            .byte (no data)
$CC42: ??            .byte (no data)
$CC43: ??            .byte (no data)
$CC44: ??            .byte (no data)
$CC45: ??            .byte (no data)
$CC46: ??            .byte (no data)
$CC47: ??            .byte (no data)
$CC48: ??            .byte (no data)
$CC49: ??            .byte (no data)
$CC4A: ??            .byte (no data)
$CC4B: ??            .byte (no data)
$CC4C: ??            .byte (no data)
$CC4D: ??            .byte (no data)
$CC4E: ??            .byte (no data)
$CC4F: ??            .byte (no data)
$CC50: ??            .byte (no data)
$CC51: ??            .byte (no data)
$CC52: ??            .byte (no data)
$CC53: ??            .byte (no data)
$CC54: ??            .byte (no data)
$CC55: ??            .byte (no data)
$CC56: ??            .byte (no data)
$CC57: ??            .byte (no data)
$CC58: ??            .byte (no data)
$CC59: ??            .byte (no data)
$CC5A: ??            .byte (no data)
$CC5B: ??            .byte (no data)
$CC5C: ??            .byte (no data)
$CC5D: ??            .byte (no data)
$CC5E: ??            .byte (no data)
$CC5F: ??            .byte (no data)
$CC60: ??            .byte (no data)
$CC61: ??            .byte (no data)
$CC62: ??            .byte (no data)
$CC63: ??            .byte (no data)
$CC64: ??            .byte (no data)
$CC65: ??            .byte (no data)
$CC66: ??            .byte (no data)
$CC67: ??            .byte (no data)
$CC68: ??            .byte (no data)
$CC69: ??            .byte (no data)
$CC6A: ??            .byte (no data)
$CC6B: ??            .byte (no data)
$CC6C: ??            .byte (no data)
$CC6D: ??            .byte (no data)
$CC6E: ??            .byte (no data)
$CC6F: ??            .byte (no data)
$CC70: ??            .byte (no data)
$CC71: ??            .byte (no data)
$CC72: ??            .byte (no data)
$CC73: ??            .byte (no data)
$CC74: ??            .byte (no data)
$CC75: ??            .byte (no data)
$CC76: ??            .byte (no data)
$CC77: ??            .byte (no data)
$CC78: ??            .byte (no data)
$CC79: ??            .byte (no data)
$CC7A: ??            .byte (no data)
$CC7B: ??            .byte (no data)
$CC7C: ??            .byte (no data)
$CC7D: ??            .byte (no data)
$CC7E: ??            .byte (no data)
$CC7F: ??            .byte (no data)
$CC80: ??            .byte (no data)
$CC81: ??            .byte (no data)
$CC82: ??            .byte (no data)
$CC83: ??            .byte (no data)
$CC84: ??            .byte (no data)
$CC85: ??            .byte (no data)
$CC86: ??            .byte (no data)
$CC87: ??            .byte (no data)
$CC88: ??            .byte (no data)
$CC89: ??            .byte (no data)
$CC8A: ??            .byte (no data)
$CC8B: ??            .byte (no data)
$CC8C: ??            .byte (no data)
$CC8D: ??            .byte (no data)
$CC8E: ??            .byte (no data)
$CC8F: ??            .byte (no data)
$CC90: ??            .byte (no data)
$CC91: ??            .byte (no data)
$CC92: ??            .byte (no data)
$CC93: ??            .byte (no data)
$CC94: ??            .byte (no data)
$CC95: ??            .byte (no data)
$CC96: ??            .byte (no data)
$CC97: ??            .byte (no data)
$CC98: ??            .byte (no data)
$CC99: ??            .byte (no data)
$CC9A: ??            .byte (no data)
$CC9B: ??            .byte (no data)
$CC9C: ??            .byte (no data)
$CC9D: ??            .byte (no data)
$CC9E: ??            .byte (no data)
$CC9F: ??            .byte (no data)
$CCA0: ??            .byte (no data)
$CCA1: ??            .byte (no data)
$CCA2: ??            .byte (no data)
$CCA3: ??            .byte (no data)
$CCA4: ??            .byte (no data)
$CCA5: ??            .byte (no data)
$CCA6: ??            .byte (no data)
$CCA7: ??            .byte (no data)
$CCA8: ??            .byte (no data)
$CCA9: ??            .byte (no data)
$CCAA: ??            .byte (no data)
$CCAB: ??            .byte (no data)
$CCAC: ??            .byte (no data)
$CCAD: ??            .byte (no data)
$CCAE: ??            .byte (no data)
$CCAF: ??            .byte (no data)
$CCB0: ??            .byte (no data)
$CCB1: ??            .byte (no data)
$CCB2: ??            .byte (no data)
$CCB3: ??            .byte (no data)
$CCB4: ??            .byte (no data)
$CCB5: ??            .byte (no data)
$CCB6: ??            .byte (no data)
$CCB7: ??            .byte (no data)
$CCB8: ??            .byte (no data)
$CCB9: ??            .byte (no data)
$CCBA: ??            .byte (no data)
$CCBB: ??            .byte (no data)
$CCBC: ??            .byte (no data)
$CCBD: ??            .byte (no data)
$CCBE: ??            .byte (no data)
$CCBF: ??            .byte (no data)
$CCC0: ??            .byte (no data)
$CCC1: ??            .byte (no data)
$CCC2: ??            .byte (no data)
$CCC3: ??            .byte (no data)
$CCC4: ??            .byte (no data)
$CCC5: ??            .byte (no data)
$CCC6: ??            .byte (no data)
$CCC7: ??            .byte (no data)
$CCC8: ??            .byte (no data)
$CCC9: ??            .byte (no data)
$CCCA: ??            .byte (no data)
$CCCB: ??            .byte (no data)
$CCCC: ??            .byte (no data)
$CCCD: ??            .byte (no data)
$CCCE: ??            .byte (no data)
$CCCF: ??            .byte (no data)
$CCD0: ??            .byte (no data)
$CCD1: ??            .byte (no data)
$CCD2: ??            .byte (no data)
$CCD3: ??            .byte (no data)
$CCD4: ??            .byte (no data)
$CCD5: ??            .byte (no data)
$CCD6: ??            .byte (no data)
$CCD7: ??            .byte (no data)
$CCD8: ??            .byte (no data)
$CCD9: ??            .byte (no data)
$CCDA: ??            .byte (no data)
$CCDB: ??            .byte (no data)
$CCDC: ??            .byte (no data)
$CCDD: ??            .byte (no data)
$CCDE: ??            .byte (no data)
$CCDF: ??            .byte (no data)
$CCE0: ??            .byte (no data)
$CCE1: ??            .byte (no data)
$CCE2: ??            .byte (no data)
$CCE3: ??            .byte (no data)
$CCE4: ??            .byte (no data)
$CCE5: ??            .byte (no data)
$CCE6: ??            .byte (no data)
$CCE7: ??            .byte (no data)
$CCE8: ??            .byte (no data)
$CCE9: ??            .byte (no data)
$CCEA: ??            .byte (no data)
$CCEB: ??            .byte (no data)
$CCEC: ??            .byte (no data)
$CCED: ??            .byte (no data)
$CCEE: ??            .byte (no data)
$CCEF: ??            .byte (no data)
$CCF0: ??            .byte (no data)
$CCF1: ??            .byte (no data)
$CCF2: ??            .byte (no data)
$CCF3: ??            .byte (no data)
$CCF4: ??            .byte (no data)
$CCF5: ??            .byte (no data)
$CCF6: ??            .byte (no data)
$CCF7: ??            .byte (no data)
$CCF8: ??            .byte (no data)
$CCF9: ??            .byte (no data)
$CCFA: ??            .byte (no data)
$CCFB: ??            .byte (no data)
$CCFC: ??            .byte (no data)
$CCFD: ??            .byte (no data)
$CCFE: ??            .byte (no data)
$CCFF: ??            .byte (no data)
$CD00: ??            .byte (no data)
$CD01: ??            .byte (no data)
$CD02: ??            .byte (no data)
$CD03: ??            .byte (no data)
$CD04: ??            .byte (no data)
$CD05: ??            .byte (no data)
$CD06: ??            .byte (no data)
$CD07: ??            .byte (no data)
$CD08: ??            .byte (no data)
$CD09: ??            .byte (no data)
$CD0A: ??            .byte (no data)
$CD0B: ??            .byte (no data)
$CD0C: ??            .byte (no data)
$CD0D: ??            .byte (no data)
$CD0E: ??            .byte (no data)
$CD0F: ??            .byte (no data)
$CD10: ??            .byte (no data)
$CD11: ??            .byte (no data)
$CD12: ??            .byte (no data)
$CD13: ??            .byte (no data)
$CD14: ??            .byte (no data)
$CD15: ??            .byte (no data)
$CD16: ??            .byte (no data)
$CD17: ??            .byte (no data)
$CD18: ??            .byte (no data)
$CD19: ??            .byte (no data)
$CD1A: ??            .byte (no data)
$CD1B: ??            .byte (no data)
$CD1C: ??            .byte (no data)
$CD1D: ??            .byte (no data)
$CD1E: ??            .byte (no data)
$CD1F: ??            .byte (no data)
$CD20: ??            .byte (no data)
$CD21: ??            .byte (no data)
$CD22: ??            .byte (no data)
$CD23: ??            .byte (no data)
$CD24: ??            .byte (no data)
$CD25: ??            .byte (no data)
$CD26: ??            .byte (no data)
$CD27: ??            .byte (no data)
$CD28: ??            .byte (no data)
$CD29: ??            .byte (no data)
$CD2A: ??            .byte (no data)
$CD2B: ??            .byte (no data)
$CD2C: ??            .byte (no data)
$CD2D: ??            .byte (no data)
$CD2E: ??            .byte (no data)
$CD2F: ??            .byte (no data)
$CD30: ??            .byte (no data)
$CD31: ??            .byte (no data)
$CD32: ??            .byte (no data)
$CD33: ??            .byte (no data)
$CD34: ??            .byte (no data)
$CD35: ??            .byte (no data)
$CD36: ??            .byte (no data)
$CD37: ??            .byte (no data)
$CD38: ??            .byte (no data)
$CD39: ??            .byte (no data)
$CD3A: ??            .byte (no data)
$CD3B: ??            .byte (no data)
$CD3C: ??            .byte (no data)
$CD3D: ??            .byte (no data)
$CD3E: ??            .byte (no data)
$CD3F: ??            .byte (no data)
$CD40: ??            .byte (no data)
$CD41: ??            .byte (no data)
$CD42: ??            .byte (no data)
$CD43: ??            .byte (no data)
$CD44: ??            .byte (no data)
$CD45: ??            .byte (no data)
$CD46: ??            .byte (no data)
$CD47: ??            .byte (no data)
$CD48: ??            .byte (no data)
$CD49: ??            .byte (no data)
$CD4A: ??            .byte (no data)
$CD4B: ??            .byte (no data)
$CD4C: ??            .byte (no data)
$CD4D: ??            .byte (no data)
$CD4E: ??            .byte (no data)
$CD4F: ??            .byte (no data)
$CD50: ??            .byte (no data)
$CD51: ??            .byte (no data)
$CD52: ??            .byte (no data)
$CD53: ??            .byte (no data)
$CD54: ??            .byte (no data)
$CD55: ??            .byte (no data)
$CD56: ??            .byte (no data)
$CD57: ??            .byte (no data)
$CD58: ??            .byte (no data)
$CD59: ??            .byte (no data)
$CD5A: ??            .byte (no data)
$CD5B: ??            .byte (no data)
$CD5C: ??            .byte (no data)
$CD5D: ??            .byte (no data)
$CD5E: ??            .byte (no data)
$CD5F: ??            .byte (no data)
$CD60: ??            .byte (no data)
$CD61: ??            .byte (no data)
$CD62: ??            .byte (no data)
$CD63: ??            .byte (no data)
$CD64: ??            .byte (no data)
$CD65: ??            .byte (no data)
$CD66: ??            .byte (no data)
$CD67: ??            .byte (no data)
$CD68: ??            .byte (no data)
$CD69: ??            .byte (no data)
$CD6A: ??            .byte (no data)
$CD6B: ??            .byte (no data)
$CD6C: ??            .byte (no data)
$CD6D: ??            .byte (no data)
$CD6E: ??            .byte (no data)
$CD6F: ??            .byte (no data)
$CD70: ??            .byte (no data)
$CD71: ??            .byte (no data)
$CD72: ??            .byte (no data)
$CD73: ??            .byte (no data)
$CD74: ??            .byte (no data)
$CD75: ??            .byte (no data)
$CD76: ??            .byte (no data)
$CD77: ??            .byte (no data)
$CD78: ??            .byte (no data)
$CD79: ??            .byte (no data)
$CD7A: ??            .byte (no data)
$CD7B: ??            .byte (no data)
$CD7C: ??            .byte (no data)
$CD7D: ??            .byte (no data)
$CD7E: ??            .byte (no data)
$CD7F: ??            .byte (no data)
$CD80: ??            .byte (no data)
$CD81: ??            .byte (no data)
$CD82: ??            .byte (no data)
$CD83: ??            .byte (no data)
$CD84: ??            .byte (no data)
$CD85: ??            .byte (no data)
$CD86: ??            .byte (no data)
$CD87: ??            .byte (no data)
$CD88: ??            .byte (no data)
$CD89: ??            .byte (no data)
$CD8A: ??            .byte (no data)
$CD8B: ??            .byte (no data)
$CD8C: ??            .byte (no data)
$CD8D: ??            .byte (no data)
$CD8E: ??            .byte (no data)
$CD8F: ??            .byte (no data)
$CD90: ??            .byte (no data)
$CD91: ??            .byte (no data)
$CD92: ??            .byte (no data)
$CD93: ??            .byte (no data)
$CD94: ??            .byte (no data)
$CD95: ??            .byte (no data)
$CD96: ??            .byte (no data)
$CD97: ??            .byte (no data)
$CD98: ??            .byte (no data)
$CD99: ??            .byte (no data)
$CD9A: ??            .byte (no data)
$CD9B: ??            .byte (no data)
$CD9C: ??            .byte (no data)
$CD9D: ??            .byte (no data)
$CD9E: ??            .byte (no data)
$CD9F: ??            .byte (no data)
$CDA0: ??            .byte (no data)
$CDA1: ??            .byte (no data)
$CDA2: ??            .byte (no data)
$CDA3: ??            .byte (no data)
$CDA4: ??            .byte (no data)
$CDA5: ??            .byte (no data)
$CDA6: ??            .byte (no data)
$CDA7: ??            .byte (no data)
$CDA8: ??            .byte (no data)
$CDA9: ??            .byte (no data)
$CDAA: ??            .byte (no data)
$CDAB: ??            .byte (no data)
$CDAC: ??            .byte (no data)
$CDAD: ??            .byte (no data)
$CDAE: ??            .byte (no data)
$CDAF: ??            .byte (no data)
$CDB0: ??            .byte (no data)
$CDB1: ??            .byte (no data)
$CDB2: ??            .byte (no data)
$CDB3: ??            .byte (no data)
$CDB4: ??            .byte (no data)
$CDB5: ??            .byte (no data)
$CDB6: ??            .byte (no data)
$CDB7: ??            .byte (no data)
$CDB8: ??            .byte (no data)
$CDB9: ??            .byte (no data)
$CDBA: ??            .byte (no data)
$CDBB: ??            .byte (no data)
$CDBC: ??            .byte (no data)
$CDBD: ??            .byte (no data)
$CDBE: ??            .byte (no data)
$CDBF: ??            .byte (no data)
$CDC0: ??            .byte (no data)
$CDC1: ??            .byte (no data)
$CDC2: ??            .byte (no data)
$CDC3: ??            .byte (no data)
$CDC4: ??            .byte (no data)
$CDC5: ??            .byte (no data)
$CDC6: ??            .byte (no data)
$CDC7: ??            .byte (no data)
$CDC8: ??            .byte (no data)
$CDC9: ??            .byte (no data)
$CDCA: ??            .byte (no data)
$CDCB: ??            .byte (no data)
$CDCC: ??            .byte (no data)
$CDCD: ??            .byte (no data)
$CDCE: ??            .byte (no data)
$CDCF: ??            .byte (no data)
$CDD0: ??            .byte (no data)
$CDD1: ??            .byte (no data)
$CDD2: ??            .byte (no data)
$CDD3: ??            .byte (no data)
$CDD4: ??            .byte (no data)
$CDD5: ??            .byte (no data)
$CDD6: ??            .byte (no data)
$CDD7: ??            .byte (no data)
$CDD8: ??            .byte (no data)
$CDD9: ??            .byte (no data)
$CDDA: ??            .byte (no data)
$CDDB: ??            .byte (no data)
$CDDC: ??            .byte (no data)
$CDDD: ??            .byte (no data)
$CDDE: ??            .byte (no data)
$CDDF: ??            .byte (no data)
$CDE0: ??            .byte (no data)
$CDE1: ??            .byte (no data)
$CDE2: ??            .byte (no data)
$CDE3: ??            .byte (no data)
$CDE4: ??            .byte (no data)
$CDE5: ??            .byte (no data)
$CDE6: ??            .byte (no data)
$CDE7: ??            .byte (no data)
$CDE8: ??            .byte (no data)
$CDE9: ??            .byte (no data)
$CDEA: ??            .byte (no data)
$CDEB: ??            .byte (no data)
$CDEC: ??            .byte (no data)
$CDED: ??            .byte (no data)
$CDEE: ??            .byte (no data)
$CDEF: ??            .byte (no data)
$CDF0: ??            .byte (no data)
$CDF1: ??            .byte (no data)
$CDF2: ??            .byte (no data)
$CDF3: ??            .byte (no data)
$CDF4: ??            .byte (no data)
$CDF5: ??            .byte (no data)
$CDF6: ??            .byte (no data)
$CDF7: ??            .byte (no data)
$CDF8: ??            .byte (no data)
$CDF9: ??            .byte (no data)
$CDFA: ??            .byte (no data)
$CDFB: ??            .byte (no data)
$CDFC: ??            .byte (no data)
$CDFD: ??            .byte (no data)
$CDFE: ??            .byte (no data)
$CDFF: ??            .byte (no data)
$CE00: ??            .byte (no data)
$CE01: ??            .byte (no data)
$CE02: ??            .byte (no data)
$CE03: ??            .byte (no data)
$CE04: ??            .byte (no data)
$CE05: ??            .byte (no data)
$CE06: ??            .byte (no data)
$CE07: ??            .byte (no data)
$CE08: ??            .byte (no data)
$CE09: ??            .byte (no data)
$CE0A: ??            .byte (no data)
$CE0B: ??            .byte (no data)
$CE0C: ??            .byte (no data)
$CE0D: ??            .byte (no data)
$CE0E: ??            .byte (no data)
$CE0F: ??            .byte (no data)
$CE10: ??            .byte (no data)
$CE11: ??            .byte (no data)
$CE12: ??            .byte (no data)
$CE13: ??            .byte (no data)
$CE14: ??            .byte (no data)
$CE15: ??            .byte (no data)
$CE16: ??            .byte (no data)
$CE17: ??            .byte (no data)
$CE18: ??            .byte (no data)
$CE19: ??            .byte (no data)
$CE1A: ??            .byte (no data)
$CE1B: ??            .byte (no data)
$CE1C: ??            .byte (no data)
$CE1D: ??            .byte (no data)
$CE1E: ??            .byte (no data)
$CE1F: ??            .byte (no data)
$CE20: ??            .byte (no data)
$CE21: ??            .byte (no data)
$CE22: ??            .byte (no data)
$CE23: ??            .byte (no data)
$CE24: ??            .byte (no data)
$CE25: ??            .byte (no data)
$CE26: ??            .byte (no data)
$CE27: ??            .byte (no data)
$CE28: ??            .byte (no data)
$CE29: ??            .byte (no data)
$CE2A: ??            .byte (no data)
$CE2B: ??            .byte (no data)
$CE2C: ??            .byte (no data)
$CE2D: ??            .byte (no data)
$CE2E: ??            .byte (no data)
$CE2F: ??            .byte (no data)
$CE30: ??            .byte (no data)
$CE31: ??            .byte (no data)
$CE32: ??            .byte (no data)
$CE33: ??            .byte (no data)
$CE34: ??            .byte (no data)
$CE35: ??            .byte (no data)
$CE36: ??            .byte (no data)
$CE37: ??            .byte (no data)
$CE38: ??            .byte (no data)
$CE39: ??            .byte (no data)
$CE3A: ??            .byte (no data)
$CE3B: ??            .byte (no data)
$CE3C: ??            .byte (no data)
$CE3D: ??            .byte (no data)
$CE3E: ??            .byte (no data)
$CE3F: ??            .byte (no data)
$CE40: ??            .byte (no data)
$CE41: ??            .byte (no data)
$CE42: ??            .byte (no data)
$CE43: ??            .byte (no data)
$CE44: ??            .byte (no data)
$CE45: ??            .byte (no data)
$CE46: ??            .byte (no data)
$CE47: ??            .byte (no data)
$CE48: ??            .byte (no data)
$CE49: ??            .byte (no data)
$CE4A: ??            .byte (no data)
$CE4B: ??            .byte (no data)
$CE4C: ??            .byte (no data)
$CE4D: ??            .byte (no data)
$CE4E: ??            .byte (no data)
$CE4F: ??            .byte (no data)
$CE50: ??            .byte (no data)
$CE51: ??            .byte (no data)
$CE52: ??            .byte (no data)
$CE53: ??            .byte (no data)
$CE54: ??            .byte (no data)
$CE55: ??            .byte (no data)
$CE56: ??            .byte (no data)
$CE57: ??            .byte (no data)
$CE58: ??            .byte (no data)
$CE59: ??            .byte (no data)
$CE5A: ??            .byte (no data)
$CE5B: ??            .byte (no data)
$CE5C: ??            .byte (no data)
$CE5D: ??            .byte (no data)
$CE5E: ??            .byte (no data)
$CE5F: ??            .byte (no data)
$CE60: ??            .byte (no data)
$CE61: ??            .byte (no data)
$CE62: ??            .byte (no data)
$CE63: ??            .byte (no data)
$CE64: ??            .byte (no data)
$CE65: ??            .byte (no data)
$CE66: ??            .byte (no data)
$CE67: ??            .byte (no data)
$CE68: ??            .byte (no data)
$CE69: ??            .byte (no data)
$CE6A: ??            .byte (no data)
$CE6B: ??            .byte (no data)
$CE6C: ??            .byte (no data)
$CE6D: ??            .byte (no data)
$CE6E: ??            .byte (no data)
$CE6F: ??            .byte (no data)
$CE70: ??            .byte (no data)
$CE71: ??            .byte (no data)
$CE72: ??            .byte (no data)
$CE73: ??            .byte (no data)
$CE74: ??            .byte (no data)
$CE75: ??            .byte (no data)
$CE76: ??            .byte (no data)
$CE77: ??            .byte (no data)
$CE78: ??            .byte (no data)
$CE79: ??            .byte (no data)
$CE7A: ??            .byte (no data)
$CE7B: ??            .byte (no data)
$CE7C: ??            .byte (no data)
$CE7D: ??            .byte (no data)
$CE7E: ??            .byte (no data)
$CE7F: ??            .byte (no data)
$CE80: ??            .byte (no data)
$CE81: ??            .byte (no data)
$CE82: ??            .byte (no data)
$CE83: ??            .byte (no data)
$CE84: ??            .byte (no data)
$CE85: ??            .byte (no data)
$CE86: ??            .byte (no data)
$CE87: ??            .byte (no data)
$CE88: ??            .byte (no data)
$CE89: ??            .byte (no data)
$CE8A: ??            .byte (no data)
$CE8B: ??            .byte (no data)
$CE8C: ??            .byte (no data)
$CE8D: ??            .byte (no data)
$CE8E: ??            .byte (no data)
$CE8F: ??            .byte (no data)
$CE90: ??            .byte (no data)
$CE91: ??            .byte (no data)
$CE92: ??            .byte (no data)
$CE93: ??            .byte (no data)
$CE94: ??            .byte (no data)
$CE95: ??            .byte (no data)
$CE96: ??            .byte (no data)
$CE97: ??            .byte (no data)
$CE98: ??            .byte (no data)
$CE99: ??            .byte (no data)
$CE9A: ??            .byte (no data)
$CE9B: ??            .byte (no data)
$CE9C: ??            .byte (no data)
$CE9D: ??            .byte (no data)
$CE9E: ??            .byte (no data)
$CE9F: ??            .byte (no data)
$CEA0: ??            .byte (no data)
$CEA1: ??            .byte (no data)
$CEA2: ??            .byte (no data)
$CEA3: ??            .byte (no data)
$CEA4: ??            .byte (no data)
$CEA5: ??            .byte (no data)
$CEA6: ??            .byte (no data)
$CEA7: ??            .byte (no data)
$CEA8: ??            .byte (no data)
$CEA9: ??            .byte (no data)
$CEAA: ??            .byte (no data)
$CEAB: ??            .byte (no data)
$CEAC: ??            .byte (no data)
$CEAD: ??            .byte (no data)
$CEAE: ??            .byte (no data)
$CEAF: ??            .byte (no data)
$CEB0: ??            .byte (no data)
$CEB1: ??            .byte (no data)
$CEB2: ??            .byte (no data)
$CEB3: ??            .byte (no data)
$CEB4: ??            .byte (no data)
$CEB5: ??            .byte (no data)
$CEB6: ??            .byte (no data)
$CEB7: ??            .byte (no data)
$CEB8: ??            .byte (no data)
$CEB9: ??            .byte (no data)
$CEBA: ??            .byte (no data)
$CEBB: ??            .byte (no data)
$CEBC: ??            .byte (no data)
$CEBD: ??            .byte (no data)
$CEBE: ??            .byte (no data)
$CEBF: ??            .byte (no data)
$CEC0: ??            .byte (no data)
$CEC1: ??            .byte (no data)
$CEC2: ??            .byte (no data)
$CEC3: ??            .byte (no data)
$CEC4: ??            .byte (no data)
$CEC5: ??            .byte (no data)
$CEC6: ??            .byte (no data)
$CEC7: ??            .byte (no data)
$CEC8: ??            .byte (no data)
$CEC9: ??            .byte (no data)
$CECA: ??            .byte (no data)
$CECB: ??            .byte (no data)
$CECC: ??            .byte (no data)
$CECD: ??            .byte (no data)
$CECE: ??            .byte (no data)
$CECF: ??            .byte (no data)
$CED0: ??            .byte (no data)
$CED1: ??            .byte (no data)
$CED2: ??            .byte (no data)
$CED3: ??            .byte (no data)
$CED4: ??            .byte (no data)
$CED5: ??            .byte (no data)
$CED6: ??            .byte (no data)
$CED7: ??            .byte (no data)
$CED8: ??            .byte (no data)
$CED9: ??            .byte (no data)
$CEDA: ??            .byte (no data)
$CEDB: ??            .byte (no data)
$CEDC: ??            .byte (no data)
$CEDD: ??            .byte (no data)
$CEDE: ??            .byte (no data)
$CEDF: ??            .byte (no data)
$CEE0: ??            .byte (no data)
$CEE1: ??            .byte (no data)
$CEE2: ??            .byte (no data)
$CEE3: ??            .byte (no data)
$CEE4: ??            .byte (no data)
$CEE5: ??            .byte (no data)
$CEE6: ??            .byte (no data)
$CEE7: ??            .byte (no data)
$CEE8: ??            .byte (no data)
$CEE9: ??            .byte (no data)
$CEEA: ??            .byte (no data)
$CEEB: ??            .byte (no data)
$CEEC: ??            .byte (no data)
$CEED: ??            .byte (no data)
$CEEE: ??            .byte (no data)
$CEEF: ??            .byte (no data)
$CEF0: ??            .byte (no data)
$CEF1: ??            .byte (no data)
$CEF2: ??            .byte (no data)
$CEF3: ??            .byte (no data)
$CEF4: ??            .byte (no data)
$CEF5: ??            .byte (no data)
$CEF6: ??            .byte (no data)
$CEF7: ??            .byte (no data)
$CEF8: ??            .byte (no data)
$CEF9: ??            .byte (no data)
$CEFA: ??            .byte (no data)
$CEFB: ??            .byte (no data)
$CEFC: ??            .byte (no data)
$CEFD: ??            .byte (no data)
$CEFE: ??            .byte (no data)
$CEFF: ??            .byte (no data)
$CF00: ??            .byte (no data)
$CF01: ??            .byte (no data)
$CF02: ??            .byte (no data)
$CF03: ??            .byte (no data)
$CF04: ??            .byte (no data)
$CF05: ??            .byte (no data)
$CF06: ??            .byte (no data)
$CF07: ??            .byte (no data)
$CF08: ??            .byte (no data)
$CF09: ??            .byte (no data)
$CF0A: ??            .byte (no data)
$CF0B: ??            .byte (no data)
$CF0C: ??            .byte (no data)
$CF0D: ??            .byte (no data)
$CF0E: ??            .byte (no data)
$CF0F: ??            .byte (no data)
$CF10: ??            .byte (no data)
$CF11: ??            .byte (no data)
$CF12: ??            .byte (no data)
$CF13: ??            .byte (no data)
$CF14: ??            .byte (no data)
$CF15: ??            .byte (no data)
$CF16: ??            .byte (no data)
$CF17: ??            .byte (no data)
$CF18: ??            .byte (no data)
$CF19: ??            .byte (no data)
$CF1A: ??            .byte (no data)
$CF1B: ??            .byte (no data)
$CF1C: ??            .byte (no data)
$CF1D: ??            .byte (no data)
$CF1E: ??            .byte (no data)
$CF1F: ??            .byte (no data)
$CF20: ??            .byte (no data)
$CF21: ??            .byte (no data)
$CF22: ??            .byte (no data)
$CF23: ??            .byte (no data)
$CF24: ??            .byte (no data)
$CF25: ??            .byte (no data)
$CF26: ??            .byte (no data)
$CF27: ??            .byte (no data)
$CF28: ??            .byte (no data)
$CF29: ??            .byte (no data)
$CF2A: ??            .byte (no data)
$CF2B: ??            .byte (no data)
$CF2C: ??            .byte (no data)
$CF2D: ??            .byte (no data)
$CF2E: ??            .byte (no data)
$CF2F: ??            .byte (no data)
$CF30: ??            .byte (no data)
$CF31: ??            .byte (no data)
$CF32: ??            .byte (no data)
$CF33: ??            .byte (no data)
$CF34: ??            .byte (no data)
$CF35: ??            .byte (no data)
$CF36: ??            .byte (no data)
$CF37: ??            .byte (no data)
$CF38: ??            .byte (no data)
$CF39: ??            .byte (no data)
$CF3A: ??            .byte (no data)
$CF3B: ??            .byte (no data)
$CF3C: ??            .byte (no data)
$CF3D: ??            .byte (no data)
$CF3E: ??            .byte (no data)
$CF3F: ??            .byte (no data)
$CF40: ??            .byte (no data)
$CF41: ??            .byte (no data)
$CF42: ??            .byte (no data)
$CF43: ??            .byte (no data)
$CF44: ??            .byte (no data)
$CF45: ??            .byte (no data)
$CF46: ??            .byte (no data)
$CF47: ??            .byte (no data)
$CF48: ??            .byte (no data)
$CF49: ??            .byte (no data)
$CF4A: ??            .byte (no data)
$CF4B: ??            .byte (no data)
$CF4C: ??            .byte (no data)
$CF4D: ??            .byte (no data)
$CF4E: ??            .byte (no data)
$CF4F: ??            .byte (no data)
$CF50: ??            .byte (no data)
$CF51: ??            .byte (no data)
$CF52: ??            .byte (no data)
$CF53: ??            .byte (no data)
$CF54: ??            .byte (no data)
$CF55: ??            .byte (no data)
$CF56: ??            .byte (no data)
$CF57: ??            .byte (no data)
$CF58: ??            .byte (no data)
$CF59: ??            .byte (no data)
$CF5A: ??            .byte (no data)
$CF5B: ??            .byte (no data)
$CF5C: ??            .byte (no data)
$CF5D: ??            .byte (no data)
$CF5E: ??            .byte (no data)
$CF5F: ??            .byte (no data)
$CF60: ??            .byte (no data)
$CF61: ??            .byte (no data)
$CF62: ??            .byte (no data)
$CF63: ??            .byte (no data)
$CF64: ??            .byte (no data)
$CF65: ??            .byte (no data)
$CF66: ??            .byte (no data)
$CF67: ??            .byte (no data)
$CF68: ??            .byte (no data)
$CF69: ??            .byte (no data)
$CF6A: ??            .byte (no data)
$CF6B: ??            .byte (no data)
$CF6C: ??            .byte (no data)
$CF6D: ??            .byte (no data)
$CF6E: ??            .byte (no data)
$CF6F: ??            .byte (no data)
$CF70: ??            .byte (no data)
$CF71: ??            .byte (no data)
$CF72: ??            .byte (no data)
$CF73: ??            .byte (no data)
$CF74: ??            .byte (no data)
$CF75: ??            .byte (no data)
$CF76: ??            .byte (no data)
$CF77: ??            .byte (no data)
$CF78: ??            .byte (no data)
$CF79: ??            .byte (no data)
$CF7A: ??            .byte (no data)
$CF7B: ??            .byte (no data)
$CF7C: ??            .byte (no data)
$CF7D: ??            .byte (no data)
$CF7E: ??            .byte (no data)
$CF7F: ??            .byte (no data)
$CF80: ??            .byte (no data)
$CF81: ??            .byte (no data)
$CF82: ??            .byte (no data)
$CF83: ??            .byte (no data)
$CF84: ??            .byte (no data)
$CF85: ??            .byte (no data)
$CF86: ??            .byte (no data)
$CF87: ??            .byte (no data)
$CF88: ??            .byte (no data)
$CF89: ??            .byte (no data)
$CF8A: ??            .byte (no data)
$CF8B: ??            .byte (no data)
$CF8C: ??            .byte (no data)
$CF8D: ??            .byte (no data)
$CF8E: ??            .byte (no data)
$CF8F: ??            .byte (no data)
$CF90: ??            .byte (no data)
$CF91: ??            .byte (no data)
$CF92: ??            .byte (no data)
$CF93: ??            .byte (no data)
$CF94: ??            .byte (no data)
$CF95: ??            .byte (no data)
$CF96: ??            .byte (no data)
$CF97: ??            .byte (no data)
$CF98: ??            .byte (no data)
$CF99: ??            .byte (no data)
$CF9A: ??            .byte (no data)
$CF9B: ??            .byte (no data)
$CF9C: ??            .byte (no data)
$CF9D: ??            .byte (no data)
$CF9E: ??            .byte (no data)
$CF9F: ??            .byte (no data)
$CFA0: ??            .byte (no data)
$CFA1: ??            .byte (no data)
$CFA2: ??            .byte (no data)
$CFA3: ??            .byte (no data)
$CFA4: ??            .byte (no data)
$CFA5: ??            .byte (no data)
$CFA6: ??            .byte (no data)
$CFA7: ??            .byte (no data)
$CFA8: ??            .byte (no data)
$CFA9: ??            .byte (no data)
$CFAA: ??            .byte (no data)
$CFAB: ??            .byte (no data)
$CFAC: ??            .byte (no data)
$CFAD: ??            .byte (no data)
$CFAE: ??            .byte (no data)
$CFAF: ??            .byte (no data)
$CFB0: ??            .byte (no data)
$CFB1: ??            .byte (no data)
$CFB2: ??            .byte (no data)
$CFB3: ??            .byte (no data)
$CFB4: ??            .byte (no data)
$CFB5: ??            .byte (no data)
$CFB6: ??            .byte (no data)
$CFB7: ??            .byte (no data)
$CFB8: ??            .byte (no data)
$CFB9: ??            .byte (no data)
$CFBA: ??            .byte (no data)
$CFBB: ??            .byte (no data)
$CFBC: ??            .byte (no data)
$CFBD: ??            .byte (no data)
$CFBE: ??            .byte (no data)
$CFBF: ??            .byte (no data)
$CFC0: ??            .byte (no data)
$CFC1: ??            .byte (no data)
$CFC2: ??            .byte (no data)
$CFC3: ??            .byte (no data)
$CFC4: ??            .byte (no data)
$CFC5: ??            .byte (no data)
$CFC6: ??            .byte (no data)
$CFC7: ??            .byte (no data)
$CFC8: ??            .byte (no data)
$CFC9: ??            .byte (no data)
$CFCA: ??            .byte (no data)
$CFCB: ??            .byte (no data)
$CFCC: ??            .byte (no data)
$CFCD: ??            .byte (no data)
$CFCE: ??            .byte (no data)
$CFCF: ??            .byte (no data)
$CFD0: ??            .byte (no data)
$CFD1: ??            .byte (no data)
$CFD2: ??            .byte (no data)
$CFD3: ??            .byte (no data)
$CFD4: ??            .byte (no data)
$CFD5: ??            .byte (no data)
$CFD6: ??            .byte (no data)
$CFD7: ??            .byte (no data)
$CFD8: ??            .byte (no data)
$CFD9: ??            .byte (no data)
$CFDA: ??            .byte (no data)
$CFDB: ??            .byte (no data)
$CFDC: ??            .byte (no data)
$CFDD: ??            .byte (no data)
$CFDE: ??            .byte (no data)
$CFDF: ??            .byte (no data)
$CFE0: ??            .byte (no data)
$CFE1: ??            .byte (no data)
$CFE2: ??            .byte (no data)
$CFE3: ??            .byte (no data)
$CFE4: ??            .byte (no data)
$CFE5: ??            .byte (no data)
$CFE6: ??            .byte (no data)
$CFE7: ??            .byte (no data)
$CFE8: ??            .byte (no data)
$CFE9: ??            .byte (no data)
$CFEA: ??            .byte (no data)
$CFEB: ??            .byte (no data)
$CFEC: ??            .byte (no data)
$CFED: ??            .byte (no data)
$CFEE: ??            .byte (no data)
$CFEF: ??            .byte (no data)
$CFF0: ??            .byte (no data)
$CFF1: ??            .byte (no data)
$CFF2: ??            .byte (no data)
$CFF3: ??            .byte (no data)
$CFF4: ??            .byte (no data)
$CFF5: ??            .byte (no data)
$CFF6: ??            .byte (no data)
$CFF7: ??            .byte (no data)
$CFF8: ??            .byte (no data)
$CFF9: ??            .byte (no data)
$CFFA: ??            .byte (no data)
$CFFB: ??            .byte (no data)
$CFFC: ??            .byte (no data)
$CFFD: ??            .byte (no data)
$CFFE: ??            .byte (no data)
$CFFF: ??            .byte (no data)
$D000: ??            .byte (no data)
$D001: ??            .byte (no data)
$D002: ??            .byte (no data)
$D003: ??            .byte (no data)
$D004: ??            .byte (no data)
$D005: ??            .byte (no data)
$D006: ??            .byte (no data)
$D007: ??            .byte (no data)
$D008: ??            .byte (no data)
$D009: ??            .byte (no data)
$D00A: ??            .byte (no data)
$D00B: ??            .byte (no data)
$D00C: ??            .byte (no data)
$D00D: ??            .byte (no data)
$D00E: ??            .byte (no data)
$D00F: ??            .byte (no data)
$D010: ??            .byte (no data)
$D011: ??            .byte (no data)
$D012: ??            .byte (no data)
$D013: ??            .byte (no data)
$D014: ??            .byte (no data)
$D015: ??            .byte (no data)
$D016: ??            .byte (no data)
$D017: ??            .byte (no data)
$D018: ??            .byte (no data)
$D019: ??            .byte (no data)
$D01A: ??            .byte (no data)
$D01B: ??            .byte (no data)
$D01C: ??            .byte (no data)
$D01D: ??            .byte (no data)
$D01E: ??            .byte (no data)
$D01F: ??            .byte (no data)
$D020: ??            .byte (no data)
$D021: ??            .byte (no data)
$D022: ??            .byte (no data)
$D023: ??            .byte (no data)
$D024: ??            .byte (no data)
$D025: ??            .byte (no data)
$D026: ??            .byte (no data)
$D027: ??            .byte (no data)
$D028: ??            .byte (no data)
$D029: ??            .byte (no data)
$D02A: ??            .byte (no data)
$D02B: ??            .byte (no data)
$D02C: ??            .byte (no data)
$D02D: ??            .byte (no data)
$D02E: ??            .byte (no data)
$D02F: ??            .byte (no data)
$D030: ??            .byte (no data)
$D031: ??            .byte (no data)
$D032: ??            .byte (no data)
$D033: ??            .byte (no data)
$D034: ??            .byte (no data)
$D035: ??            .byte (no data)
$D036: ??            .byte (no data)
$D037: ??            .byte (no data)
$D038: ??            .byte (no data)
$D039: ??            .byte (no data)
$D03A: ??            .byte (no data)
$D03B: ??            .byte (no data)
$D03C: ??            .byte (no data)
$D03D: ??            .byte (no data)
$D03E: ??            .byte (no data)
$D03F: ??            .byte (no data)
$D040: ??            .byte (no data)
$D041: ??            .byte (no data)
$D042: ??            .byte (no data)
$D043: ??            .byte (no data)
$D044: ??            .byte (no data)
$D045: ??            .byte (no data)
$D046: ??            .byte (no data)
$D047: ??            .byte (no data)
$D048: ??            .byte (no data)
$D049: ??            .byte (no data)
$D04A: ??            .byte (no data)
$D04B: ??            .byte (no data)
$D04C: ??            .byte (no data)
$D04D: ??            .byte (no data)
$D04E: ??            .byte (no data)
$D04F: ??            .byte (no data)
$D050: ??            .byte (no data)
$D051: ??            .byte (no data)
$D052: ??            .byte (no data)
$D053: ??            .byte (no data)
$D054: ??            .byte (no data)
$D055: ??            .byte (no data)
$D056: ??            .byte (no data)
$D057: ??            .byte (no data)
$D058: ??            .byte (no data)
$D059: ??            .byte (no data)
$D05A: ??            .byte (no data)
$D05B: ??            .byte (no data)
$D05C: ??            .byte (no data)
$D05D: ??            .byte (no data)
$D05E: ??            .byte (no data)
$D05F: ??            .byte (no data)
$D060: ??            .byte (no data)
$D061: ??            .byte (no data)
$D062: ??            .byte (no data)
$D063: ??            .byte (no data)
$D064: ??            .byte (no data)
$D065: ??            .byte (no data)
$D066: ??            .byte (no data)
$D067: ??            .byte (no data)
$D068: ??            .byte (no data)
$D069: ??            .byte (no data)
$D06A: ??            .byte (no data)
$D06B: ??            .byte (no data)
$D06C: ??            .byte (no data)
$D06D: ??            .byte (no data)
$D06E: ??            .byte (no data)
$D06F: ??            .byte (no data)
$D070: ??            .byte (no data)
$D071: ??            .byte (no data)
$D072: ??            .byte (no data)
$D073: ??            .byte (no data)
$D074: ??            .byte (no data)
$D075: ??            .byte (no data)
$D076: ??            .byte (no data)
$D077: ??            .byte (no data)
$D078: ??            .byte (no data)
$D079: ??            .byte (no data)
$D07A: ??            .byte (no data)
$D07B: ??            .byte (no data)
$D07C: ??            .byte (no data)
$D07D: ??            .byte (no data)
$D07E: ??            .byte (no data)
$D07F: ??            .byte (no data)
$D080: ??            .byte (no data)
$D081: ??            .byte (no data)
$D082: ??            .byte (no data)
$D083: ??            .byte (no data)
$D084: ??            .byte (no data)
$D085: ??            .byte (no data)
$D086: ??            .byte (no data)
$D087: ??            .byte (no data)
$D088: ??            .byte (no data)
$D089: ??            .byte (no data)
$D08A: ??            .byte (no data)
$D08B: ??            .byte (no data)
$D08C: ??            .byte (no data)
$D08D: ??            .byte (no data)
$D08E: ??            .byte (no data)
$D08F: ??            .byte (no data)
$D090: ??            .byte (no data)
$D091: ??            .byte (no data)
$D092: ??            .byte (no data)
$D093: ??            .byte (no data)
$D094: ??            .byte (no data)
$D095: ??            .byte (no data)
$D096: ??            .byte (no data)
$D097: ??            .byte (no data)
$D098: ??            .byte (no data)
$D099: ??            .byte (no data)
$D09A: ??            .byte (no data)
$D09B: ??            .byte (no data)
$D09C: ??            .byte (no data)
$D09D: ??            .byte (no data)
$D09E: ??            .byte (no data)
$D09F: ??            .byte (no data)
$D0A0: ??            .byte (no data)
$D0A1: ??            .byte (no data)
$D0A2: ??            .byte (no data)
$D0A3: ??            .byte (no data)
$D0A4: ??            .byte (no data)
$D0A5: ??            .byte (no data)
$D0A6: ??            .byte (no data)
$D0A7: ??            .byte (no data)
$D0A8: ??            .byte (no data)
$D0A9: ??            .byte (no data)
$D0AA: ??            .byte (no data)
$D0AB: ??            .byte (no data)
$D0AC: ??            .byte (no data)
$D0AD: ??            .byte (no data)
$D0AE: ??            .byte (no data)
$D0AF: ??            .byte (no data)
$D0B0: ??            .byte (no data)
$D0B1: ??            .byte (no data)
$D0B2: ??            .byte (no data)
$D0B3: ??            .byte (no data)
$D0B4: ??            .byte (no data)
$D0B5: ??            .byte (no data)
$D0B6: ??            .byte (no data)
$D0B7: ??            .byte (no data)
$D0B8: ??            .byte (no data)
$D0B9: ??            .byte (no data)
$D0BA: ??            .byte (no data)
$D0BB: ??            .byte (no data)
$D0BC: ??            .byte (no data)
$D0BD: ??            .byte (no data)
$D0BE: ??            .byte (no data)
$D0BF: ??            .byte (no data)
$D0C0: ??            .byte (no data)
$D0C1: ??            .byte (no data)
$D0C2: ??            .byte (no data)
$D0C3: ??            .byte (no data)
$D0C4: ??            .byte (no data)
$D0C5: ??            .byte (no data)
$D0C6: ??            .byte (no data)
$D0C7: ??            .byte (no data)
$D0C8: ??            .byte (no data)
$D0C9: ??            .byte (no data)
$D0CA: ??            .byte (no data)
$D0CB: ??            .byte (no data)
$D0CC: ??            .byte (no data)
$D0CD: ??            .byte (no data)
$D0CE: ??            .byte (no data)
$D0CF: ??            .byte (no data)
$D0D0: ??            .byte (no data)
$D0D1: ??            .byte (no data)
$D0D2: ??            .byte (no data)
$D0D3: ??            .byte (no data)
$D0D4: ??            .byte (no data)
$D0D5: ??            .byte (no data)
$D0D6: ??            .byte (no data)
$D0D7: ??            .byte (no data)
$D0D8: ??            .byte (no data)
$D0D9: ??            .byte (no data)
$D0DA: ??            .byte (no data)
$D0DB: ??            .byte (no data)
$D0DC: ??            .byte (no data)
$D0DD: ??            .byte (no data)
$D0DE: ??            .byte (no data)
$D0DF: ??            .byte (no data)
$D0E0: ??            .byte (no data)
$D0E1: ??            .byte (no data)
$D0E2: ??            .byte (no data)
$D0E3: ??            .byte (no data)
$D0E4: ??            .byte (no data)
$D0E5: ??            .byte (no data)
$D0E6: ??            .byte (no data)
$D0E7: ??            .byte (no data)
$D0E8: ??            .byte (no data)
$D0E9: ??            .byte (no data)
$D0EA: ??            .byte (no data)
$D0EB: ??            .byte (no data)
$D0EC: ??            .byte (no data)
$D0ED: ??            .byte (no data)
$D0EE: ??            .byte (no data)
$D0EF: ??            .byte (no data)
$D0F0: ??            .byte (no data)
$D0F1: ??            .byte (no data)
$D0F2: ??            .byte (no data)
$D0F3: ??            .byte (no data)
$D0F4: ??            .byte (no data)
$D0F5: ??            .byte (no data)
$D0F6: ??            .byte (no data)
$D0F7: ??            .byte (no data)
$D0F8: ??            .byte (no data)
$D0F9: ??            .byte (no data)
$D0FA: ??            .byte (no data)
$D0FB: ??            .byte (no data)
$D0FC: ??            .byte (no data)
$D0FD: ??            .byte (no data)
$D0FE: ??            .byte (no data)
$D0FF: ??            .byte (no data)
$D100: ??            .byte (no data)
$D101: ??            .byte (no data)
$D102: ??            .byte (no data)
$D103: ??            .byte (no data)
$D104: ??            .byte (no data)
$D105: ??            .byte (no data)
$D106: ??            .byte (no data)
$D107: ??            .byte (no data)
$D108: ??            .byte (no data)
$D109: ??            .byte (no data)
$D10A: ??            .byte (no data)
$D10B: ??            .byte (no data)
$D10C: ??            .byte (no data)
$D10D: ??            .byte (no data)
$D10E: ??            .byte (no data)
$D10F: ??            .byte (no data)
$D110: ??            .byte (no data)
$D111: ??            .byte (no data)
$D112: ??            .byte (no data)
$D113: ??            .byte (no data)
$D114: ??            .byte (no data)
$D115: ??            .byte (no data)
$D116: ??            .byte (no data)
$D117: ??            .byte (no data)
$D118: ??            .byte (no data)
$D119: ??            .byte (no data)
$D11A: ??            .byte (no data)
$D11B: ??            .byte (no data)
$D11C: ??            .byte (no data)
$D11D: ??            .byte (no data)
$D11E: ??            .byte (no data)
$D11F: ??            .byte (no data)
$D120: ??            .byte (no data)
$D121: ??            .byte (no data)
$D122: ??            .byte (no data)
$D123: ??            .byte (no data)
$D124: ??            .byte (no data)
$D125: ??            .byte (no data)
$D126: ??            .byte (no data)
$D127: ??            .byte (no data)
$D128: ??            .byte (no data)
$D129: ??            .byte (no data)
$D12A: ??            .byte (no data)
$D12B: ??            .byte (no data)
$D12C: ??            .byte (no data)
$D12D: ??            .byte (no data)
$D12E: ??            .byte (no data)
$D12F: ??            .byte (no data)
$D130: ??            .byte (no data)
$D131: ??            .byte (no data)
$D132: ??            .byte (no data)
$D133: ??            .byte (no data)
$D134: ??            .byte (no data)
$D135: ??            .byte (no data)
$D136: ??            .byte (no data)
$D137: ??            .byte (no data)
$D138: ??            .byte (no data)
$D139: ??            .byte (no data)
$D13A: ??            .byte (no data)
$D13B: ??            .byte (no data)
$D13C: ??            .byte (no data)
$D13D: ??            .byte (no data)
$D13E: ??            .byte (no data)
$D13F: ??            .byte (no data)
$D140: ??            .byte (no data)
$D141: ??            .byte (no data)
$D142: ??            .byte (no data)
$D143: ??            .byte (no data)
$D144: ??            .byte (no data)
$D145: ??            .byte (no data)
$D146: ??            .byte (no data)
$D147: ??            .byte (no data)
$D148: ??            .byte (no data)
$D149: ??            .byte (no data)
$D14A: ??            .byte (no data)
$D14B: ??            .byte (no data)
$D14C: ??            .byte (no data)
$D14D: ??            .byte (no data)
$D14E: ??            .byte (no data)
$D14F: ??            .byte (no data)
$D150: ??            .byte (no data)
$D151: ??            .byte (no data)
$D152: ??            .byte (no data)
$D153: ??            .byte (no data)
$D154: ??            .byte (no data)
$D155: ??            .byte (no data)
$D156: ??            .byte (no data)
$D157: ??            .byte (no data)
$D158: ??            .byte (no data)
$D159: ??            .byte (no data)
$D15A: ??            .byte (no data)
$D15B: ??            .byte (no data)
$D15C: ??            .byte (no data)
$D15D: ??            .byte (no data)
$D15E: ??            .byte (no data)
$D15F: ??            .byte (no data)
$D160: ??            .byte (no data)
$D161: ??            .byte (no data)
$D162: ??            .byte (no data)
$D163: ??            .byte (no data)
$D164: ??            .byte (no data)
$D165: ??            .byte (no data)
$D166: ??            .byte (no data)
$D167: ??            .byte (no data)
$D168: ??            .byte (no data)
$D169: ??            .byte (no data)
$D16A: ??            .byte (no data)
$D16B: ??            .byte (no data)
$D16C: ??            .byte (no data)
$D16D: ??            .byte (no data)
$D16E: ??            .byte (no data)
$D16F: ??            .byte (no data)
$D170: ??            .byte (no data)
$D171: ??            .byte (no data)
$D172: ??            .byte (no data)
$D173: ??            .byte (no data)
$D174: ??            .byte (no data)
$D175: ??            .byte (no data)
$D176: ??            .byte (no data)
$D177: ??            .byte (no data)
$D178: ??            .byte (no data)
$D179: ??            .byte (no data)
$D17A: ??            .byte (no data)
$D17B: ??            .byte (no data)
$D17C: ??            .byte (no data)
$D17D: ??            .byte (no data)
$D17E: ??            .byte (no data)
$D17F: ??            .byte (no data)
$D180: ??            .byte (no data)
$D181: ??            .byte (no data)
$D182: ??            .byte (no data)
$D183: ??            .byte (no data)
$D184: ??            .byte (no data)
$D185: ??            .byte (no data)
$D186: ??            .byte (no data)
$D187: ??            .byte (no data)
$D188: ??            .byte (no data)
$D189: ??            .byte (no data)
$D18A: ??            .byte (no data)
$D18B: ??            .byte (no data)
$D18C: ??            .byte (no data)
$D18D: ??            .byte (no data)
$D18E: ??            .byte (no data)
$D18F: ??            .byte (no data)
$D190: ??            .byte (no data)
$D191: ??            .byte (no data)
$D192: ??            .byte (no data)
$D193: ??            .byte (no data)
$D194: ??            .byte (no data)
$D195: ??            .byte (no data)
$D196: ??            .byte (no data)
$D197: ??            .byte (no data)
$D198: ??            .byte (no data)
$D199: ??            .byte (no data)
$D19A: ??            .byte (no data)
$D19B: ??            .byte (no data)
$D19C: ??            .byte (no data)
$D19D: ??            .byte (no data)
$D19E: ??            .byte (no data)
$D19F: ??            .byte (no data)
$D1A0: ??            .byte (no data)
$D1A1: ??            .byte (no data)
$D1A2: ??            .byte (no data)
$D1A3: ??            .byte (no data)
$D1A4: ??            .byte (no data)
$D1A5: ??            .byte (no data)
$D1A6: ??            .byte (no data)
$D1A7: ??            .byte (no data)
$D1A8: ??            .byte (no data)
$D1A9: ??            .byte (no data)
$D1AA: ??            .byte (no data)
$D1AB: ??            .byte (no data)
$D1AC: ??            .byte (no data)
$D1AD: ??            .byte (no data)
$D1AE: ??            .byte (no data)
$D1AF: ??            .byte (no data)
$D1B0: ??            .byte (no data)
$D1B1: ??            .byte (no data)
$D1B2: ??            .byte (no data)
$D1B3: ??            .byte (no data)
$D1B4: ??            .byte (no data)
$D1B5: ??            .byte (no data)
$D1B6: ??            .byte (no data)
$D1B7: ??            .byte (no data)
$D1B8: ??            .byte (no data)
$D1B9: ??            .byte (no data)
$D1BA: ??            .byte (no data)
$D1BB: ??            .byte (no data)
$D1BC: ??            .byte (no data)
$D1BD: ??            .byte (no data)
$D1BE: ??            .byte (no data)
$D1BF: ??            .byte (no data)
$D1C0: ??            .byte (no data)
$D1C1: ??            .byte (no data)
$D1C2: ??            .byte (no data)
$D1C3: ??            .byte (no data)
$D1C4: ??            .byte (no data)
$D1C5: ??            .byte (no data)
$D1C6: ??            .byte (no data)
$D1C7: ??            .byte (no data)
$D1C8: ??            .byte (no data)
$D1C9: ??            .byte (no data)
$D1CA: ??            .byte (no data)
$D1CB: ??            .byte (no data)
$D1CC: ??            .byte (no data)
$D1CD: ??            .byte (no data)
$D1CE: ??            .byte (no data)
$D1CF: ??            .byte (no data)
$D1D0: ??            .byte (no data)
$D1D1: ??            .byte (no data)
$D1D2: ??            .byte (no data)
$D1D3: ??            .byte (no data)
$D1D4: ??            .byte (no data)
$D1D5: ??            .byte (no data)
$D1D6: ??            .byte (no data)
$D1D7: ??            .byte (no data)
$D1D8: ??            .byte (no data)
$D1D9: ??            .byte (no data)
$D1DA: ??            .byte (no data)
$D1DB: ??            .byte (no data)
$D1DC: ??            .byte (no data)
$D1DD: ??            .byte (no data)
$D1DE: ??            .byte (no data)
$D1DF: ??            .byte (no data)
$D1E0: ??            .byte (no data)
$D1E1: ??            .byte (no data)
$D1E2: ??            .byte (no data)
$D1E3: ??            .byte (no data)
$D1E4: ??            .byte (no data)
$D1E5: ??            .byte (no data)
$D1E6: ??            .byte (no data)
$D1E7: ??            .byte (no data)
$D1E8: ??            .byte (no data)
$D1E9: ??            .byte (no data)
$D1EA: ??            .byte (no data)
$D1EB: ??            .byte (no data)
$D1EC: ??            .byte (no data)
$D1ED: ??            .byte (no data)
$D1EE: ??            .byte (no data)
$D1EF: ??            .byte (no data)
$D1F0: ??            .byte (no data)
$D1F1: ??            .byte (no data)
$D1F2: ??            .byte (no data)
$D1F3: ??            .byte (no data)
$D1F4: ??            .byte (no data)
$D1F5: ??            .byte (no data)
$D1F6: ??            .byte (no data)
$D1F7: ??            .byte (no data)
$D1F8: ??            .byte (no data)
$D1F9: ??            .byte (no data)
$D1FA: ??            .byte (no data)
$D1FB: ??            .byte (no data)
$D1FC: ??            .byte (no data)
$D1FD: ??            .byte (no data)
$D1FE: ??            .byte (no data)
$D1FF: ??            .byte (no data)
$D200: ??            .byte (no data)
$D201: ??            .byte (no data)
$D202: ??            .byte (no data)
$D203: ??            .byte (no data)
$D204: ??            .byte (no data)
$D205: ??            .byte (no data)
$D206: ??            .byte (no data)
$D207: ??            .byte (no data)
$D208: ??            .byte (no data)
$D209: ??            .byte (no data)
$D20A: ??            .byte (no data)
$D20B: ??            .byte (no data)
$D20C: ??            .byte (no data)
$D20D: ??            .byte (no data)
$D20E: ??            .byte (no data)
$D20F: ??            .byte (no data)
$D210: ??            .byte (no data)
$D211: ??            .byte (no data)
$D212: ??            .byte (no data)
$D213: ??            .byte (no data)
$D214: ??            .byte (no data)
$D215: ??            .byte (no data)
$D216: ??            .byte (no data)
$D217: ??            .byte (no data)
$D218: ??            .byte (no data)
$D219: ??            .byte (no data)
$D21A: ??            .byte (no data)
$D21B: ??            .byte (no data)
$D21C: ??            .byte (no data)
$D21D: ??            .byte (no data)
$D21E: ??            .byte (no data)
$D21F: ??            .byte (no data)
$D220: ??            .byte (no data)
$D221: ??            .byte (no data)
$D222: ??            .byte (no data)
$D223: ??            .byte (no data)
$D224: ??            .byte (no data)
$D225: ??            .byte (no data)
$D226: ??            .byte (no data)
$D227: ??            .byte (no data)
$D228: ??            .byte (no data)
$D229: ??            .byte (no data)
$D22A: ??            .byte (no data)
$D22B: ??            .byte (no data)
$D22C: ??            .byte (no data)
$D22D: ??            .byte (no data)
$D22E: ??            .byte (no data)
$D22F: ??            .byte (no data)
$D230: ??            .byte (no data)
$D231: ??            .byte (no data)
$D232: ??            .byte (no data)
$D233: ??            .byte (no data)
$D234: ??            .byte (no data)
$D235: ??            .byte (no data)
$D236: ??            .byte (no data)
$D237: ??            .byte (no data)
$D238: ??            .byte (no data)
$D239: ??            .byte (no data)
$D23A: ??            .byte (no data)
$D23B: ??            .byte (no data)
$D23C: ??            .byte (no data)
$D23D: ??            .byte (no data)
$D23E: ??            .byte (no data)
$D23F: ??            .byte (no data)
$D240: ??            .byte (no data)
$D241: ??            .byte (no data)
$D242: ??            .byte (no data)
$D243: ??            .byte (no data)
$D244: ??            .byte (no data)
$D245: ??            .byte (no data)
$D246: ??            .byte (no data)
$D247: ??            .byte (no data)
$D248: ??            .byte (no data)
$D249: ??            .byte (no data)
$D24A: ??            .byte (no data)
$D24B: ??            .byte (no data)
$D24C: ??            .byte (no data)
$D24D: ??            .byte (no data)
$D24E: ??            .byte (no data)
$D24F: ??            .byte (no data)
$D250: ??            .byte (no data)
$D251: ??            .byte (no data)
$D252: ??            .byte (no data)
$D253: ??            .byte (no data)
$D254: ??            .byte (no data)
$D255: ??            .byte (no data)
$D256: ??            .byte (no data)
$D257: ??            .byte (no data)
$D258: ??            .byte (no data)
$D259: ??            .byte (no data)
$D25A: ??            .byte (no data)
$D25B: ??            .byte (no data)
$D25C: ??            .byte (no data)
$D25D: ??            .byte (no data)
$D25E: ??            .byte (no data)
$D25F: ??            .byte (no data)
$D260: ??            .byte (no data)
$D261: ??            .byte (no data)
$D262: ??            .byte (no data)
$D263: ??            .byte (no data)
$D264: ??            .byte (no data)
$D265: ??            .byte (no data)
$D266: ??            .byte (no data)
$D267: ??            .byte (no data)
$D268: ??            .byte (no data)
$D269: ??            .byte (no data)
$D26A: ??            .byte (no data)
$D26B: ??            .byte (no data)
$D26C: ??            .byte (no data)
$D26D: ??            .byte (no data)
$D26E: ??            .byte (no data)
$D26F: ??            .byte (no data)
$D270: ??            .byte (no data)
$D271: ??            .byte (no data)
$D272: ??            .byte (no data)
$D273: ??            .byte (no data)
$D274: ??            .byte (no data)
$D275: ??            .byte (no data)
$D276: ??            .byte (no data)
$D277: ??            .byte (no data)
$D278: ??            .byte (no data)
$D279: ??            .byte (no data)
$D27A: ??            .byte (no data)
$D27B: ??            .byte (no data)
$D27C: ??            .byte (no data)
$D27D: ??            .byte (no data)
$D27E: ??            .byte (no data)
$D27F: ??            .byte (no data)
$D280: ??            .byte (no data)
$D281: ??            .byte (no data)
$D282: ??            .byte (no data)
$D283: ??            .byte (no data)
$D284: ??            .byte (no data)
$D285: ??            .byte (no data)
$D286: ??            .byte (no data)
$D287: ??            .byte (no data)
$D288: ??            .byte (no data)
$D289: ??            .byte (no data)
$D28A: ??            .byte (no data)
$D28B: ??            .byte (no data)
$D28C: ??            .byte (no data)
$D28D: ??            .byte (no data)
$D28E: ??            .byte (no data)
$D28F: ??            .byte (no data)
$D290: ??            .byte (no data)
$D291: ??            .byte (no data)
$D292: ??            .byte (no data)
$D293: ??            .byte (no data)
$D294: ??            .byte (no data)
$D295: ??            .byte (no data)
$D296: ??            .byte (no data)
$D297: ??            .byte (no data)
$D298: ??            .byte (no data)
$D299: ??            .byte (no data)
$D29A: ??            .byte (no data)
$D29B: ??            .byte (no data)
$D29C: ??            .byte (no data)
$D29D: ??            .byte (no data)
$D29E: ??            .byte (no data)
$D29F: ??            .byte (no data)
$D2A0: ??            .byte (no data)
$D2A1: ??            .byte (no data)
$D2A2: ??            .byte (no data)
$D2A3: ??            .byte (no data)
$D2A4: ??            .byte (no data)
$D2A5: ??            .byte (no data)
$D2A6: ??            .byte (no data)
$D2A7: ??            .byte (no data)
$D2A8: ??            .byte (no data)
$D2A9: ??            .byte (no data)
$D2AA: ??            .byte (no data)
$D2AB: ??            .byte (no data)
$D2AC: ??            .byte (no data)
$D2AD: ??            .byte (no data)
$D2AE: ??            .byte (no data)
$D2AF: ??            .byte (no data)
$D2B0: ??            .byte (no data)
$D2B1: ??            .byte (no data)
$D2B2: ??            .byte (no data)
$D2B3: ??            .byte (no data)
$D2B4: ??            .byte (no data)
$D2B5: ??            .byte (no data)
$D2B6: ??            .byte (no data)
$D2B7: ??            .byte (no data)
$D2B8: ??            .byte (no data)
$D2B9: ??            .byte (no data)
$D2BA: ??            .byte (no data)
$D2BB: ??            .byte (no data)
$D2BC: ??            .byte (no data)
$D2BD: ??            .byte (no data)
$D2BE: ??            .byte (no data)
$D2BF: ??            .byte (no data)
$D2C0: ??            .byte (no data)
$D2C1: ??            .byte (no data)
$D2C2: ??            .byte (no data)
$D2C3: ??            .byte (no data)
$D2C4: ??            .byte (no data)
$D2C5: ??            .byte (no data)
$D2C6: ??            .byte (no data)
$D2C7: ??            .byte (no data)
$D2C8: ??            .byte (no data)
$D2C9: ??            .byte (no data)
$D2CA: ??            .byte (no data)
$D2CB: ??            .byte (no data)
$D2CC: ??            .byte (no data)
$D2CD: ??            .byte (no data)
$D2CE: ??            .byte (no data)
$D2CF: ??            .byte (no data)
$D2D0: ??            .byte (no data)
$D2D1: ??            .byte (no data)
$D2D2: ??            .byte (no data)
$D2D3: ??            .byte (no data)
$D2D4: ??            .byte (no data)
$D2D5: ??            .byte (no data)
$D2D6: ??            .byte (no data)
$D2D7: ??            .byte (no data)
$D2D8: ??            .byte (no data)
$D2D9: ??            .byte (no data)
$D2DA: ??            .byte (no data)
$D2DB: ??            .byte (no data)
$D2DC: ??            .byte (no data)
$D2DD: ??            .byte (no data)
$D2DE: ??            .byte (no data)
$D2DF: ??            .byte (no data)
$D2E0: ??            .byte (no data)
$D2E1: ??            .byte (no data)
$D2E2: ??            .byte (no data)
$D2E3: ??            .byte (no data)
$D2E4: ??            .byte (no data)
$D2E5: ??            .byte (no data)
$D2E6: ??            .byte (no data)
$D2E7: ??            .byte (no data)
$D2E8: ??            .byte (no data)
$D2E9: ??            .byte (no data)
$D2EA: ??            .byte (no data)
$D2EB: ??            .byte (no data)
$D2EC: ??            .byte (no data)
$D2ED: ??            .byte (no data)
$D2EE: ??            .byte (no data)
$D2EF: ??            .byte (no data)
$D2F0: ??            .byte (no data)
$D2F1: ??            .byte (no data)
$D2F2: ??            .byte (no data)
$D2F3: ??            .byte (no data)
$D2F4: ??            .byte (no data)
$D2F5: ??            .byte (no data)
$D2F6: ??            .byte (no data)
$D2F7: ??            .byte (no data)
$D2F8: ??            .byte (no data)
$D2F9: ??            .byte (no data)
$D2FA: ??            .byte (no data)
$D2FB: ??            .byte (no data)
$D2FC: ??            .byte (no data)
$D2FD: ??            .byte (no data)
$D2FE: ??            .byte (no data)
$D2FF: ??            .byte (no data)
$D300: ??            .byte (no data)
$D301: ??            .byte (no data)
$D302: ??            .byte (no data)
$D303: ??            .byte (no data)
$D304: ??            .byte (no data)
$D305: ??            .byte (no data)
$D306: ??            .byte (no data)
$D307: ??            .byte (no data)
$D308: ??            .byte (no data)
$D309: ??            .byte (no data)
$D30A: ??            .byte (no data)
$D30B: ??            .byte (no data)
$D30C: ??            .byte (no data)
$D30D: ??            .byte (no data)
$D30E: ??            .byte (no data)
$D30F: ??            .byte (no data)
$D310: ??            .byte (no data)
$D311: ??            .byte (no data)
$D312: ??            .byte (no data)
$D313: ??            .byte (no data)
$D314: ??            .byte (no data)
$D315: ??            .byte (no data)
$D316: ??            .byte (no data)
$D317: ??            .byte (no data)
$D318: ??            .byte (no data)
$D319: ??            .byte (no data)
$D31A: ??            .byte (no data)
$D31B: ??            .byte (no data)
$D31C: ??            .byte (no data)
$D31D: ??            .byte (no data)
$D31E: ??            .byte (no data)
$D31F: ??            .byte (no data)
$D320: ??            .byte (no data)
$D321: ??            .byte (no data)
$D322: ??            .byte (no data)
$D323: ??            .byte (no data)
$D324: ??            .byte (no data)
$D325: ??            .byte (no data)
$D326: ??            .byte (no data)
$D327: ??            .byte (no data)
$D328: ??            .byte (no data)
$D329: ??            .byte (no data)
$D32A: ??            .byte (no data)
$D32B: ??            .byte (no data)
$D32C: ??            .byte (no data)
$D32D: ??            .byte (no data)
$D32E: ??            .byte (no data)
$D32F: ??            .byte (no data)
$D330: ??            .byte (no data)
$D331: ??            .byte (no data)
$D332: ??            .byte (no data)
$D333: ??            .byte (no data)
$D334: ??            .byte (no data)
$D335: ??            .byte (no data)
$D336: ??            .byte (no data)
$D337: ??            .byte (no data)
$D338: ??            .byte (no data)
$D339: ??            .byte (no data)
$D33A: ??            .byte (no data)
$D33B: ??            .byte (no data)
$D33C: ??            .byte (no data)
$D33D: ??            .byte (no data)
$D33E: ??            .byte (no data)
$D33F: ??            .byte (no data)
$D340: ??            .byte (no data)
$D341: ??            .byte (no data)
$D342: ??            .byte (no data)
$D343: ??            .byte (no data)
$D344: ??            .byte (no data)
$D345: ??            .byte (no data)
$D346: ??            .byte (no data)
$D347: ??            .byte (no data)
$D348: ??            .byte (no data)
$D349: ??            .byte (no data)
$D34A: ??            .byte (no data)
$D34B: ??            .byte (no data)
$D34C: ??            .byte (no data)
$D34D: ??            .byte (no data)
$D34E: ??            .byte (no data)
$D34F: ??            .byte (no data)
$D350: ??            .byte (no data)
$D351: ??            .byte (no data)
$D352: ??            .byte (no data)
$D353: ??            .byte (no data)
$D354: ??            .byte (no data)
$D355: ??            .byte (no data)
$D356: ??            .byte (no data)
$D357: ??            .byte (no data)
$D358: ??            .byte (no data)
$D359: ??            .byte (no data)
$D35A: ??            .byte (no data)
$D35B: ??            .byte (no data)
$D35C: ??            .byte (no data)
$D35D: ??            .byte (no data)
$D35E: ??            .byte (no data)
$D35F: ??            .byte (no data)
$D360: ??            .byte (no data)
$D361: ??            .byte (no data)
$D362: ??            .byte (no data)
$D363: ??            .byte (no data)
$D364: ??            .byte (no data)
$D365: ??            .byte (no data)
$D366: ??            .byte (no data)
$D367: ??            .byte (no data)
$D368: ??            .byte (no data)
$D369: ??            .byte (no data)
$D36A: ??            .byte (no data)
$D36B: ??            .byte (no data)
$D36C: ??            .byte (no data)
$D36D: ??            .byte (no data)
$D36E: ??            .byte (no data)
$D36F: ??            .byte (no data)
$D370: ??            .byte (no data)
$D371: ??            .byte (no data)
$D372: ??            .byte (no data)
$D373: ??            .byte (no data)
$D374: ??            .byte (no data)
$D375: ??            .byte (no data)
$D376: ??            .byte (no data)
$D377: ??            .byte (no data)
$D378: ??            .byte (no data)
$D379: ??            .byte (no data)
$D37A: ??            .byte (no data)
$D37B: ??            .byte (no data)
$D37C: ??            .byte (no data)
$D37D: ??            .byte (no data)
$D37E: ??            .byte (no data)
$D37F: ??            .byte (no data)
$D380: ??            .byte (no data)
$D381: ??            .byte (no data)
$D382: ??            .byte (no data)
$D383: ??            .byte (no data)
$D384: ??            .byte (no data)
$D385: ??            .byte (no data)
$D386: ??            .byte (no data)
$D387: ??            .byte (no data)
$D388: ??            .byte (no data)
$D389: ??            .byte (no data)
$D38A: ??            .byte (no data)
$D38B: ??            .byte (no data)
$D38C: ??            .byte (no data)
$D38D: ??            .byte (no data)
$D38E: ??            .byte (no data)
$D38F: ??            .byte (no data)
$D390: ??            .byte (no data)
$D391: ??            .byte (no data)
$D392: ??            .byte (no data)
$D393: ??            .byte (no data)
$D394: ??            .byte (no data)
$D395: ??            .byte (no data)
$D396: ??            .byte (no data)
$D397: ??            .byte (no data)
$D398: ??            .byte (no data)
$D399: ??            .byte (no data)
$D39A: ??            .byte (no data)
$D39B: ??            .byte (no data)
$D39C: ??            .byte (no data)
$D39D: ??            .byte (no data)
$D39E: ??            .byte (no data)
$D39F: ??            .byte (no data)
$D3A0: ??            .byte (no data)
$D3A1: ??            .byte (no data)
$D3A2: ??            .byte (no data)
$D3A3: ??            .byte (no data)
$D3A4: ??            .byte (no data)
$D3A5: ??            .byte (no data)
$D3A6: ??            .byte (no data)
$D3A7: ??            .byte (no data)
$D3A8: ??            .byte (no data)
$D3A9: ??            .byte (no data)
$D3AA: ??            .byte (no data)
$D3AB: ??            .byte (no data)
$D3AC: ??            .byte (no data)
$D3AD: ??            .byte (no data)
$D3AE: ??            .byte (no data)
$D3AF: ??            .byte (no data)
$D3B0: ??            .byte (no data)
$D3B1: ??            .byte (no data)
$D3B2: ??            .byte (no data)
$D3B3: ??            .byte (no data)
$D3B4: ??            .byte (no data)
$D3B5: ??            .byte (no data)
$D3B6: ??            .byte (no data)
$D3B7: ??            .byte (no data)
$D3B8: ??            .byte (no data)
$D3B9: ??            .byte (no data)
$D3BA: ??            .byte (no data)
$D3BB: ??            .byte (no data)
$D3BC: ??            .byte (no data)
$D3BD: ??            .byte (no data)
$D3BE: ??            .byte (no data)
$D3BF: ??            .byte (no data)
$D3C0: ??            .byte (no data)
$D3C1: ??            .byte (no data)
$D3C2: ??            .byte (no data)
$D3C3: ??            .byte (no data)
$D3C4: ??            .byte (no data)
$D3C5: ??            .byte (no data)
$D3C6: ??            .byte (no data)
$D3C7: ??            .byte (no data)
$D3C8: ??            .byte (no data)
$D3C9: ??            .byte (no data)
$D3CA: ??            .byte (no data)
$D3CB: ??            .byte (no data)
$D3CC: ??            .byte (no data)
$D3CD: ??            .byte (no data)
$D3CE: ??            .byte (no data)
$D3CF: ??            .byte (no data)
$D3D0: ??            .byte (no data)
$D3D1: ??            .byte (no data)
$D3D2: ??            .byte (no data)
$D3D3: ??            .byte (no data)
$D3D4: ??            .byte (no data)
$D3D5: ??            .byte (no data)
$D3D6: ??            .byte (no data)
$D3D7: ??            .byte (no data)
$D3D8: ??            .byte (no data)
$D3D9: ??            .byte (no data)
$D3DA: ??            .byte (no data)
$D3DB: ??            .byte (no data)
$D3DC: ??            .byte (no data)
$D3DD: ??            .byte (no data)
$D3DE: ??            .byte (no data)
$D3DF: ??            .byte (no data)
$D3E0: ??            .byte (no data)
$D3E1: ??            .byte (no data)
$D3E2: ??            .byte (no data)
$D3E3: ??            .byte (no data)
$D3E4: ??            .byte (no data)
$D3E5: ??            .byte (no data)
$D3E6: ??            .byte (no data)
$D3E7: ??            .byte (no data)
$D3E8: ??            .byte (no data)
$D3E9: ??            .byte (no data)
$D3EA: ??            .byte (no data)
$D3EB: ??            .byte (no data)
$D3EC: ??            .byte (no data)
$D3ED: ??            .byte (no data)
$D3EE: ??            .byte (no data)
$D3EF: ??            .byte (no data)
$D3F0: ??            .byte (no data)
$D3F1: ??            .byte (no data)
$D3F2: ??            .byte (no data)
$D3F3: ??            .byte (no data)
$D3F4: ??            .byte (no data)
$D3F5: ??            .byte (no data)
$D3F6: ??            .byte (no data)
$D3F7: ??            .byte (no data)
$D3F8: ??            .byte (no data)
$D3F9: ??            .byte (no data)
$D3FA: ??            .byte (no data)
$D3FB: ??            .byte (no data)
$D3FC: ??            .byte (no data)
$D3FD: ??            .byte (no data)
$D3FE: ??            .byte (no data)
$D3FF: ??            .byte (no data)
$D400: ??            .byte (no data)
$D401: ??            .byte (no data)
$D402: ??            .byte (no data)
$D403: ??            .byte (no data)
$D404: ??            .byte (no data)
$D405: ??            .byte (no data)
$D406: ??            .byte (no data)
$D407: ??            .byte (no data)
$D408: ??            .byte (no data)
$D409: ??            .byte (no data)
$D40A: ??            .byte (no data)
$D40B: ??            .byte (no data)
$D40C: ??            .byte (no data)
$D40D: ??            .byte (no data)
$D40E: ??            .byte (no data)
$D40F: ??            .byte (no data)
$D410: ??            .byte (no data)
$D411: ??            .byte (no data)
$D412: ??            .byte (no data)
$D413: ??            .byte (no data)
$D414: ??            .byte (no data)
$D415: ??            .byte (no data)
$D416: ??            .byte (no data)
$D417: ??            .byte (no data)
$D418: ??            .byte (no data)
$D419: ??            .byte (no data)
$D41A: ??            .byte (no data)
$D41B: ??            .byte (no data)
$D41C: ??            .byte (no data)
$D41D: ??            .byte (no data)
$D41E: ??            .byte (no data)
$D41F: ??            .byte (no data)
$D420: ??            .byte (no data)
$D421: ??            .byte (no data)
$D422: ??            .byte (no data)
$D423: ??            .byte (no data)
$D424: ??            .byte (no data)
$D425: ??            .byte (no data)
$D426: ??            .byte (no data)
$D427: ??            .byte (no data)
$D428: ??            .byte (no data)
$D429: ??            .byte (no data)
$D42A: ??            .byte (no data)
$D42B: ??            .byte (no data)
$D42C: ??            .byte (no data)
$D42D: ??            .byte (no data)
$D42E: ??            .byte (no data)
$D42F: ??            .byte (no data)
$D430: ??            .byte (no data)
$D431: ??            .byte (no data)
$D432: ??            .byte (no data)
$D433: ??            .byte (no data)
$D434: ??            .byte (no data)
$D435: ??            .byte (no data)
$D436: ??            .byte (no data)
$D437: ??            .byte (no data)
$D438: ??            .byte (no data)
$D439: ??            .byte (no data)
$D43A: ??            .byte (no data)
$D43B: ??            .byte (no data)
$D43C: ??            .byte (no data)
$D43D: ??            .byte (no data)
$D43E: ??            .byte (no data)
$D43F: ??            .byte (no data)
$D440: ??            .byte (no data)
$D441: ??            .byte (no data)
$D442: ??            .byte (no data)
$D443: ??            .byte (no data)
$D444: ??            .byte (no data)
$D445: ??            .byte (no data)
$D446: ??            .byte (no data)
$D447: ??            .byte (no data)
$D448: ??            .byte (no data)
$D449: ??            .byte (no data)
$D44A: ??            .byte (no data)
$D44B: ??            .byte (no data)
$D44C: ??            .byte (no data)
$D44D: ??            .byte (no data)
$D44E: ??            .byte (no data)
$D44F: ??            .byte (no data)
$D450: ??            .byte (no data)
$D451: ??            .byte (no data)
$D452: ??            .byte (no data)
$D453: ??            .byte (no data)
$D454: ??            .byte (no data)
$D455: ??            .byte (no data)
$D456: ??            .byte (no data)
$D457: ??            .byte (no data)
$D458: ??            .byte (no data)
$D459: ??            .byte (no data)
$D45A: ??            .byte (no data)
$D45B: ??            .byte (no data)
$D45C: ??            .byte (no data)
$D45D: ??            .byte (no data)
$D45E: ??            .byte (no data)
$D45F: ??            .byte (no data)
$D460: ??            .byte (no data)
$D461: ??            .byte (no data)
$D462: ??            .byte (no data)
$D463: ??            .byte (no data)
$D464: ??            .byte (no data)
$D465: ??            .byte (no data)
$D466: ??            .byte (no data)
$D467: ??            .byte (no data)
$D468: ??            .byte (no data)
$D469: ??            .byte (no data)
$D46A: ??            .byte (no data)
$D46B: ??            .byte (no data)
$D46C: ??            .byte (no data)
$D46D: ??            .byte (no data)
$D46E: ??            .byte (no data)
$D46F: ??            .byte (no data)
$D470: ??            .byte (no data)
$D471: ??            .byte (no data)
$D472: ??            .byte (no data)
$D473: ??            .byte (no data)
$D474: ??            .byte (no data)
$D475: ??            .byte (no data)
$D476: ??            .byte (no data)
$D477: ??            .byte (no data)
$D478: ??            .byte (no data)
$D479: ??            .byte (no data)
$D47A: ??            .byte (no data)
$D47B: ??            .byte (no data)
$D47C: ??            .byte (no data)
$D47D: ??            .byte (no data)
$D47E: ??            .byte (no data)
$D47F: ??            .byte (no data)
$D480: ??            .byte (no data)
$D481: ??            .byte (no data)
$D482: ??            .byte (no data)
$D483: ??            .byte (no data)
$D484: ??            .byte (no data)
$D485: ??            .byte (no data)
$D486: ??            .byte (no data)
$D487: ??            .byte (no data)
$D488: ??            .byte (no data)
$D489: ??            .byte (no data)
$D48A: ??            .byte (no data)
$D48B: ??            .byte (no data)
$D48C: ??            .byte (no data)
$D48D: ??            .byte (no data)
$D48E: ??            .byte (no data)
$D48F: ??            .byte (no data)
$D490: ??            .byte (no data)
$D491: ??            .byte (no data)
$D492: ??            .byte (no data)
$D493: ??            .byte (no data)
$D494: ??            .byte (no data)
$D495: ??            .byte (no data)
$D496: ??            .byte (no data)
$D497: ??            .byte (no data)
$D498: ??            .byte (no data)
$D499: ??            .byte (no data)
$D49A: ??            .byte (no data)
$D49B: ??            .byte (no data)
$D49C: ??            .byte (no data)
$D49D: ??            .byte (no data)
$D49E: ??            .byte (no data)
$D49F: ??            .byte (no data)
$D4A0: ??            .byte (no data)
$D4A1: ??            .byte (no data)
$D4A2: ??            .byte (no data)
$D4A3: ??            .byte (no data)
$D4A4: ??            .byte (no data)
$D4A5: ??            .byte (no data)
$D4A6: ??            .byte (no data)
$D4A7: ??            .byte (no data)
$D4A8: ??            .byte (no data)
$D4A9: ??            .byte (no data)
$D4AA: ??            .byte (no data)
$D4AB: ??            .byte (no data)
$D4AC: ??            .byte (no data)
$D4AD: ??            .byte (no data)
$D4AE: ??            .byte (no data)
$D4AF: ??            .byte (no data)
$D4B0: ??            .byte (no data)
$D4B1: ??            .byte (no data)
$D4B2: ??            .byte (no data)
$D4B3: ??            .byte (no data)
$D4B4: ??            .byte (no data)
$D4B5: ??            .byte (no data)
$D4B6: ??            .byte (no data)
$D4B7: ??            .byte (no data)
$D4B8: ??            .byte (no data)
$D4B9: ??            .byte (no data)
$D4BA: ??            .byte (no data)
$D4BB: ??            .byte (no data)
$D4BC: ??            .byte (no data)
$D4BD: ??            .byte (no data)
$D4BE: ??            .byte (no data)
$D4BF: ??            .byte (no data)
$D4C0: ??            .byte (no data)
$D4C1: ??            .byte (no data)
$D4C2: ??            .byte (no data)
$D4C3: ??            .byte (no data)
$D4C4: ??            .byte (no data)
$D4C5: ??            .byte (no data)
$D4C6: ??            .byte (no data)
$D4C7: ??            .byte (no data)
$D4C8: ??            .byte (no data)
$D4C9: ??            .byte (no data)
$D4CA: ??            .byte (no data)
$D4CB: ??            .byte (no data)
$D4CC: ??            .byte (no data)
$D4CD: ??            .byte (no data)
$D4CE: ??            .byte (no data)
$D4CF: ??            .byte (no data)
$D4D0: ??            .byte (no data)
$D4D1: ??            .byte (no data)
$D4D2: ??            .byte (no data)
$D4D3: ??            .byte (no data)
$D4D4: ??            .byte (no data)
$D4D5: ??            .byte (no data)
$D4D6: ??            .byte (no data)
$D4D7: ??            .byte (no data)
$D4D8: ??            .byte (no data)
$D4D9: ??            .byte (no data)
$D4DA: ??            .byte (no data)
$D4DB: ??            .byte (no data)
$D4DC: ??            .byte (no data)
$D4DD: ??            .byte (no data)
$D4DE: ??            .byte (no data)
$D4DF: ??            .byte (no data)
$D4E0: ??            .byte (no data)
$D4E1: ??            .byte (no data)
$D4E2: ??            .byte (no data)
$D4E3: ??            .byte (no data)
$D4E4: ??            .byte (no data)
$D4E5: ??            .byte (no data)
$D4E6: ??            .byte (no data)
$D4E7: ??            .byte (no data)
$D4E8: ??            .byte (no data)
$D4E9: ??            .byte (no data)
$D4EA: ??            .byte (no data)
$D4EB: ??            .byte (no data)
$D4EC: ??            .byte (no data)
$D4ED: ??            .byte (no data)
$D4EE: ??            .byte (no data)
$D4EF: ??            .byte (no data)
$D4F0: ??            .byte (no data)
$D4F1: ??            .byte (no data)
$D4F2: ??            .byte (no data)
$D4F3: ??            .byte (no data)
$D4F4: ??            .byte (no data)
$D4F5: ??            .byte (no data)
$D4F6: ??            .byte (no data)
$D4F7: ??            .byte (no data)
$D4F8: ??            .byte (no data)
$D4F9: ??            .byte (no data)
$D4FA: ??            .byte (no data)
$D4FB: ??            .byte (no data)
$D4FC: ??            .byte (no data)
$D4FD: ??            .byte (no data)
$D4FE: ??            .byte (no data)
$D4FF: ??            .byte (no data)
$D500: ??            .byte (no data)
$D501: ??            .byte (no data)
$D502: ??            .byte (no data)
$D503: ??            .byte (no data)
$D504: ??            .byte (no data)
$D505: ??            .byte (no data)
$D506: ??            .byte (no data)
$D507: ??            .byte (no data)
$D508: ??            .byte (no data)
$D509: ??            .byte (no data)
$D50A: ??            .byte (no data)
$D50B: ??            .byte (no data)
$D50C: ??            .byte (no data)
$D50D: ??            .byte (no data)
$D50E: ??            .byte (no data)
$D50F: ??            .byte (no data)
$D510: ??            .byte (no data)
$D511: ??            .byte (no data)
$D512: ??            .byte (no data)
$D513: ??            .byte (no data)
$D514: ??            .byte (no data)
$D515: ??            .byte (no data)
$D516: ??            .byte (no data)
$D517: ??            .byte (no data)
$D518: ??            .byte (no data)
$D519: ??            .byte (no data)
$D51A: ??            .byte (no data)
$D51B: ??            .byte (no data)
$D51C: ??            .byte (no data)
$D51D: ??            .byte (no data)
$D51E: ??            .byte (no data)
$D51F: ??            .byte (no data)
$D520: ??            .byte (no data)
$D521: ??            .byte (no data)
$D522: ??            .byte (no data)
$D523: ??            .byte (no data)
$D524: ??            .byte (no data)
$D525: ??            .byte (no data)
$D526: ??            .byte (no data)
$D527: ??            .byte (no data)
$D528: ??            .byte (no data)
$D529: ??            .byte (no data)
$D52A: ??            .byte (no data)
$D52B: ??            .byte (no data)
$D52C: ??            .byte (no data)
$D52D: ??            .byte (no data)
$D52E: ??            .byte (no data)
$D52F: ??            .byte (no data)
$D530: ??            .byte (no data)
$D531: ??            .byte (no data)
$D532: ??            .byte (no data)
$D533: ??            .byte (no data)
$D534: ??            .byte (no data)
$D535: ??            .byte (no data)
$D536: ??            .byte (no data)
$D537: ??            .byte (no data)
$D538: ??            .byte (no data)
$D539: ??            .byte (no data)
$D53A: ??            .byte (no data)
$D53B: ??            .byte (no data)
$D53C: ??            .byte (no data)
$D53D: ??            .byte (no data)
$D53E: ??            .byte (no data)
$D53F: ??            .byte (no data)
$D540: ??            .byte (no data)
$D541: ??            .byte (no data)
$D542: ??            .byte (no data)
$D543: ??            .byte (no data)
$D544: ??            .byte (no data)
$D545: ??            .byte (no data)
$D546: ??            .byte (no data)
$D547: ??            .byte (no data)
$D548: ??            .byte (no data)
$D549: ??            .byte (no data)
$D54A: ??            .byte (no data)
$D54B: ??            .byte (no data)
$D54C: ??            .byte (no data)
$D54D: ??            .byte (no data)
$D54E: ??            .byte (no data)
$D54F: ??            .byte (no data)
$D550: ??            .byte (no data)
$D551: ??            .byte (no data)
$D552: ??            .byte (no data)
$D553: ??            .byte (no data)
$D554: ??            .byte (no data)
$D555: ??            .byte (no data)
$D556: ??            .byte (no data)
$D557: ??            .byte (no data)
$D558: ??            .byte (no data)
$D559: ??            .byte (no data)
$D55A: ??            .byte (no data)
$D55B: ??            .byte (no data)
$D55C: ??            .byte (no data)
$D55D: ??            .byte (no data)
$D55E: ??            .byte (no data)
$D55F: ??            .byte (no data)
$D560: ??            .byte (no data)
$D561: ??            .byte (no data)
$D562: ??            .byte (no data)
$D563: ??            .byte (no data)
$D564: ??            .byte (no data)
$D565: ??            .byte (no data)
$D566: ??            .byte (no data)
$D567: ??            .byte (no data)
$D568: ??            .byte (no data)
$D569: ??            .byte (no data)
$D56A: ??            .byte (no data)
$D56B: ??            .byte (no data)
$D56C: ??            .byte (no data)
$D56D: ??            .byte (no data)
$D56E: ??            .byte (no data)
$D56F: ??            .byte (no data)
$D570: ??            .byte (no data)
$D571: ??            .byte (no data)
$D572: ??            .byte (no data)
$D573: ??            .byte (no data)
$D574: ??            .byte (no data)
$D575: ??            .byte (no data)
$D576: ??            .byte (no data)
$D577: ??            .byte (no data)
$D578: ??            .byte (no data)
$D579: ??            .byte (no data)
$D57A: ??            .byte (no data)
$D57B: ??            .byte (no data)
$D57C: ??            .byte (no data)
$D57D: ??            .byte (no data)
$D57E: ??            .byte (no data)
$D57F: ??            .byte (no data)
$D580: ??            .byte (no data)
$D581: ??            .byte (no data)
$D582: ??            .byte (no data)
$D583: ??            .byte (no data)
$D584: ??            .byte (no data)
$D585: ??            .byte (no data)
$D586: ??            .byte (no data)
$D587: ??            .byte (no data)
$D588: ??            .byte (no data)
$D589: ??            .byte (no data)
$D58A: ??            .byte (no data)
$D58B: ??            .byte (no data)
$D58C: ??            .byte (no data)
$D58D: ??            .byte (no data)
$D58E: ??            .byte (no data)
$D58F: ??            .byte (no data)
$D590: ??            .byte (no data)
$D591: ??            .byte (no data)
$D592: ??            .byte (no data)
$D593: ??            .byte (no data)
$D594: ??            .byte (no data)
$D595: ??            .byte (no data)
$D596: ??            .byte (no data)
$D597: ??            .byte (no data)
$D598: ??            .byte (no data)
$D599: ??            .byte (no data)
$D59A: ??            .byte (no data)
$D59B: ??            .byte (no data)
$D59C: ??            .byte (no data)
$D59D: ??            .byte (no data)
$D59E: ??            .byte (no data)
$D59F: ??            .byte (no data)
$D5A0: ??            .byte (no data)
$D5A1: ??            .byte (no data)
$D5A2: ??            .byte (no data)
$D5A3: ??            .byte (no data)
$D5A4: ??            .byte (no data)
$D5A5: ??            .byte (no data)
$D5A6: ??            .byte (no data)
$D5A7: ??            .byte (no data)
$D5A8: ??            .byte (no data)
$D5A9: ??            .byte (no data)
$D5AA: ??            .byte (no data)
$D5AB: ??            .byte (no data)
$D5AC: ??            .byte (no data)
$D5AD: ??            .byte (no data)
$D5AE: ??            .byte (no data)
$D5AF: ??            .byte (no data)
$D5B0: ??            .byte (no data)
$D5B1: ??            .byte (no data)
$D5B2: ??            .byte (no data)
$D5B3: ??            .byte (no data)
$D5B4: ??            .byte (no data)
$D5B5: ??            .byte (no data)
$D5B6: ??            .byte (no data)
$D5B7: ??            .byte (no data)
$D5B8: ??            .byte (no data)
$D5B9: ??            .byte (no data)
$D5BA: ??            .byte (no data)
$D5BB: ??            .byte (no data)
$D5BC: ??            .byte (no data)
$D5BD: ??            .byte (no data)
$D5BE: ??            .byte (no data)
$D5BF: ??            .byte (no data)
$D5C0: ??            .byte (no data)
$D5C1: ??            .byte (no data)
$D5C2: ??            .byte (no data)
$D5C3: ??            .byte (no data)
$D5C4: ??            .byte (no data)
$D5C5: ??            .byte (no data)
$D5C6: ??            .byte (no data)
$D5C7: ??            .byte (no data)
$D5C8: ??            .byte (no data)
$D5C9: ??            .byte (no data)
$D5CA: ??            .byte (no data)
$D5CB: ??            .byte (no data)
$D5CC: ??            .byte (no data)
$D5CD: ??            .byte (no data)
$D5CE: ??            .byte (no data)
$D5CF: ??            .byte (no data)
$D5D0: ??            .byte (no data)
$D5D1: ??            .byte (no data)
$D5D2: ??            .byte (no data)
$D5D3: ??            .byte (no data)
$D5D4: ??            .byte (no data)
$D5D5: ??            .byte (no data)
$D5D6: ??            .byte (no data)
$D5D7: ??            .byte (no data)
$D5D8: ??            .byte (no data)
$D5D9: ??            .byte (no data)
$D5DA: ??            .byte (no data)
$D5DB: ??            .byte (no data)
$D5DC: ??            .byte (no data)
$D5DD: ??            .byte (no data)
$D5DE: ??            .byte (no data)
$D5DF: ??            .byte (no data)
$D5E0: ??            .byte (no data)
$D5E1: ??            .byte (no data)
$D5E2: ??            .byte (no data)
$D5E3: ??            .byte (no data)
$D5E4: ??            .byte (no data)
$D5E5: ??            .byte (no data)
$D5E6: ??            .byte (no data)
$D5E7: ??            .byte (no data)
$D5E8: ??            .byte (no data)
$D5E9: ??            .byte (no data)
$D5EA: ??            .byte (no data)
$D5EB: ??            .byte (no data)
$D5EC: ??            .byte (no data)
$D5ED: ??            .byte (no data)
$D5EE: ??            .byte (no data)
$D5EF: ??            .byte (no data)
$D5F0: ??            .byte (no data)
$D5F1: ??            .byte (no data)
$D5F2: ??            .byte (no data)
$D5F3: ??            .byte (no data)
$D5F4: ??            .byte (no data)
$D5F5: ??            .byte (no data)
$D5F6: ??            .byte (no data)
$D5F7: ??            .byte (no data)
$D5F8: ??            .byte (no data)
$D5F9: ??            .byte (no data)
$D5FA: ??            .byte (no data)
$D5FB: ??            .byte (no data)
$D5FC: ??            .byte (no data)
$D5FD: ??            .byte (no data)
$D5FE: ??            .byte (no data)
$D5FF: ??            .byte (no data)
$D600: ??            .byte (no data)
$D601: ??            .byte (no data)
$D602: ??            .byte (no data)
$D603: ??            .byte (no data)
$D604: ??            .byte (no data)
$D605: ??            .byte (no data)
$D606: ??            .byte (no data)
$D607: ??            .byte (no data)
$D608: ??            .byte (no data)
$D609: ??            .byte (no data)
$D60A: ??            .byte (no data)
$D60B: ??            .byte (no data)
$D60C: ??            .byte (no data)
$D60D: ??            .byte (no data)
$D60E: ??            .byte (no data)
$D60F: ??            .byte (no data)
$D610: ??            .byte (no data)
$D611: ??            .byte (no data)
$D612: ??            .byte (no data)
$D613: ??            .byte (no data)
$D614: ??            .byte (no data)
$D615: ??            .byte (no data)
$D616: ??            .byte (no data)
$D617: ??            .byte (no data)
$D618: ??            .byte (no data)
$D619: ??            .byte (no data)
$D61A: ??            .byte (no data)
$D61B: ??            .byte (no data)
$D61C: ??            .byte (no data)
$D61D: ??            .byte (no data)
$D61E: ??            .byte (no data)
$D61F: ??            .byte (no data)
$D620: ??            .byte (no data)
$D621: ??            .byte (no data)
$D622: ??            .byte (no data)
$D623: ??            .byte (no data)
$D624: ??            .byte (no data)
$D625: ??            .byte (no data)
$D626: ??            .byte (no data)
$D627: ??            .byte (no data)
$D628: ??            .byte (no data)
$D629: ??            .byte (no data)
$D62A: ??            .byte (no data)
$D62B: ??            .byte (no data)
$D62C: ??            .byte (no data)
$D62D: ??            .byte (no data)
$D62E: ??            .byte (no data)
$D62F: ??            .byte (no data)
$D630: ??            .byte (no data)
$D631: ??            .byte (no data)
$D632: ??            .byte (no data)
$D633: ??            .byte (no data)
$D634: ??            .byte (no data)
$D635: ??            .byte (no data)
$D636: ??            .byte (no data)
$D637: ??            .byte (no data)
$D638: ??            .byte (no data)
$D639: ??            .byte (no data)
$D63A: ??            .byte (no data)
$D63B: ??            .byte (no data)
$D63C: ??            .byte (no data)
$D63D: ??            .byte (no data)
$D63E: ??            .byte (no data)
$D63F: ??            .byte (no data)
$D640: ??            .byte (no data)
$D641: ??            .byte (no data)
$D642: ??            .byte (no data)
$D643: ??            .byte (no data)
$D644: ??            .byte (no data)
$D645: ??            .byte (no data)
$D646: ??            .byte (no data)
$D647: ??            .byte (no data)
$D648: ??            .byte (no data)
$D649: ??            .byte (no data)
$D64A: ??            .byte (no data)
$D64B: ??            .byte (no data)
$D64C: ??            .byte (no data)
$D64D: ??            .byte (no data)
$D64E: ??            .byte (no data)
$D64F: ??            .byte (no data)
$D650: ??            .byte (no data)
$D651: ??            .byte (no data)
$D652: ??            .byte (no data)
$D653: ??            .byte (no data)
$D654: ??            .byte (no data)
$D655: ??            .byte (no data)
$D656: ??            .byte (no data)
$D657: ??            .byte (no data)
$D658: ??            .byte (no data)
$D659: ??            .byte (no data)
$D65A: ??            .byte (no data)
$D65B: ??            .byte (no data)
$D65C: ??            .byte (no data)
$D65D: ??            .byte (no data)
$D65E: ??            .byte (no data)
$D65F: ??            .byte (no data)
$D660: ??            .byte (no data)
$D661: ??            .byte (no data)
$D662: ??            .byte (no data)
$D663: ??            .byte (no data)
$D664: ??            .byte (no data)
$D665: ??            .byte (no data)
$D666: ??            .byte (no data)
$D667: ??            .byte (no data)
$D668: ??            .byte (no data)
$D669: ??            .byte (no data)
$D66A: ??            .byte (no data)
$D66B: ??            .byte (no data)
$D66C: ??            .byte (no data)
$D66D: ??            .byte (no data)
$D66E: ??            .byte (no data)
$D66F: ??            .byte (no data)
$D670: ??            .byte (no data)
$D671: ??            .byte (no data)
$D672: ??            .byte (no data)
$D673: ??            .byte (no data)
$D674: ??            .byte (no data)
$D675: ??            .byte (no data)
$D676: ??            .byte (no data)
$D677: ??            .byte (no data)
$D678: ??            .byte (no data)
$D679: ??            .byte (no data)
$D67A: ??            .byte (no data)
$D67B: ??            .byte (no data)
$D67C: ??            .byte (no data)
$D67D: ??            .byte (no data)
$D67E: ??            .byte (no data)
$D67F: ??            .byte (no data)
$D680: ??            .byte (no data)
$D681: ??            .byte (no data)
$D682: ??            .byte (no data)
$D683: ??            .byte (no data)
$D684: ??            .byte (no data)
$D685: ??            .byte (no data)
$D686: ??            .byte (no data)
$D687: ??            .byte (no data)
$D688: ??            .byte (no data)
$D689: ??            .byte (no data)
$D68A: ??            .byte (no data)
$D68B: ??            .byte (no data)
$D68C: ??            .byte (no data)
$D68D: ??            .byte (no data)
$D68E: ??            .byte (no data)
$D68F: ??            .byte (no data)
$D690: ??            .byte (no data)
$D691: ??            .byte (no data)
$D692: ??            .byte (no data)
$D693: ??            .byte (no data)
$D694: ??            .byte (no data)
$D695: ??            .byte (no data)
$D696: ??            .byte (no data)
$D697: ??            .byte (no data)
$D698: ??            .byte (no data)
$D699: ??            .byte (no data)
$D69A: ??            .byte (no data)
$D69B: ??            .byte (no data)
$D69C: ??            .byte (no data)
$D69D: ??            .byte (no data)
$D69E: ??            .byte (no data)
$D69F: ??            .byte (no data)
$D6A0: ??            .byte (no data)
$D6A1: ??            .byte (no data)
$D6A2: ??            .byte (no data)
$D6A3: ??            .byte (no data)
$D6A4: ??            .byte (no data)
$D6A5: ??            .byte (no data)
$D6A6: ??            .byte (no data)
$D6A7: ??            .byte (no data)
$D6A8: ??            .byte (no data)
$D6A9: ??            .byte (no data)
$D6AA: ??            .byte (no data)
$D6AB: ??            .byte (no data)
$D6AC: ??            .byte (no data)
$D6AD: ??            .byte (no data)
$D6AE: ??            .byte (no data)
$D6AF: ??            .byte (no data)
$D6B0: ??            .byte (no data)
$D6B1: ??            .byte (no data)
$D6B2: ??            .byte (no data)
$D6B3: ??            .byte (no data)
$D6B4: ??            .byte (no data)
$D6B5: ??            .byte (no data)
$D6B6: ??            .byte (no data)
$D6B7: ??            .byte (no data)
$D6B8: ??            .byte (no data)
$D6B9: ??            .byte (no data)
$D6BA: ??            .byte (no data)
$D6BB: ??            .byte (no data)
$D6BC: ??            .byte (no data)
$D6BD: ??            .byte (no data)
$D6BE: ??            .byte (no data)
$D6BF: ??            .byte (no data)
$D6C0: ??            .byte (no data)
$D6C1: ??            .byte (no data)
$D6C2: ??            .byte (no data)
$D6C3: ??            .byte (no data)
$D6C4: ??            .byte (no data)
$D6C5: ??            .byte (no data)
$D6C6: ??            .byte (no data)
$D6C7: ??            .byte (no data)
$D6C8: ??            .byte (no data)
$D6C9: ??            .byte (no data)
$D6CA: ??            .byte (no data)
$D6CB: ??            .byte (no data)
$D6CC: ??            .byte (no data)
$D6CD: ??            .byte (no data)
$D6CE: ??            .byte (no data)
$D6CF: ??            .byte (no data)
$D6D0: ??            .byte (no data)
$D6D1: ??            .byte (no data)
$D6D2: ??            .byte (no data)
$D6D3: ??            .byte (no data)
$D6D4: ??            .byte (no data)
$D6D5: ??            .byte (no data)
$D6D6: ??            .byte (no data)
$D6D7: ??            .byte (no data)
$D6D8: ??            .byte (no data)
$D6D9: ??            .byte (no data)
$D6DA: ??            .byte (no data)
$D6DB: ??            .byte (no data)
$D6DC: ??            .byte (no data)
$D6DD: ??            .byte (no data)
$D6DE: ??            .byte (no data)
$D6DF: ??            .byte (no data)
$D6E0: ??            .byte (no data)
$D6E1: ??            .byte (no data)
$D6E2: ??            .byte (no data)
$D6E3: ??            .byte (no data)
$D6E4: ??            .byte (no data)
$D6E5: ??            .byte (no data)
$D6E6: ??            .byte (no data)
$D6E7: ??            .byte (no data)
$D6E8: ??            .byte (no data)
$D6E9: ??            .byte (no data)
$D6EA: ??            .byte (no data)
$D6EB: ??            .byte (no data)
$D6EC: ??            .byte (no data)
$D6ED: ??            .byte (no data)
$D6EE: ??            .byte (no data)
$D6EF: ??            .byte (no data)
$D6F0: ??            .byte (no data)
$D6F1: ??            .byte (no data)
$D6F2: ??            .byte (no data)
$D6F3: ??            .byte (no data)
$D6F4: ??            .byte (no data)
$D6F5: ??            .byte (no data)
$D6F6: ??            .byte (no data)
$D6F7: ??            .byte (no data)
$D6F8: ??            .byte (no data)
$D6F9: ??            .byte (no data)
$D6FA: ??            .byte (no data)
$D6FB: ??            .byte (no data)
$D6FC: ??            .byte (no data)
$D6FD: ??            .byte (no data)
$D6FE: ??            .byte (no data)
$D6FF: ??            .byte (no data)
$D700: ??            .byte (no data)
$D701: ??            .byte (no data)
$D702: ??            .byte (no data)
$D703: ??            .byte (no data)
$D704: ??            .byte (no data)
$D705: ??            .byte (no data)
$D706: ??            .byte (no data)
$D707: ??            .byte (no data)
$D708: ??            .byte (no data)
$D709: ??            .byte (no data)
$D70A: ??            .byte (no data)
$D70B: ??            .byte (no data)
$D70C: ??            .byte (no data)
$D70D: ??            .byte (no data)
$D70E: ??            .byte (no data)
$D70F: ??            .byte (no data)
$D710: ??            .byte (no data)
$D711: ??            .byte (no data)
$D712: ??            .byte (no data)
$D713: ??            .byte (no data)
$D714: ??            .byte (no data)
$D715: ??            .byte (no data)
$D716: ??            .byte (no data)
$D717: ??            .byte (no data)
$D718: ??            .byte (no data)
$D719: ??            .byte (no data)
$D71A: ??            .byte (no data)
$D71B: ??            .byte (no data)
$D71C: ??            .byte (no data)
$D71D: ??            .byte (no data)
$D71E: ??            .byte (no data)
$D71F: ??            .byte (no data)
$D720: ??            .byte (no data)
$D721: ??            .byte (no data)
$D722: ??            .byte (no data)
$D723: ??            .byte (no data)
$D724: ??            .byte (no data)
$D725: ??            .byte (no data)
$D726: ??            .byte (no data)
$D727: ??            .byte (no data)
$D728: ??            .byte (no data)
$D729: ??            .byte (no data)
$D72A: ??            .byte (no data)
$D72B: ??            .byte (no data)
$D72C: ??            .byte (no data)
$D72D: ??            .byte (no data)
$D72E: ??            .byte (no data)
$D72F: ??            .byte (no data)
$D730: ??            .byte (no data)
$D731: ??            .byte (no data)
$D732: ??            .byte (no data)
$D733: ??            .byte (no data)
$D734: ??            .byte (no data)
$D735: ??            .byte (no data)
$D736: ??            .byte (no data)
$D737: ??            .byte (no data)
$D738: ??            .byte (no data)
$D739: ??            .byte (no data)
$D73A: ??            .byte (no data)
$D73B: ??            .byte (no data)
$D73C: ??            .byte (no data)
$D73D: ??            .byte (no data)
$D73E: ??            .byte (no data)
$D73F: ??            .byte (no data)
$D740: ??            .byte (no data)
$D741: ??            .byte (no data)
$D742: ??            .byte (no data)
$D743: ??            .byte (no data)
$D744: ??            .byte (no data)
$D745: ??            .byte (no data)
$D746: ??            .byte (no data)
$D747: ??            .byte (no data)
$D748: ??            .byte (no data)
$D749: ??            .byte (no data)
$D74A: ??            .byte (no data)
$D74B: ??            .byte (no data)
$D74C: ??            .byte (no data)
$D74D: ??            .byte (no data)
$D74E: ??            .byte (no data)
$D74F: ??            .byte (no data)
$D750: ??            .byte (no data)
$D751: ??            .byte (no data)
$D752: ??            .byte (no data)
$D753: ??            .byte (no data)
$D754: ??            .byte (no data)
$D755: ??            .byte (no data)
$D756: ??            .byte (no data)
$D757: ??            .byte (no data)
$D758: ??            .byte (no data)
$D759: ??            .byte (no data)
$D75A: ??            .byte (no data)
$D75B: ??            .byte (no data)
$D75C: ??            .byte (no data)
$D75D: ??            .byte (no data)
$D75E: ??            .byte (no data)
$D75F: ??            .byte (no data)
$D760: ??            .byte (no data)
$D761: ??            .byte (no data)
$D762: ??            .byte (no data)
$D763: ??            .byte (no data)
$D764: ??            .byte (no data)
$D765: ??            .byte (no data)
$D766: ??            .byte (no data)
$D767: ??            .byte (no data)
$D768: ??            .byte (no data)
$D769: ??            .byte (no data)
$D76A: ??            .byte (no data)
$D76B: ??            .byte (no data)
$D76C: ??            .byte (no data)
$D76D: ??            .byte (no data)
$D76E: ??            .byte (no data)
$D76F: ??            .byte (no data)
$D770: ??            .byte (no data)
$D771: ??            .byte (no data)
$D772: ??            .byte (no data)
$D773: ??            .byte (no data)
$D774: ??            .byte (no data)
$D775: ??            .byte (no data)
$D776: ??            .byte (no data)
$D777: ??            .byte (no data)
$D778: ??            .byte (no data)
$D779: ??            .byte (no data)
$D77A: ??            .byte (no data)
$D77B: ??            .byte (no data)
$D77C: ??            .byte (no data)
$D77D: ??            .byte (no data)
$D77E: ??            .byte (no data)
$D77F: ??            .byte (no data)
$D780: ??            .byte (no data)
$D781: ??            .byte (no data)
$D782: ??            .byte (no data)
$D783: ??            .byte (no data)
$D784: ??            .byte (no data)
$D785: ??            .byte (no data)
$D786: ??            .byte (no data)
$D787: ??            .byte (no data)
$D788: ??            .byte (no data)
$D789: ??            .byte (no data)
$D78A: ??            .byte (no data)
$D78B: ??            .byte (no data)
$D78C: ??            .byte (no data)
$D78D: ??            .byte (no data)
$D78E: ??            .byte (no data)
$D78F: ??            .byte (no data)
$D790: ??            .byte (no data)
$D791: ??            .byte (no data)
$D792: ??            .byte (no data)
$D793: ??            .byte (no data)
$D794: ??            .byte (no data)
$D795: ??            .byte (no data)
$D796: ??            .byte (no data)
$D797: ??            .byte (no data)
$D798: ??            .byte (no data)
$D799: ??            .byte (no data)
$D79A: ??            .byte (no data)
$D79B: ??            .byte (no data)
$D79C: ??            .byte (no data)
$D79D: ??            .byte (no data)
$D79E: ??            .byte (no data)
$D79F: ??            .byte (no data)
$D7A0: ??            .byte (no data)
$D7A1: ??            .byte (no data)
$D7A2: ??            .byte (no data)
$D7A3: ??            .byte (no data)
$D7A4: ??            .byte (no data)
$D7A5: ??            .byte (no data)
$D7A6: ??            .byte (no data)
$D7A7: ??            .byte (no data)
$D7A8: ??            .byte (no data)
$D7A9: ??            .byte (no data)
$D7AA: ??            .byte (no data)
$D7AB: ??            .byte (no data)
$D7AC: ??            .byte (no data)
$D7AD: ??            .byte (no data)
$D7AE: ??            .byte (no data)
$D7AF: ??            .byte (no data)
$D7B0: ??            .byte (no data)
$D7B1: ??            .byte (no data)
$D7B2: ??            .byte (no data)
$D7B3: ??            .byte (no data)
$D7B4: ??            .byte (no data)
$D7B5: ??            .byte (no data)
$D7B6: ??            .byte (no data)
$D7B7: ??            .byte (no data)
$D7B8: ??            .byte (no data)
$D7B9: ??            .byte (no data)
$D7BA: ??            .byte (no data)
$D7BB: ??            .byte (no data)
$D7BC: ??            .byte (no data)
$D7BD: ??            .byte (no data)
$D7BE: ??            .byte (no data)
$D7BF: ??            .byte (no data)
$D7C0: ??            .byte (no data)
$D7C1: ??            .byte (no data)
$D7C2: ??            .byte (no data)
$D7C3: ??            .byte (no data)
$D7C4: ??            .byte (no data)
$D7C5: ??            .byte (no data)
$D7C6: ??            .byte (no data)
$D7C7: ??            .byte (no data)
$D7C8: ??            .byte (no data)
$D7C9: ??            .byte (no data)
$D7CA: ??            .byte (no data)
$D7CB: ??            .byte (no data)
$D7CC: ??            .byte (no data)
$D7CD: ??            .byte (no data)
$D7CE: ??            .byte (no data)
$D7CF: ??            .byte (no data)
$D7D0: ??            .byte (no data)
$D7D1: ??            .byte (no data)
$D7D2: ??            .byte (no data)
$D7D3: ??            .byte (no data)
$D7D4: ??            .byte (no data)
$D7D5: ??            .byte (no data)
$D7D6: ??            .byte (no data)
$D7D7: ??            .byte (no data)
$D7D8: ??            .byte (no data)
$D7D9: ??            .byte (no data)
$D7DA: ??            .byte (no data)
$D7DB: ??            .byte (no data)
$D7DC: ??            .byte (no data)
$D7DD: ??            .byte (no data)
$D7DE: ??            .byte (no data)
$D7DF: ??            .byte (no data)
$D7E0: ??            .byte (no data)
$D7E1: ??            .byte (no data)
$D7E2: ??            .byte (no data)
$D7E3: ??            .byte (no data)
$D7E4: ??            .byte (no data)
$D7E5: ??            .byte (no data)
$D7E6: ??            .byte (no data)
$D7E7: ??            .byte (no data)
$D7E8: ??            .byte (no data)
$D7E9: ??            .byte (no data)
$D7EA: ??            .byte (no data)
$D7EB: ??            .byte (no data)
$D7EC: ??            .byte (no data)
$D7ED: ??            .byte (no data)
$D7EE: ??            .byte (no data)
$D7EF: ??            .byte (no data)
$D7F0: ??            .byte (no data)
$D7F1: ??            .byte (no data)
$D7F2: ??            .byte (no data)
$D7F3: ??            .byte (no data)
$D7F4: ??            .byte (no data)
$D7F5: ??            .byte (no data)
$D7F6: ??            .byte (no data)
$D7F7: ??            .byte (no data)
$D7F8: ??            .byte (no data)
$D7F9: ??            .byte (no data)
$D7FA: ??            .byte (no data)
$D7FB: ??            .byte (no data)
$D7FC: ??            .byte (no data)
$D7FD: ??            .byte (no data)
$D7FE: ??            .byte (no data)
$D7FF: ??            .byte (no data)
$D800: ??            .byte (no data)
$D801: ??            .byte (no data)
$D802: ??            .byte (no data)
$D803: ??            .byte (no data)
$D804: ??            .byte (no data)
$D805: ??            .byte (no data)
$D806: ??            .byte (no data)
$D807: ??            .byte (no data)
$D808: ??            .byte (no data)
$D809: ??            .byte (no data)
$D80A: ??            .byte (no data)
$D80B: ??            .byte (no data)
$D80C: ??            .byte (no data)
$D80D: ??            .byte (no data)
$D80E: ??            .byte (no data)
$D80F: ??            .byte (no data)
$D810: ??            .byte (no data)
$D811: ??            .byte (no data)
$D812: ??            .byte (no data)
$D813: ??            .byte (no data)
$D814: ??            .byte (no data)
$D815: ??            .byte (no data)
$D816: ??            .byte (no data)
$D817: ??            .byte (no data)
$D818: ??            .byte (no data)
$D819: ??            .byte (no data)
$D81A: ??            .byte (no data)
$D81B: ??            .byte (no data)
$D81C: ??            .byte (no data)
$D81D: ??            .byte (no data)
$D81E: ??            .byte (no data)
$D81F: ??            .byte (no data)
$D820: ??            .byte (no data)
$D821: ??            .byte (no data)
$D822: ??            .byte (no data)
$D823: ??            .byte (no data)
$D824: ??            .byte (no data)
$D825: ??            .byte (no data)
$D826: ??            .byte (no data)
$D827: ??            .byte (no data)
$D828: ??            .byte (no data)
$D829: ??            .byte (no data)
$D82A: ??            .byte (no data)
$D82B: ??            .byte (no data)
$D82C: ??            .byte (no data)
$D82D: ??            .byte (no data)
$D82E: ??            .byte (no data)
$D82F: ??            .byte (no data)
$D830: ??            .byte (no data)
$D831: ??            .byte (no data)
$D832: ??            .byte (no data)
$D833: ??            .byte (no data)
$D834: ??            .byte (no data)
$D835: ??            .byte (no data)
$D836: ??            .byte (no data)
$D837: ??            .byte (no data)
$D838: ??            .byte (no data)
$D839: ??            .byte (no data)
$D83A: ??            .byte (no data)
$D83B: ??            .byte (no data)
$D83C: ??            .byte (no data)
$D83D: ??            .byte (no data)
$D83E: ??            .byte (no data)
$D83F: ??            .byte (no data)
$D840: ??            .byte (no data)
$D841: ??            .byte (no data)
$D842: ??            .byte (no data)
$D843: ??            .byte (no data)
$D844: ??            .byte (no data)
$D845: ??            .byte (no data)
$D846: ??            .byte (no data)
$D847: ??            .byte (no data)
$D848: ??            .byte (no data)
$D849: ??            .byte (no data)
$D84A: ??            .byte (no data)
$D84B: ??            .byte (no data)
$D84C: ??            .byte (no data)
$D84D: ??            .byte (no data)
$D84E: ??            .byte (no data)
$D84F: ??            .byte (no data)
$D850: ??            .byte (no data)
$D851: ??            .byte (no data)
$D852: ??            .byte (no data)
$D853: ??            .byte (no data)
$D854: ??            .byte (no data)
$D855: ??            .byte (no data)
$D856: ??            .byte (no data)
$D857: ??            .byte (no data)
$D858: ??            .byte (no data)
$D859: ??            .byte (no data)
$D85A: ??            .byte (no data)
$D85B: ??            .byte (no data)
$D85C: ??            .byte (no data)
$D85D: ??            .byte (no data)
$D85E: ??            .byte (no data)
$D85F: ??            .byte (no data)
$D860: ??            .byte (no data)
$D861: ??            .byte (no data)
$D862: ??            .byte (no data)
$D863: ??            .byte (no data)
$D864: ??            .byte (no data)
$D865: ??            .byte (no data)
$D866: ??            .byte (no data)
$D867: ??            .byte (no data)
$D868: ??            .byte (no data)
$D869: ??            .byte (no data)
$D86A: ??            .byte (no data)
$D86B: ??            .byte (no data)
$D86C: ??            .byte (no data)
$D86D: ??            .byte (no data)
$D86E: ??            .byte (no data)
$D86F: ??            .byte (no data)
$D870: ??            .byte (no data)
$D871: ??            .byte (no data)
$D872: ??            .byte (no data)
$D873: ??            .byte (no data)
$D874: ??            .byte (no data)
$D875: ??            .byte (no data)
$D876: ??            .byte (no data)
$D877: ??            .byte (no data)
$D878: ??            .byte (no data)
$D879: ??            .byte (no data)
$D87A: ??            .byte (no data)
$D87B: ??            .byte (no data)
$D87C: ??            .byte (no data)
$D87D: ??            .byte (no data)
$D87E: ??            .byte (no data)
$D87F: ??            .byte (no data)
$D880: ??            .byte (no data)
$D881: ??            .byte (no data)
$D882: ??            .byte (no data)
$D883: ??            .byte (no data)
$D884: ??            .byte (no data)
$D885: ??            .byte (no data)
$D886: ??            .byte (no data)
$D887: ??            .byte (no data)
$D888: ??            .byte (no data)
$D889: ??            .byte (no data)
$D88A: ??            .byte (no data)
$D88B: ??            .byte (no data)
$D88C: ??            .byte (no data)
$D88D: ??            .byte (no data)
$D88E: ??            .byte (no data)
$D88F: ??            .byte (no data)
$D890: ??            .byte (no data)
$D891: ??            .byte (no data)
$D892: ??            .byte (no data)
$D893: ??            .byte (no data)
$D894: ??            .byte (no data)
$D895: ??            .byte (no data)
$D896: ??            .byte (no data)
$D897: ??            .byte (no data)
$D898: ??            .byte (no data)
$D899: ??            .byte (no data)
$D89A: ??            .byte (no data)
$D89B: ??            .byte (no data)
$D89C: ??            .byte (no data)
$D89D: ??            .byte (no data)
$D89E: ??            .byte (no data)
$D89F: ??            .byte (no data)
$D8A0: ??            .byte (no data)
$D8A1: ??            .byte (no data)
$D8A2: ??            .byte (no data)
$D8A3: ??            .byte (no data)
$D8A4: ??            .byte (no data)
$D8A5: ??            .byte (no data)
$D8A6: ??            .byte (no data)
$D8A7: ??            .byte (no data)
$D8A8: ??            .byte (no data)
$D8A9: ??            .byte (no data)
$D8AA: ??            .byte (no data)
$D8AB: ??            .byte (no data)
$D8AC: ??            .byte (no data)
$D8AD: ??            .byte (no data)
$D8AE: ??            .byte (no data)
$D8AF: ??            .byte (no data)
$D8B0: ??            .byte (no data)
$D8B1: ??            .byte (no data)
$D8B2: ??            .byte (no data)
$D8B3: ??            .byte (no data)
$D8B4: ??            .byte (no data)
$D8B5: ??            .byte (no data)
$D8B6: ??            .byte (no data)
$D8B7: ??            .byte (no data)
$D8B8: ??            .byte (no data)
$D8B9: ??            .byte (no data)
$D8BA: ??            .byte (no data)
$D8BB: ??            .byte (no data)
$D8BC: ??            .byte (no data)
$D8BD: ??            .byte (no data)
$D8BE: ??            .byte (no data)
$D8BF: ??            .byte (no data)
$D8C0: ??            .byte (no data)
$D8C1: ??            .byte (no data)
$D8C2: ??            .byte (no data)
$D8C3: ??            .byte (no data)
$D8C4: ??            .byte (no data)
$D8C5: ??            .byte (no data)
$D8C6: ??            .byte (no data)
$D8C7: ??            .byte (no data)
$D8C8: ??            .byte (no data)
$D8C9: ??            .byte (no data)
$D8CA: ??            .byte (no data)
$D8CB: ??            .byte (no data)
$D8CC: ??            .byte (no data)
$D8CD: ??            .byte (no data)
$D8CE: ??            .byte (no data)
$D8CF: ??            .byte (no data)
$D8D0: ??            .byte (no data)
$D8D1: ??            .byte (no data)
$D8D2: ??            .byte (no data)
$D8D3: ??            .byte (no data)
$D8D4: ??            .byte (no data)
$D8D5: ??            .byte (no data)
$D8D6: ??            .byte (no data)
$D8D7: ??            .byte (no data)
$D8D8: ??            .byte (no data)
$D8D9: ??            .byte (no data)
$D8DA: ??            .byte (no data)
$D8DB: ??            .byte (no data)
$D8DC: ??            .byte (no data)
$D8DD: ??            .byte (no data)
$D8DE: ??            .byte (no data)
$D8DF: ??            .byte (no data)
$D8E0: ??            .byte (no data)
$D8E1: ??            .byte (no data)
$D8E2: ??            .byte (no data)
$D8E3: ??            .byte (no data)
$D8E4: ??            .byte (no data)
$D8E5: ??            .byte (no data)
$D8E6: ??            .byte (no data)
$D8E7: ??            .byte (no data)
$D8E8: ??            .byte (no data)
$D8E9: ??            .byte (no data)
$D8EA: ??            .byte (no data)
$D8EB: ??            .byte (no data)
$D8EC: ??            .byte (no data)
$D8ED: ??            .byte (no data)
$D8EE: ??            .byte (no data)
$D8EF: ??            .byte (no data)
$D8F0: ??            .byte (no data)
$D8F1: ??            .byte (no data)
$D8F2: ??            .byte (no data)
$D8F3: ??            .byte (no data)
$D8F4: ??            .byte (no data)
$D8F5: ??            .byte (no data)
$D8F6: ??            .byte (no data)
$D8F7: ??            .byte (no data)
$D8F8: ??            .byte (no data)
$D8F9: ??            .byte (no data)
$D8FA: ??            .byte (no data)
$D8FB: ??            .byte (no data)
$D8FC: ??            .byte (no data)
$D8FD: ??            .byte (no data)
$D8FE: ??            .byte (no data)
$D8FF: ??            .byte (no data)
$D900: ??            .byte (no data)
$D901: ??            .byte (no data)
$D902: ??            .byte (no data)
$D903: ??            .byte (no data)
$D904: ??            .byte (no data)
$D905: ??            .byte (no data)
$D906: ??            .byte (no data)
$D907: ??            .byte (no data)
$D908: ??            .byte (no data)
$D909: ??            .byte (no data)
$D90A: ??            .byte (no data)
$D90B: ??            .byte (no data)
$D90C: ??            .byte (no data)
$D90D: ??            .byte (no data)
$D90E: ??            .byte (no data)
$D90F: ??            .byte (no data)
$D910: ??            .byte (no data)
$D911: ??            .byte (no data)
$D912: ??            .byte (no data)
$D913: ??            .byte (no data)
$D914: ??            .byte (no data)
$D915: ??            .byte (no data)
$D916: ??            .byte (no data)
$D917: ??            .byte (no data)
$D918: ??            .byte (no data)
$D919: ??            .byte (no data)
$D91A: ??            .byte (no data)
$D91B: ??            .byte (no data)
$D91C: ??            .byte (no data)
$D91D: ??            .byte (no data)
$D91E: ??            .byte (no data)
$D91F: ??            .byte (no data)
$D920: ??            .byte (no data)
$D921: ??            .byte (no data)
$D922: ??            .byte (no data)
$D923: ??            .byte (no data)
$D924: ??            .byte (no data)
$D925: ??            .byte (no data)
$D926: ??            .byte (no data)
$D927: ??            .byte (no data)
$D928: ??            .byte (no data)
$D929: ??            .byte (no data)
$D92A: ??            .byte (no data)
$D92B: ??            .byte (no data)
$D92C: ??            .byte (no data)
$D92D: ??            .byte (no data)
$D92E: ??            .byte (no data)
$D92F: ??            .byte (no data)
$D930: ??            .byte (no data)
$D931: ??            .byte (no data)
$D932: ??            .byte (no data)
$D933: ??            .byte (no data)
$D934: ??            .byte (no data)
$D935: ??            .byte (no data)
$D936: ??            .byte (no data)
$D937: ??            .byte (no data)
$D938: ??            .byte (no data)
$D939: ??            .byte (no data)
$D93A: ??            .byte (no data)
$D93B: ??            .byte (no data)
$D93C: ??            .byte (no data)
$D93D: ??            .byte (no data)
$D93E: ??            .byte (no data)
$D93F: ??            .byte (no data)
$D940: ??            .byte (no data)
$D941: ??            .byte (no data)
$D942: ??            .byte (no data)
$D943: ??            .byte (no data)
$D944: ??            .byte (no data)
$D945: ??            .byte (no data)
$D946: ??            .byte (no data)
$D947: ??            .byte (no data)
$D948: ??            .byte (no data)
$D949: ??            .byte (no data)
$D94A: ??            .byte (no data)
$D94B: ??            .byte (no data)
$D94C: ??            .byte (no data)
$D94D: ??            .byte (no data)
$D94E: ??            .byte (no data)
$D94F: ??            .byte (no data)
$D950: ??            .byte (no data)
$D951: ??            .byte (no data)
$D952: ??            .byte (no data)
$D953: ??            .byte (no data)
$D954: ??            .byte (no data)
$D955: ??            .byte (no data)
$D956: ??            .byte (no data)
$D957: ??            .byte (no data)
$D958: ??            .byte (no data)
$D959: ??            .byte (no data)
$D95A: ??            .byte (no data)
$D95B: ??            .byte (no data)
$D95C: ??            .byte (no data)
$D95D: ??            .byte (no data)
$D95E: ??            .byte (no data)
$D95F: ??            .byte (no data)
$D960: ??            .byte (no data)
$D961: ??            .byte (no data)
$D962: ??            .byte (no data)
$D963: ??            .byte (no data)
$D964: ??            .byte (no data)
$D965: ??            .byte (no data)
$D966: ??            .byte (no data)
$D967: ??            .byte (no data)
$D968: ??            .byte (no data)
$D969: ??            .byte (no data)
$D96A: ??            .byte (no data)
$D96B: ??            .byte (no data)
$D96C: ??            .byte (no data)
$D96D: ??            .byte (no data)
$D96E: ??            .byte (no data)
$D96F: ??            .byte (no data)
$D970: ??            .byte (no data)
$D971: ??            .byte (no data)
$D972: ??            .byte (no data)
$D973: ??            .byte (no data)
$D974: ??            .byte (no data)
$D975: ??            .byte (no data)
$D976: ??            .byte (no data)
$D977: ??            .byte (no data)
$D978: ??            .byte (no data)
$D979: ??            .byte (no data)
$D97A: ??            .byte (no data)
$D97B: ??            .byte (no data)
$D97C: ??            .byte (no data)
$D97D: ??            .byte (no data)
$D97E: ??            .byte (no data)
$D97F: ??            .byte (no data)
$D980: ??            .byte (no data)
$D981: ??            .byte (no data)
$D982: ??            .byte (no data)
$D983: ??            .byte (no data)
$D984: ??            .byte (no data)
$D985: ??            .byte (no data)
$D986: ??            .byte (no data)
$D987: ??            .byte (no data)
$D988: ??            .byte (no data)
$D989: ??            .byte (no data)
$D98A: ??            .byte (no data)
$D98B: ??            .byte (no data)
$D98C: ??            .byte (no data)
$D98D: ??            .byte (no data)
$D98E: ??            .byte (no data)
$D98F: ??            .byte (no data)
$D990: ??            .byte (no data)
$D991: ??            .byte (no data)
$D992: ??            .byte (no data)
$D993: ??            .byte (no data)
$D994: ??            .byte (no data)
$D995: ??            .byte (no data)
$D996: ??            .byte (no data)
$D997: ??            .byte (no data)
$D998: ??            .byte (no data)
$D999: ??            .byte (no data)
$D99A: ??            .byte (no data)
$D99B: ??            .byte (no data)
$D99C: ??            .byte (no data)
$D99D: ??            .byte (no data)
$D99E: ??            .byte (no data)
$D99F: ??            .byte (no data)
$D9A0: ??            .byte (no data)
$D9A1: ??            .byte (no data)
$D9A2: ??            .byte (no data)
$D9A3: ??            .byte (no data)
$D9A4: ??            .byte (no data)
$D9A5: ??            .byte (no data)
$D9A6: ??            .byte (no data)
$D9A7: ??            .byte (no data)
$D9A8: ??            .byte (no data)
$D9A9: ??            .byte (no data)
$D9AA: ??            .byte (no data)
$D9AB: ??            .byte (no data)
$D9AC: ??            .byte (no data)
$D9AD: ??            .byte (no data)
$D9AE: ??            .byte (no data)
$D9AF: ??            .byte (no data)
$D9B0: ??            .byte (no data)
$D9B1: ??            .byte (no data)
$D9B2: ??            .byte (no data)
$D9B3: ??            .byte (no data)
$D9B4: ??            .byte (no data)
$D9B5: ??            .byte (no data)
$D9B6: ??            .byte (no data)
$D9B7: ??            .byte (no data)
$D9B8: ??            .byte (no data)
$D9B9: ??            .byte (no data)
$D9BA: ??            .byte (no data)
$D9BB: ??            .byte (no data)
$D9BC: ??            .byte (no data)
$D9BD: ??            .byte (no data)
$D9BE: ??            .byte (no data)
$D9BF: ??            .byte (no data)
$D9C0: ??            .byte (no data)
$D9C1: ??            .byte (no data)
$D9C2: ??            .byte (no data)
$D9C3: ??            .byte (no data)
$D9C4: ??            .byte (no data)
$D9C5: ??            .byte (no data)
$D9C6: ??            .byte (no data)
$D9C7: ??            .byte (no data)
$D9C8: ??            .byte (no data)
$D9C9: ??            .byte (no data)
$D9CA: ??            .byte (no data)
$D9CB: ??            .byte (no data)
$D9CC: ??            .byte (no data)
$D9CD: ??            .byte (no data)
$D9CE: ??            .byte (no data)
$D9CF: ??            .byte (no data)
$D9D0: ??            .byte (no data)
$D9D1: ??            .byte (no data)
$D9D2: ??            .byte (no data)
$D9D3: ??            .byte (no data)
$D9D4: ??            .byte (no data)
$D9D5: ??            .byte (no data)
$D9D6: ??            .byte (no data)
$D9D7: ??            .byte (no data)
$D9D8: ??            .byte (no data)
$D9D9: ??            .byte (no data)
$D9DA: ??            .byte (no data)
$D9DB: ??            .byte (no data)
$D9DC: ??            .byte (no data)
$D9DD: ??            .byte (no data)
$D9DE: ??            .byte (no data)
$D9DF: ??            .byte (no data)
$D9E0: ??            .byte (no data)
$D9E1: ??            .byte (no data)
$D9E2: ??            .byte (no data)
$D9E3: ??            .byte (no data)
$D9E4: ??            .byte (no data)
$D9E5: ??            .byte (no data)
$D9E6: ??            .byte (no data)
$D9E7: ??            .byte (no data)
$D9E8: ??            .byte (no data)
$D9E9: ??            .byte (no data)
$D9EA: ??            .byte (no data)
$D9EB: ??            .byte (no data)
$D9EC: ??            .byte (no data)
$D9ED: ??            .byte (no data)
$D9EE: ??            .byte (no data)
$D9EF: ??            .byte (no data)
$D9F0: ??            .byte (no data)
$D9F1: ??            .byte (no data)
$D9F2: ??            .byte (no data)
$D9F3: ??            .byte (no data)
$D9F4: ??            .byte (no data)
$D9F5: ??            .byte (no data)
$D9F6: ??            .byte (no data)
$D9F7: ??            .byte (no data)
$D9F8: ??            .byte (no data)
$D9F9: ??            .byte (no data)
$D9FA: ??            .byte (no data)
$D9FB: ??            .byte (no data)
$D9FC: ??            .byte (no data)
$D9FD: ??            .byte (no data)
$D9FE: ??            .byte (no data)
$D9FF: ??            .byte (no data)
$DA00: ??            .byte (no data)
$DA01: ??            .byte (no data)
$DA02: ??            .byte (no data)
$DA03: ??            .byte (no data)
$DA04: ??            .byte (no data)
$DA05: ??            .byte (no data)
$DA06: ??            .byte (no data)
$DA07: ??            .byte (no data)
$DA08: ??            .byte (no data)
$DA09: ??            .byte (no data)
$DA0A: ??            .byte (no data)
$DA0B: ??            .byte (no data)
$DA0C: ??            .byte (no data)
$DA0D: ??            .byte (no data)
$DA0E: ??            .byte (no data)
$DA0F: ??            .byte (no data)
$DA10: ??            .byte (no data)
$DA11: ??            .byte (no data)
$DA12: ??            .byte (no data)
$DA13: ??            .byte (no data)
$DA14: ??            .byte (no data)
$DA15: ??            .byte (no data)
$DA16: ??            .byte (no data)
$DA17: ??            .byte (no data)
$DA18: ??            .byte (no data)
$DA19: ??            .byte (no data)
$DA1A: ??            .byte (no data)
$DA1B: ??            .byte (no data)
$DA1C: ??            .byte (no data)
$DA1D: ??            .byte (no data)
$DA1E: ??            .byte (no data)
$DA1F: ??            .byte (no data)
$DA20: ??            .byte (no data)
$DA21: ??            .byte (no data)
$DA22: ??            .byte (no data)
$DA23: ??            .byte (no data)
$DA24: ??            .byte (no data)
$DA25: ??            .byte (no data)
$DA26: ??            .byte (no data)
$DA27: ??            .byte (no data)
$DA28: ??            .byte (no data)
$DA29: ??            .byte (no data)
$DA2A: ??            .byte (no data)
$DA2B: ??            .byte (no data)
$DA2C: ??            .byte (no data)
$DA2D: ??            .byte (no data)
$DA2E: ??            .byte (no data)
$DA2F: ??            .byte (no data)
$DA30: ??            .byte (no data)
$DA31: ??            .byte (no data)
$DA32: ??            .byte (no data)
$DA33: ??            .byte (no data)
$DA34: ??            .byte (no data)
$DA35: ??            .byte (no data)
$DA36: ??            .byte (no data)
$DA37: ??            .byte (no data)
$DA38: ??            .byte (no data)
$DA39: ??            .byte (no data)
$DA3A: ??            .byte (no data)
$DA3B: ??            .byte (no data)
$DA3C: ??            .byte (no data)
$DA3D: ??            .byte (no data)
$DA3E: ??            .byte (no data)
$DA3F: ??            .byte (no data)
$DA40: ??            .byte (no data)
$DA41: ??            .byte (no data)
$DA42: ??            .byte (no data)
$DA43: ??            .byte (no data)
$DA44: ??            .byte (no data)
$DA45: ??            .byte (no data)
$DA46: ??            .byte (no data)
$DA47: ??            .byte (no data)
$DA48: ??            .byte (no data)
$DA49: ??            .byte (no data)
$DA4A: ??            .byte (no data)
$DA4B: ??            .byte (no data)
$DA4C: ??            .byte (no data)
$DA4D: ??            .byte (no data)
$DA4E: ??            .byte (no data)
$DA4F: ??            .byte (no data)
$DA50: ??            .byte (no data)
$DA51: ??            .byte (no data)
$DA52: ??            .byte (no data)
$DA53: ??            .byte (no data)
$DA54: ??            .byte (no data)
$DA55: ??            .byte (no data)
$DA56: ??            .byte (no data)
$DA57: ??            .byte (no data)
$DA58: ??            .byte (no data)
$DA59: ??            .byte (no data)
$DA5A: ??            .byte (no data)
$DA5B: ??            .byte (no data)
$DA5C: ??            .byte (no data)
$DA5D: ??            .byte (no data)
$DA5E: ??            .byte (no data)
$DA5F: ??            .byte (no data)
$DA60: ??            .byte (no data)
$DA61: ??            .byte (no data)
$DA62: ??            .byte (no data)
$DA63: ??            .byte (no data)
$DA64: ??            .byte (no data)
$DA65: ??            .byte (no data)
$DA66: ??            .byte (no data)
$DA67: ??            .byte (no data)
$DA68: ??            .byte (no data)
$DA69: ??            .byte (no data)
$DA6A: ??            .byte (no data)
$DA6B: ??            .byte (no data)
$DA6C: ??            .byte (no data)
$DA6D: ??            .byte (no data)
$DA6E: ??            .byte (no data)
$DA6F: ??            .byte (no data)
$DA70: ??            .byte (no data)
$DA71: ??            .byte (no data)
$DA72: ??            .byte (no data)
$DA73: ??            .byte (no data)
$DA74: ??            .byte (no data)
$DA75: ??            .byte (no data)
$DA76: ??            .byte (no data)
$DA77: ??            .byte (no data)
$DA78: ??            .byte (no data)
$DA79: ??            .byte (no data)
$DA7A: ??            .byte (no data)
$DA7B: ??            .byte (no data)
$DA7C: ??            .byte (no data)
$DA7D: ??            .byte (no data)
$DA7E: ??            .byte (no data)
$DA7F: ??            .byte (no data)
$DA80: ??            .byte (no data)
$DA81: ??            .byte (no data)
$DA82: ??            .byte (no data)
$DA83: ??            .byte (no data)
$DA84: ??            .byte (no data)
$DA85: ??            .byte (no data)
$DA86: ??            .byte (no data)
$DA87: ??            .byte (no data)
$DA88: ??            .byte (no data)
$DA89: ??            .byte (no data)
$DA8A: ??            .byte (no data)
$DA8B: ??            .byte (no data)
$DA8C: ??            .byte (no data)
$DA8D: ??            .byte (no data)
$DA8E: ??            .byte (no data)
$DA8F: ??            .byte (no data)
$DA90: ??            .byte (no data)
$DA91: ??            .byte (no data)
$DA92: ??            .byte (no data)
$DA93: ??            .byte (no data)
$DA94: ??            .byte (no data)
$DA95: ??            .byte (no data)
$DA96: ??            .byte (no data)
$DA97: ??            .byte (no data)
$DA98: ??            .byte (no data)
$DA99: ??            .byte (no data)
$DA9A: ??            .byte (no data)
$DA9B: ??            .byte (no data)
$DA9C: ??            .byte (no data)
$DA9D: ??            .byte (no data)
$DA9E: ??            .byte (no data)
$DA9F: ??            .byte (no data)
$DAA0: ??            .byte (no data)
$DAA1: ??            .byte (no data)
$DAA2: ??            .byte (no data)
$DAA3: ??            .byte (no data)
$DAA4: ??            .byte (no data)
$DAA5: ??            .byte (no data)
$DAA6: ??            .byte (no data)
$DAA7: ??            .byte (no data)
$DAA8: ??            .byte (no data)
$DAA9: ??            .byte (no data)
$DAAA: ??            .byte (no data)
$DAAB: ??            .byte (no data)
$DAAC: ??            .byte (no data)
$DAAD: ??            .byte (no data)
$DAAE: ??            .byte (no data)
$DAAF: ??            .byte (no data)
$DAB0: ??            .byte (no data)
$DAB1: ??            .byte (no data)
$DAB2: ??            .byte (no data)
$DAB3: ??            .byte (no data)
$DAB4: ??            .byte (no data)
$DAB5: ??            .byte (no data)
$DAB6: ??            .byte (no data)
$DAB7: ??            .byte (no data)
$DAB8: ??            .byte (no data)
$DAB9: ??            .byte (no data)
$DABA: ??            .byte (no data)
$DABB: ??            .byte (no data)
$DABC: ??            .byte (no data)
$DABD: ??            .byte (no data)
$DABE: ??            .byte (no data)
$DABF: ??            .byte (no data)
$DAC0: ??            .byte (no data)
$DAC1: ??            .byte (no data)
$DAC2: ??            .byte (no data)
$DAC3: ??            .byte (no data)
$DAC4: ??            .byte (no data)
$DAC5: ??            .byte (no data)
$DAC6: ??            .byte (no data)
$DAC7: ??            .byte (no data)
$DAC8: ??            .byte (no data)
$DAC9: ??            .byte (no data)
$DACA: ??            .byte (no data)
$DACB: ??            .byte (no data)
$DACC: ??            .byte (no data)
$DACD: ??            .byte (no data)
$DACE: ??            .byte (no data)
$DACF: ??            .byte (no data)
$DAD0: ??            .byte (no data)
$DAD1: ??            .byte (no data)
$DAD2: ??            .byte (no data)
$DAD3: ??            .byte (no data)
$DAD4: ??            .byte (no data)
$DAD5: ??            .byte (no data)
$DAD6: ??            .byte (no data)
$DAD7: ??            .byte (no data)
$DAD8: ??            .byte (no data)
$DAD9: ??            .byte (no data)
$DADA: ??            .byte (no data)
$DADB: ??            .byte (no data)
$DADC: ??            .byte (no data)
$DADD: ??            .byte (no data)
$DADE: ??            .byte (no data)
$DADF: ??            .byte (no data)
$DAE0: ??            .byte (no data)
$DAE1: ??            .byte (no data)
$DAE2: ??            .byte (no data)
$DAE3: ??            .byte (no data)
$DAE4: ??            .byte (no data)
$DAE5: ??            .byte (no data)
$DAE6: ??            .byte (no data)
$DAE7: ??            .byte (no data)
$DAE8: ??            .byte (no data)
$DAE9: ??            .byte (no data)
$DAEA: ??            .byte (no data)
$DAEB: ??            .byte (no data)
$DAEC: ??            .byte (no data)
$DAED: ??            .byte (no data)
$DAEE: ??            .byte (no data)
$DAEF: ??            .byte (no data)
$DAF0: ??            .byte (no data)
$DAF1: ??            .byte (no data)
$DAF2: ??            .byte (no data)
$DAF3: ??            .byte (no data)
$DAF4: ??            .byte (no data)
$DAF5: ??            .byte (no data)
$DAF6: ??            .byte (no data)
$DAF7: ??            .byte (no data)
$DAF8: ??            .byte (no data)
$DAF9: ??            .byte (no data)
$DAFA: ??            .byte (no data)
$DAFB: ??            .byte (no data)
$DAFC: ??            .byte (no data)
$DAFD: ??            .byte (no data)
$DAFE: ??            .byte (no data)
$DAFF: ??            .byte (no data)
$DB00: ??            .byte (no data)
$DB01: ??            .byte (no data)
$DB02: ??            .byte (no data)
$DB03: ??            .byte (no data)
$DB04: ??            .byte (no data)
$DB05: ??            .byte (no data)
$DB06: ??            .byte (no data)
$DB07: ??            .byte (no data)
$DB08: ??            .byte (no data)
$DB09: ??            .byte (no data)
$DB0A: ??            .byte (no data)
$DB0B: ??            .byte (no data)
$DB0C: ??            .byte (no data)
$DB0D: ??            .byte (no data)
$DB0E: ??            .byte (no data)
$DB0F: ??            .byte (no data)
$DB10: ??            .byte (no data)
$DB11: ??            .byte (no data)
$DB12: ??            .byte (no data)
$DB13: ??            .byte (no data)
$DB14: ??            .byte (no data)
$DB15: ??            .byte (no data)
$DB16: ??            .byte (no data)
$DB17: ??            .byte (no data)
$DB18: ??            .byte (no data)
$DB19: ??            .byte (no data)
$DB1A: ??            .byte (no data)
$DB1B: ??            .byte (no data)
$DB1C: ??            .byte (no data)
$DB1D: ??            .byte (no data)
$DB1E: ??            .byte (no data)
$DB1F: ??            .byte (no data)
$DB20: ??            .byte (no data)
$DB21: ??            .byte (no data)
$DB22: ??            .byte (no data)
$DB23: ??            .byte (no data)
$DB24: ??            .byte (no data)
$DB25: ??            .byte (no data)
$DB26: ??            .byte (no data)
$DB27: ??            .byte (no data)
$DB28: ??            .byte (no data)
$DB29: ??            .byte (no data)
$DB2A: ??            .byte (no data)
$DB2B: ??            .byte (no data)
$DB2C: ??            .byte (no data)
$DB2D: ??            .byte (no data)
$DB2E: ??            .byte (no data)
$DB2F: ??            .byte (no data)
$DB30: ??            .byte (no data)
$DB31: ??            .byte (no data)
$DB32: ??            .byte (no data)
$DB33: ??            .byte (no data)
$DB34: ??            .byte (no data)
$DB35: ??            .byte (no data)
$DB36: ??            .byte (no data)