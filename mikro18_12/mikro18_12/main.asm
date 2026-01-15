ldi r20, 0x7E //0
   sts 0x200, r20
   ldi r20, 0x30 //1
   sts 0x201, r20
   ldi r20, 0x6D //2
   sts 0x202, r20
   ldi r20, 0x79 //3
   sts 0x203, r20
   ldi r20, 0x33 //4
   sts 0x204, r20
   ldi r20, 0x5B //5
   sts 0x205, r20
   ldi r20, 0x5F //6
   sts 0x206, r20
   ldi r20, 0x70 //7
   sts 0x207, r20
   ldi r20, 0x7F //8
   sts 0x208, r20
   ldi r20, 0x7B //9
   sts 0x209, r20

   ldi r16, 0xFF
   out DDRA, r16
   ldi r16, 0x0F
   out DDRC, r16
   ldi r26, 0x00 //XL DISP1 adres LOW
   ldi r27, 0x02 //XH DISP1 adres HIGH
   ldi r28, 0x00 //YL DISP2 adres LOW
   ldi r29, 0x02 //YH DISP2 adres HIGH
   ldi r30, 0x00 //ZL DISP3 adres LOW
   ldi r31, 0x02 //ZH DISP3 adres HIGH
   ld r16, x+
   ld r17, y+
   ld r18, z+
   cbi DDRB,4		
   sbi PORTB,4		

   sbi DDRB,0		
   cbi PORTB,0	
L3:
   call wait	
main:
   sbis PINB, 4
   RJMP BUTON1
   call refreshDisplays
   call controlCounterRate
   rjmp main
BUTON1:
	call wait
L2:
	call refreshDisplays
	sbis PINB, 4
	RJMP L3
	RJMP L2

refreshDisplays: 
   out PORTA, r18
   sbi PORTC, 3
   call wait
   call wait
   call wait
   call wait
   cbi PORTC, 3
   out PORTA, r17
   sbi PORTC, 2
   call wait
   call wait
   call wait
   call wait
   cbi PORTC, 2
   out PORTA, r16
   sbi PORTC, 1
   call wait
   call wait
   call wait
   call wait
   cbi PORTC, 1
   ret

controlCounterRate:
   inc r19
   cpi r19, 200/6
   brne exitTimerRate
   clr r19
   call increaseCount
exitTimerRate:
   ret
   


increaseCount:
   cpi r18, 0x7B
   breq arttirOnlar
   ld r18, z+
   rjmp exit
arttirOnlar:
   ldi r30, 0x00 //ZL --> reset DISP3 to 0
   ldi r31, 0x02 //ZH
   ld r18, z+  
   cpi r17, 0x7B
   breq arttirYuzler
   ld r17, y+
   rjmp exit
arttirYuzler:
   ldi r28, 0x00 //YL--> reset DISP2 to 0
   ldi r29, 0x02 //YH
   ld r17, y+
   cpi r16, 0x7B  
   brne increaseExit
   ldi r26, 0x00 //XL--> reset DISP1 to 0
   ldi r27, 0x02 //XH
increaseExit:
   ld r16, x+
exit:
   ret   
   

wait:          
   push r16    
   push r17
   ldi r16,0x0B
   ldi r17,0x5D
_w0:
   dec r17     
   brne _w0    
   dec r16     
   brne _w0    

   pop r17     
   pop r16        
   ret