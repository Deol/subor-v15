; ---- $87BA APU sequencer @ $87BA ----
$87BA: 48           PHA
$87BB: A9 01        LDA #01
$87BD: 85 7B        STA $7B
$87BF: A5 7B        LDA $7B
$87C1: D0 FC        BNE $87BF
$87C3: 68           PLA
$87C4: 60           RTS
$87C5: A9 01        LDA #01
$87C7: 85 7B        STA $7B
$87C9: A5 7B        LDA $7B
$87CB: D0 FC        BNE $87C9
$87CD: 60           RTS
$87CE: 60           RTS
$87CF: A9 00        LDA #00
$87D1: 85 96        STA $96
$87D3: 20 F0 87     JSR $87F0      ; -> $87F0
$87D6: 20 8D 88     JSR $888D      ; -> $888D
$87D9: 20 2A 89     JSR $892A      ; -> $892A
$87DC: 20 DE 89     JSR $89DE      ; -> $89DE
$87DF: 20 92 8A     JSR $8A92      ; -> $8A92
$87E2: 20 82 8B     JSR $8B82      ; -> $8B82
$87E5: 20 62 8D     JSR $8D62      ; -> $8D62
$87E8: 20 72 8C     JSR $8C72      ; -> $8C72
$87EB: A9 00        LDA #00
$87ED: 85 A3        STA $A3
$87EF: 60           RTS
$87F0: 20 00 80     JSR $8000      ; -> $8000
$87F3: A5 0C        LDA $0C
$87F5: C9 08        CMP #08
$87F7: F0 3A        BEQ $8833
$87F9: 38           SEC
$87FA: E9 02        SBC #02
$87FC: 85 A8        STA $A8
$87FE: A6 90        LDX $90
$8800: CA           DEX
$8801: BD 00 04     LDA $0400,X
$8804: C5 91        CMP $91
$8806: F0 11        BEQ $8819
$8808: A5 A8        LDA $A8
$880A: C9 08        CMP #08
$880C: F0 25        BEQ $8833
$880E: CA           DEX
$880F: A5 A8        LDA $A8
$8811: 38           SEC
$8812: E9 02        SBC #02
$8814: 85 A8        STA $A8
$8816: 4C 01 88     JMP $8801      ; -> $8801
$8819: 86 93        STX $93
$881B: E8           INX
$881C: E4 90        CPX $90
$881E: F0 13        BEQ $8833
$8820: BD 00 04     LDA $0400,X
$8823: C9 00        CMP #00
$8825: F0 0C        BEQ $8833
$8827: E8           INX
$8828: E4 90        CPX $90
$882A: D0 F4        BNE $8820
$882C: A9 01        LDA #01
$882E: 85 96        STA $96
$8830: 20 34 88     JSR $8834      ; -> $8834
$8833: 60           RTS
$8834: A5 9B        LDA $9B
$8836: C9 00        CMP #00
$8838: D0 01        BNE $883B
$883A: 60           RTS
$883B: E6 93        INC $93
$883D: A5 A8        LDA $A8
$883F: 18           CLC
$8840: 69 02        ADC #02
$8842: 85 A8        STA $A8
$8844: 20 F6 86     JSR $86F6      ; -> $86F6
$8847: A5 9C        LDA $9C
$8849: C9 00        CMP #00
$884B: F0 29        BEQ $8876
$884D: A2 FA        LDX #FA
$884F: 20 70 91     JSR $9170      ; -> $9170
$8852: 20 00 80     JSR $8000      ; -> $8000
$8855: A5 A8        LDA $A8
$8857: 85 0C        STA $0C
$8859: A9 00        LDA #00
$885B: 85 A5        STA $A5
$885D: A5 91        LDA $91
$885F: C9 01        CMP #01
$8861: F0 04        BEQ $8867
$8863: A9 01        LDA #01
$8865: 85 A5        STA $A5
$8867: 20 45 87     JSR $8745      ; -> $8745
$886A: A5 A5        LDA $A5
$886C: 85 14        STA $14
$886E: 20 BA 87     JSR $87BA      ; -> $87BA
$8871: A2 32        LDX #32
$8873: 20 70 91     JSR $9170      ; -> $9170
$8876: A6 93        LDX $93
$8878: A5 91        LDA $91
$887A: 9D 00 04     STA $0400,X
$887D: A5 A8        LDA $A8
$887F: 18           CLC
$8880: 69 02        ADC #02
$8882: 85 A8        STA $A8
$8884: E6 93        INC $93
$8886: A5 93        LDA $93
$8888: C5 90        CMP $90
$888A: D0 BB        BNE $8847
$888C: 60           RTS
$888D: 20 00 80     JSR $8000      ; -> $8000
$8890: A5 0C        LDA $0C
$8892: C9 16        CMP #16
$8894: F0 3A        BEQ $88D0
$8896: 18           CLC
$8897: 69 02        ADC #02
$8899: 85 A8        STA $A8
$889B: A6 90        LDX $90
$889D: E8           INX
$889E: BD 00 04     LDA $0400,X
$88A1: C5 91        CMP $91
$88A3: F0 11        BEQ $88B6
$88A5: A5 A8        LDA $A8
$88A7: C9 16        CMP #16
$88A9: F0 25        BEQ $88D0
$88AB: E8           INX