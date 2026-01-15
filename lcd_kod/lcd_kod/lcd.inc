;-------------------------------------------------------
setupLCD:
	LDI	 R16,0x33		
	CALL CMNDWRT		
	CALL DELAY_2ms		
	LDI	 R16,0x32		
	CALL CMNDWRT		
	CALL DELAY_2ms		
	LDI	 R16,0x28	; Function set	
	CALL CMNDWRT		
	CALL DELAY_2ms		
	LDI	 R16,0x0C	; Display On/Off control
	CALL CMNDWRT		
	LDI	 R16,0x01	; Clear display command	
	CALL CMNDWRT		
	CALL DELAY_2ms		
	LDI	 R16,0x06	; Entry mode set	
	CALL CMNDWRT
	RET

;-------------------------------------------------------
CLEARLCD:
	LDI	 R16,0x01		
	CALL CMNDWRT		
	CALL DELAY_2ms
	RET

;-------------------------------------------------------
LCDGOTO:
	CALL CMNDWRT
	RET

;-------------------------------------------------------
DATAWRT:
	MOV	R27,R16
	ANDI R27,0xF0
	SBR  R27, (1<<LCD_RS)
	SBR  R27, (1<<LCD_EN)
	OUT  LCD_CPRT,R27
	CALL SDELAY				
	SBR  R27, (1<<LCD_RS)
	CBR  R27, (1<<LCD_EN)
	OUT	 LCD_CPRT,R27

	MOV	 R27,R16
	SWAP R27				
	ANDI R27,0xF0			
	SBR  R27, (1<<LCD_RS)
	SBR  R27, (1<<LCD_EN)
	OUT	 LCD_CPRT,R27
	CALL SDELAY				
	SBR  R27, (1<<LCD_RS)
	CBR  R27, (1<<LCD_EN)
	OUT	 LCD_CPRT,R27	
	
	CALL DELAY_100us		
	RET
	
;-------------------------------------------------------
CMNDWRT:
	PUSH R27						
	MOV	 R27,R16
	ANDI R27,0xF0
	CBR  R27, (1<<LCD_RS)
	SBR  R27, (1<<LCD_EN)
	OUT	 LCD_CPRT,R27	
	CALL SDELAY				
	CBR  R27, (1<<LCD_RS)
	CBR  R27, (1<<LCD_EN)
	OUT	 LCD_CPRT,R27	
	CALL DELAY_100us

	MOV	 R27,R16
	SWAP R27				
	ANDI R27,0xF0			
	CBR  R27, (1<<LCD_RS)
	SBR  R27, (1<<LCD_EN)
	OUT	 LCD_CPRT,R27	
	CALL SDELAY				
	CBR  R27, (1<<LCD_RS)
	CBR  R27, (1<<LCD_EN)
	OUT	 LCD_CPRT,R27	
	CALL DELAY_100us
	POP R27		
	RET

;-------------------------------------------------------
SDELAY:	NOP
	NOP
	RET

;-------------------------------------------------------
DELAY_100us:
	PUSH R17
	NOP
	NOP
	LDI	 R17,106
DR0:	
	CALL SDELAY
	DEC	 R17
	BRNE DR0
	POP	 R17
	RET

;-------------------------------------------------------
DELAY_2ms:
	PUSH R17
	PUSH R18
	LDI	 R17,19
LDR0:	
	CALL DELAY_100US
	LDI	 R18,16
LDR1:
	NOP
	NOP
	DEC	 R18
	BRNE LDR1
	DEC	 R17
	BRNE LDR0
	POP	 R18
	POP	 R17
	RET

;-------------------------------------------------------
DELAY_100ms:
	PUSH R17
	LDI	 R17,50
DR1:	
	CALL DELAY_2ms
	DEC	 R17
	BRNE DR1
	POP R17
	ret

;-------------------------------------------------------

