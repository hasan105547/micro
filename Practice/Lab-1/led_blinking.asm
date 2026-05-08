
_main:

;led_blinking.c,3 :: 		void main() {
;led_blinking.c,4 :: 		TRISB = 0x00;   // PORTB as output
	CLRF       TRISB+0
;led_blinking.c,5 :: 		PORTB = 0x00;   // Initialize PORTB = 0
	CLRF       PORTB+0
;led_blinking.c,7 :: 		TRISD = 0xFF;   // PORTD as input
	MOVLW      255
	MOVWF      TRISD+0
;led_blinking.c,8 :: 		PORTD = 0x00;   // Clear PORTD
	CLRF       PORTD+0
;led_blinking.c,10 :: 		while(1) {
L_main0:
;led_blinking.c,12 :: 		if (PORTD.F0 == 1) {
	BTFSS      PORTD+0, 0
	GOTO       L_main2
;led_blinking.c,13 :: 		Delay_ms(20);  // small debounce
	MOVLW      52
	MOVWF      R12+0
	MOVLW      241
	MOVWF      R13+0
L_main3:
	DECFSZ     R13+0, 1
	GOTO       L_main3
	DECFSZ     R12+0, 1
	GOTO       L_main3
	NOP
	NOP
;led_blinking.c,14 :: 		if (PORTD.F0 == 1) {
	BTFSS      PORTD+0, 0
	GOTO       L_main4
;led_blinking.c,15 :: 		flag = !flag;            // toggle ON/OFF
	MOVF       _flag+0, 0
	MOVLW      1
	BTFSS      STATUS+0, 2
	MOVLW      0
	MOVWF      _flag+0
;led_blinking.c,16 :: 		while(PORTD.F0 == 1);   // wait until release
L_main5:
	BTFSS      PORTD+0, 0
	GOTO       L_main6
	GOTO       L_main5
L_main6:
;led_blinking.c,17 :: 		}
L_main4:
;led_blinking.c,18 :: 		}
L_main2:
;led_blinking.c,21 :: 		if(flag == 1) {
	MOVF       _flag+0, 0
	XORLW      1
	BTFSS      STATUS+0, 2
	GOTO       L_main7
;led_blinking.c,22 :: 		PORTB.F0 = 1;
	BSF        PORTB+0, 0
;led_blinking.c,23 :: 		PORTB.F1 = 0;
	BCF        PORTB+0, 1
;led_blinking.c,24 :: 		Delay_ms(300);   // very small delay
	MOVLW      4
	MOVWF      R11+0
	MOVLW      12
	MOVWF      R12+0
	MOVLW      51
	MOVWF      R13+0
L_main8:
	DECFSZ     R13+0, 1
	GOTO       L_main8
	DECFSZ     R12+0, 1
	GOTO       L_main8
	DECFSZ     R11+0, 1
	GOTO       L_main8
	NOP
	NOP
;led_blinking.c,26 :: 		PORTB.F0 = 0;
	BCF        PORTB+0, 0
;led_blinking.c,27 :: 		PORTB.F1 = 1;
	BSF        PORTB+0, 1
;led_blinking.c,28 :: 		Delay_ms(300);   // very small delay
	MOVLW      4
	MOVWF      R11+0
	MOVLW      12
	MOVWF      R12+0
	MOVLW      51
	MOVWF      R13+0
L_main9:
	DECFSZ     R13+0, 1
	GOTO       L_main9
	DECFSZ     R12+0, 1
	GOTO       L_main9
	DECFSZ     R11+0, 1
	GOTO       L_main9
	NOP
	NOP
;led_blinking.c,29 :: 		}
	GOTO       L_main10
L_main7:
;led_blinking.c,31 :: 		PORTB.F0 = 0;
	BCF        PORTB+0, 0
;led_blinking.c,32 :: 		PORTB.F1 = 0;
	BCF        PORTB+0, 1
;led_blinking.c,33 :: 		}
L_main10:
;led_blinking.c,34 :: 		}
	GOTO       L_main0
;led_blinking.c,35 :: 		}
L_end_main:
	GOTO       $+0
; end of _main
