; ===============================
;  ATmega2560 - 3 Digit 7-Segment
;  999 → 000 Reverse Counter
; ===============================

.INCLUDE "m2560def.inc"

; -------------------------------
;   PROGRAM START VECTOR
; -------------------------------
.CSEG
.ORG 0x0000
    RJMP RESET

; -------------------------------
;   7-SEGMENT TABLE (No Warning)
; -------------------------------
.ORG 0x0200          ; hizalama sorunu yok
SEG_TAB:
    .DB 0x7E,0x30,0x6D,0x79,0x33,0x5B,0x5F,0x70,0x7F,0x7B

; -------------------------------
;   RESET ROUTINE
; -------------------------------
RESET:
    ; PORTA → Segment çıkışları
    ldi r16, 0xFF
    out DDRA, r16

    ; PORTC → Digit seçim pinleri (PC0-PC2)
    ldi r16, 0x07
    out DDRC, r16

    ; Sayaç değerlerini başlat (999)
    ldi r22, 9      ; yüzler
    ldi r21, 9      ; onlar
    ldi r20, 9      ; birler

    ldi r24, 30     ; multiplex hız sayacı

; -------------------------------
;   MAIN LOOP
; -------------------------------
MAIN:

; ------ Birler ------
    ldi r23, 0
    rcall DISPLAY_DIGIT

; ------ Onlar ------
    ldi r23, 1
    rcall DISPLAY_DIGIT

; ------ Yüzler ------
    ldi r23, 2
    rcall DISPLAY_DIGIT

; ------ Multiplex sayaç ------
    dec r24
    brne MAIN
    ldi r24, 30

; ------ GERI SAYIM ------
    dec r20         ; birler--

    cpi r20, 0xFF   ; -1 olduysa
    brne MAIN

; ---- Onlar hanesi ----
    ldi r20, 9
    dec r21

    cpi r21, 0xFF
    brne MAIN

; ---- Yüzler hanesi ----
    ldi r21, 9
    dec r22

    cpi r22, 0xFF
    brne MAIN

; ---- 000 → 999 reset ----
    ldi r22, 9
    ldi r21, 9
    ldi r20, 9
    rjmp MAIN


; ======================================
;   DISPLAY_DIGIT  (Multiplex routine)
;   r23 = aktif digit (0,1,2)
; ======================================
DISPLAY_DIGIT:

    ; Segment tablosuna erişim
    ldi ZH, high(SEG_TAB)
    ldi ZL, low(SEG_TAB)

    ; Hangi hanenin değeri?
    mov r30, r20         ; default birler

    cpi r23, 1
    brne chk_hundred
    mov r30, r21

chk_hundred:
    cpi r23, 2
    brne load_seg
    mov r30, r22

load_seg:
    add ZL, r30
    adc ZH, __zero_reg__
    ld  r16, Z
    out PORTA, r16

    ; ----------------------
    ; Digit seçme
    ; ----------------------
    cbi PORTC, 0
    cbi PORTC, 1
    cbi PORTC, 2

    sbi PORTC, 0
    cpi r23, 0
    breq do_delay
    cbi PORTC, 0

    sbi PORTC, 1
    cpi r23, 1
    breq do_delay
    cbi PORTC, 1

    sbi PORTC, 2
    cpi r23, 2
    breq do_delay
    cbi PORTC, 2

do_delay:
    rcall DELAY

    cbi PORTC, 0
    cbi PORTC, 1
    cbi PORTC, 2

    ret



; ======================================
;               DELAY
; ======================================
DELAY:
    push r16
    push r17
    push r18

    ldi r17, 72

outer_delay:
    ldi r18, 73
inner_delay:
    dec r18
    brne inner_delay

    dec r17
    brne outer_delay

    pop r18
    pop r17
    pop r16
    ret
