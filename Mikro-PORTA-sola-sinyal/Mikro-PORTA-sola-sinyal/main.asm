.org 0
   rjmp main

main:
   ldi r16,0xFF         ; PORTA çıkış
   out DDRA,r16
   ldi r16,0x80         ; Başlangıçta en soldaki LED yanacak (1000 0000)

mainloop:
   SEC                  ; Carry=1 (güvenli başlatma)
   ROR r16              ; Sağa kaydır (Right Rotate)
   out PORTA,r16        ; LED’leri yak
   call wait            ; Bekleme
   sbis PORTA,0         ; Eğer en sağ bit henüz 1 değilse
   rjmp mainloop        ; sağa kaydırmaya devam et

L1:
   CLR r16              ; Tüm LED'leri söndür
   out PORTA,r16
   call wait
   call wait
   call wait
   rjmp main            ; Baştan başlat


wait:
   push r16
   push r17
   push r18

   ldi r16,0x06
   ldi r17,0x00
   ldi r18,0x00
_w0:
   dec r18
   brne _w0
   dec r17
   brne _w0
   dec r16
   brne _w0

   pop r18
   pop r17
   pop r16
   ret
