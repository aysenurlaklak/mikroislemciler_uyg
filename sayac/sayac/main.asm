ldi r16, 0xFF
   out DDRA, r16
   ldi r16, 0x0F
   out DDRC, r16
   ldi r20, 0
   ldi r21, 0
   ldi r22, 0
   ldi r24, 30
main: 
   ldi r23, 0
   cpi r20, 0
   breq main_sayi0
   cpi r20, 1
   breq main_sayi1
   cpi r20, 2
   breq main_sayi2
   cpi r20, 3
   breq main_sayi3
   cpi r20, 4
   breq main_sayi4
   cpi r20, 5
   breq main_sayi5
   cpi r20, 6
   breq main_sayi6
   cpi r20, 7
   breq main_sayi7
   cpi r20, 8
   breq main_sayi8
   cpi r20, 9
   breq main_sayi9
   rjmp first          

main_sayi0:
   rjmp sayi0
main_sayi1:
   rjmp sayi1
main_sayi2:
   rjmp sayi2
main_sayi3:
   rjmp sayi3
main_sayi4:
   rjmp sayi4
main_sayi5:
   rjmp sayi5
main_sayi6:
   rjmp sayi6
main_sayi7:
   rjmp sayi7
main_sayi8:
   rjmp sayi8
main_sayi9:
   rjmp sayi9

first:   
   sbi PORTC, 3
   call delay
   call delay
   call delay
   cbi PORTC, 3

   ldi r23, 1
   cpi r21, 0
   breq first_sayi0
   cpi r21, 1
   breq first_sayi1
   cpi r21, 2
   breq first_sayi2
   cpi r21, 3
   breq first_sayi3
   cpi r21, 4
   breq first_sayi4
   cpi r21, 5
   breq first_sayi5
   cpi r21, 6
   breq first_sayi6
   cpi r21, 7
   breq first_sayi7
   cpi r21, 8
   breq first_sayi8
   cpi r21, 9
   breq first_sayi9
   rjmp second

first_sayi0:
   rjmp sayi0
first_sayi1:
   rjmp sayi1
first_sayi2:
   rjmp sayi2
first_sayi3:
   rjmp sayi3
first_sayi4:
   rjmp sayi4
first_sayi5:
   rjmp sayi5
first_sayi6:
   rjmp sayi6
first_sayi7:
   rjmp sayi7
first_sayi8:
   rjmp sayi8
first_sayi9:
   rjmp sayi9

second:
   sbi PORTC, 2
   call delay
   call delay
   call delay
   cbi PORTC, 2

   ldi r23, 2
   cpi r22, 0
   breq second_sayi0
   cpi r22, 1
   breq second_sayi1
   cpi r22, 2
   breq second_sayi2
   cpi r22, 3
   breq second_sayi3
   cpi r22, 4
   breq second_sayi4
   cpi r22, 5
   breq second_sayi5
   cpi r22, 6
   breq second_sayi6
   cpi r22, 7
   breq second_sayi7
   cpi r22, 8
   breq second_sayi8
   cpi r22, 9
   breq second_sayi9
   rjmp third

second_sayi0:
   rjmp sayi0
second_sayi1:
   rjmp sayi1
second_sayi2:
   rjmp sayi2
second_sayi3:
   rjmp sayi3
second_sayi4:
   rjmp sayi4
second_sayi5:
   rjmp sayi5
second_sayi6:
   rjmp sayi6
second_sayi7:
   rjmp sayi7
second_sayi8:
   rjmp sayi8
second_sayi9:
   rjmp sayi9

third:
   sbi PORTC, 1
   call delay
   call delay
   call delay
   cbi PORTC, 1

   dec r24
   brne jmp_to_main

   ldi r24, 30
   inc r20
   cpi r20, 10
   breq incr21
   rjmp main

jmp_to_main:
	rjmp main

incr21:
   inc r21
   ldi r20, 0
   cpi r21, 10
   breq incr22
   rjmp main

incr22:
   inc r22
   ldi r21, 0
   cpi r22, 10
   breq reset
   rjmp main

reset:
   ldi r22, 0
   rjmp main
	
sayi0:
   ldi r16, 0x7E
   out PORTA, r16
   rjmp return_logic

sayi1:
   ldi r16, 0x30
   out PORTA, r16
   rjmp return_logic

sayi2:
   ldi r16, 0x6D
   out PORTA, r16
   rjmp return_logic

sayi3:
   ldi r16, 0x79
   out PORTA, r16
   rjmp return_logic

sayi4:
   ldi r16, 0x33
   out PORTA, r16
   rjmp return_logic

sayi5:
   ldi r16, 0x5B
   out PORTA, r16
   rjmp return_logic

sayi6:
   ldi r16, 0x5F
   out PORTA, r16
   rjmp return_logic

sayi7:
   ldi r16, 0x70
   out PORTA, r16
   rjmp return_logic

sayi8:
   ldi r16, 0x7F
   out PORTA, r16
   rjmp return_logic

sayi9:
   ldi r16, 0x7B
   out PORTA, r16
   rjmp return_logic

return_logic:
   cpi r23, 0
   breq rl_first
   cpi r23, 1
   breq rl_second
   rjmp third   

rl_first:
   rjmp first   
rl_second:
   rjmp second     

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

delay:          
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