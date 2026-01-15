   ldi r16, 0xFF
   out DDRA, r16
   ldi r16, 0x0F
   out DDRC, r16
main: 
   ldi r16, 0xff
   out PORTA, r16
   sbi PORTC, 0
   call wait
   cbi PORTC, 0
   ldi r16, 0x4F
   out PORTA, r16
   sbi PORTC, 1
   call wait
   cbi PORTC, 1
   //rjmp main

   ldi r17, 0xff
   out PORTA, r17
   sbi PORTC, 0
   call wait
   cbi PORTC, 0
   ldi r17,  0x3D 
   out PORTA, r17
   sbi PORTC, 2
   call wait
   cbi PORTC, 2
   //rjmp main

   ldi r18, 0xff
   out PORTA, r18
   sbi PORTC, 0
   call wait
   cbi PORTC, 0
   ldi r18,0x15
   out PORTA, r18
   sbi PORTC, 3
   call wait
   cbi PORTC, 3
   rjmp main

wait:          
    push r16     
    push r17       
    push r18     

    ldi  r17, 72

outer_delay:
    ldi  r18, 73

inner_delay:
    dec  r18
    brne inner_delay

    dec  r17 
    brne outer_delay    

    pop  r18      
    pop  r17      
    pop  r16
	    
    ret
