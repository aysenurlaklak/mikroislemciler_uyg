;===========================================================
;  3 LED'İN SAĞA-SOLA KAYDIĞI PROGRAM (ATmega2560)
;===========================================================

.include "m2560def.inc"     ; ATmega2560 için tanım dosyası

.org 0x0000                 ; Programın başlangıç adresi
    rjmp main               ; Ana programa git

;-----------------------------------------------------------
;  ANA PROGRAM
;-----------------------------------------------------------
main:
    ; PORTA çıkış olarak ayarlanıyor
    ldi r16, 0xFF           ; 1111 1111 -> tüm pinler output
    out DDRA, r16           ; DDRA'ya yaz

    ; Başlangıçta 3 LED yanık (sağdan sola hareket başlayacak)
    ldi r16, 0x07           ; 0000 0111

;-----------------------------------------------------------
;  SOLA DOĞRU KAYDIRMA
;-----------------------------------------------------------
move_left:
    out PORTA, r16          ; LED'leri yak
    call wait               ; Bir süre bekle
    LSL r16                 ; sola kaydır
    BRCC move_left          ; taşıma yoksa devam et (henüz bitmediyse)
    
    ; En sola ulaşıldı -> şimdi sağa dön
    ldi r16, 0xE0           ; 1110 0000

;-----------------------------------------------------------
;  SAĞA DOĞRU KAYDIRMA
;-----------------------------------------------------------
move_right:
    out PORTA, r16
    call wait
    LSR r16                 ; sağa kaydır
    cpi r16, 0x07           ; tekrar en sağa gelindi mi?
    brne move_right         ; gelinmediyse devam et
    
    rjmp move_left          ; döngüye geri dön

;-----------------------------------------------------------
;  BEKLEME ALT PROGRAMI
;-----------------------------------------------------------
wait:
    push r16
    push r17
    push r18

    ldi r16, 0x08           ; döngü sayacı 1
    ldi r17, 0x00           ; döngü sayacı 2
    ldi r18, 0x00           ; döngü sayacı 3

wait_loop:
    dec r18
    brne wait_loop
    dec r17
    brne wait_loop
    dec r16
    brne wait_loop

    pop r18
    pop r17
    pop r16
    ret
