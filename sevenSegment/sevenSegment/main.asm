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
   ldi r16, 0x30
   out PORTA, r16
   sbi PORTC, 1
   call wait
   cbi PORTC, 1
   rjmp main

wait:          
   push r16    
   
   ldi r16,0x40
   ldi r17,0x00
   ldi r18,0x00
_w0:
   dec r18     
   brne _w0    
   dec r17     
   brne _w0    
   dec r16     
   brne _w0    

   pop r16     
   
   ret  