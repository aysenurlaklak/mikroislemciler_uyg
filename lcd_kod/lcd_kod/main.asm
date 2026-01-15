.EQU	LCD_CPRT = PORTA 	
.EQU	LCD_CDDR = DDRA		
.EQU	LCD_RS = 0
.EQU	LCD_EN = 1
.EQU	LINE1 = 0x80
.EQU	LINE2 = 0xC0
.EQU	LINE3 = 0x90
.EQU	LINE4 = 0xD0

.org 0
jmp setup
.org 0x80

YEAR:    .DB "2025",0
APP:     .DB "Uygulama-3",0
; Sondaki 0 a dikkat, NULL deger olarak ekliyoruz

.include "lcd.inc"

setup:
	ldi r16, 0xFF
	out DDRA, r16

	call DELAY_100ms
	call setupLCD
	call CLEARLCD

	; 3. satıra "2025"
	LDI  R16, LINE3
	call LCDGOTO
	call writeYEAR

	; 4. satıra "Uygulama-3"
	LDI  R16, LINE4
	call LCDGOTO
	call writeAPP


;-------------------------------------------------------
mainloop:
	rjmp mainloop


;-------------------------------------------------------
writeYEAR:
	LDI ZH, HIGH(YEAR<<1)
	LDI ZL, LOW(YEAR<<1)
Y1:
	LPM  R16, Z+
	CPI  R16, 0
	BREQ Y2
	CALL DATAWRT
	RJMP Y1
Y2:
	RET


writeAPP:
	LDI ZH, HIGH(APP<<1)
	LDI ZL, LOW(APP<<1)
A1:
	LPM  R16, Z+
	CPI  R16, 0
	BREQ A2
	CALL DATAWRT
	RJMP A1
A2:
	RET

L1:
	LPM  R16, Z+	; program hafizasindan Z ile adresi verilen datayi register a aktarmayi saglar
	CPI  R16, 0
	BREQ L2
	CALL DATAWRT
	rjmp L1
L2:
	RET


