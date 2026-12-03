; changes in KB901AA to KB9SN233
;
; Hans Otten, 2026
; 
; Changes are:
; - BEQ/BNE bug fixed 
; - hypertape instaed of KIM-1 monitor SAVE option added 
;;
; From pagetable:
; BUG: The beq/bne L2AF8 below is supposed
; to be always taken. For this to happen,
; the last load must be a 0 for beq
; and != 0 for bne. The original Microsoft
; code had ldx/ldy/bne here, which was only
; correct for a non-ZP INPUTBUFFER. Commodore
; fixed it in CBMBASIC V1 by swapping the
; ldx and the ldy. It was broken on KIM,
; but okay on APPLE and CBM2, because
; these used a non-ZP INPUTBUFFER.
; Microsoft fixed this somewhere after KIM
; and before MICROTAN, by using beq instead
; of bne in the ZP case.
; 
;   D0 -> F0   BNE -> BEQ 
;   
			  .ORG $2AEE
			  .BYTE	$F0		; BEQ patch
; 
; added install routines
;
			  .ORG $4261
; 			  
; Add hypertape instead of KIM monitor to save files
;		  
; hypertape to copy to $0200 or $0300
;
; same as hypertape in First Book of KIM , template to patch and move
;
; note this has to be exactly at location $4261 for the patches below to work
; this should be relative instead of absolute
;
L4261         LDA #$AD
              STA $17EC
              JSR $1932
              LDA #$27
              STA $F5
              LDA #$BF
              STA $1743
              LDX #$FF
              LDA #$16
              JSR $0261
              LDA #$2A
              JSR $0288
              LDA $17F9
              JSR $0270
              LDA $17F5
              JSR $026D
              LDA $17F6
              JSR $026D
L4290         JSR $17EC
              JSR $026D
              JSR $19EA
              LDA $17ED
L429C         CMP $17F7
              LDA $17EE
              SBC $17F8
              BCC L4290
              LDA #$2F
              JSR $0288
              LDA $17E7
              JSR $0270
              LDA $17E8
              JSR $0270
              LDX #$02
              LDA #$04
              JSR $0261
              JMP $02C2
              STX $F1
L42C4         PHA
              JSR $0288
              PLA
              DEC $F1
              BNE L42C4
              RTS

              JSR $194C
              PHA
              LSR A
              LSR A
              LSR A
              LSR A
              JSR $027D
              PLA
              JSR $027D
              RTS
              AND #$0F
              CMP #$0A
              CLC
              BMI L42E7
              ADC #$07
L42E7         ADC #$30
              LDY #$07
              STY $F2
L42ED         LDY #$02
              STY $F3
L42F1         LDX $02BE,Y
              PHA
L42F5         BIT $1747
              BPL L42F5
              LDA $02BF,Y
              STA $1744
              LDA $F5
              EOR #$80
              STA $1742
              STA $F5
              DEX
              BNE L42F5
              PLA
              DEC $F3
              BEQ L4316
              BMI L431A
              LSR A
              BCC L42F1
L4316         LDY #$00
              BEQ L42F1
L431A         DEC $F2
              BPL L42ED
              RTS
HTAB    		.BYTE   $02, $C3, $03, $7E ;02BE 02 C3 03 7E
       		  JSR $1E8C
			  CLI
			  RTS
			  ;
; end of hypertape
;

; move hyper tape to 0200 or 0300
				
MOVE          LDX #$00
L432A         LDA $4261,X
              STA $0200,X
              INX
              CPX #$C7
              BNE L432A
              LDA #$20
              STA $275C
              JMP $4065		; old cold start of Basic


              LDA #$02		; hypertape at $0200
              JMP L4344
;			  
              LDA #$03		; hypertape at $0300
; 			  
L4344         STA $275E		; patch page number in high Basic call (which was $1800)
              STA $432F		; patch page nummer in move routine
;
; patch hypertape with page number ;
;			  
              STA $4278
              STA $427D
              STA $4283
              STA $4289
              STA $428F
              STA $4295
              STA $42AB
              STA $42B1
              STA $42B7
              STA $42BE
              STA $42C7
              STA $42D8
              STA $42DC
              STA $42F3
              STA $42FC
              STA $42C1
              JMP MOVE			; move hypertape to 0200 or 0300
; 
; unused byte, added to dump being one too many
;			  
			  .BYTE $83
 
			  .END