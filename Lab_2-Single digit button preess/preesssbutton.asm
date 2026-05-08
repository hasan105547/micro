
_main:

;preesssbutton.c,3 :: 		void main() {
;preesssbutton.c,4 :: 		int i = 0;
	CLRF       main_i_L0+0
	CLRF       main_i_L0+1
;preesssbutton.c,5 :: 		TRISB = 0x00;
	CLRF       TRISB+0
;preesssbutton.c,6 :: 		TRISD = 0xFF;
	MOVLW      255
	MOVWF      TRISD+0
;preesssbutton.c,8 :: 		while (1) {
L_main0:
;preesssbutton.c,9 :: 		portb = array[i];
	MOVF       main_i_L0+0, 0
	ADDLW      _array+0
	MOVWF      FSR
	MOVF       INDF+0, 0
	MOVWF      PORTB+0
;preesssbutton.c,11 :: 		if (portd.f0 == 0xFF) {
	BTFSS      PORTD+0, 0
	GOTO       L_main2
;preesssbutton.c,12 :: 		delay_ms(200);
	MOVLW      3
	MOVWF      R11+0
	MOVLW      8
	MOVWF      R12+0
	MOVLW      119
	MOVWF      R13+0
L_main3:
	DECFSZ     R13+0, 1
	GOTO       L_main3
	DECFSZ     R12+0, 1
	GOTO       L_main3
	DECFSZ     R11+0, 1
	GOTO       L_main3
;preesssbutton.c,13 :: 		if (portd.f0 == 0xFF) {
	BTFSS      PORTD+0, 0
	GOTO       L_main4
;preesssbutton.c,14 :: 		if (i < 9)
	MOVLW      128
	XORWF      main_i_L0+1, 0
	MOVWF      R0+0
	MOVLW      128
	SUBWF      R0+0, 0
	BTFSS      STATUS+0, 2
	GOTO       L__main11
	MOVLW      9
	SUBWF      main_i_L0+0, 0
L__main11:
	BTFSC      STATUS+0, 0
	GOTO       L_main5
;preesssbutton.c,15 :: 		i++;
	INCF       main_i_L0+0, 1
	BTFSC      STATUS+0, 2
	INCF       main_i_L0+1, 1
L_main5:
;preesssbutton.c,16 :: 		}
L_main4:
;preesssbutton.c,17 :: 		}
L_main2:
;preesssbutton.c,19 :: 		if (portd.f1 == 0xFF) {
	BTFSS      PORTD+0, 1
	GOTO       L_main6
;preesssbutton.c,20 :: 		delay_ms(200);
	MOVLW      3
	MOVWF      R11+0
	MOVLW      8
	MOVWF      R12+0
	MOVLW      119
	MOVWF      R13+0
L_main7:
	DECFSZ     R13+0, 1
	GOTO       L_main7
	DECFSZ     R12+0, 1
	GOTO       L_main7
	DECFSZ     R11+0, 1
	GOTO       L_main7
;preesssbutton.c,21 :: 		if (portd.f1 == 0xFF) {
	BTFSS      PORTD+0, 1
	GOTO       L_main8
;preesssbutton.c,22 :: 		if (i > 0)
	MOVLW      128
	MOVWF      R0+0
	MOVLW      128
	XORWF      main_i_L0+1, 0
	SUBWF      R0+0, 0
	BTFSS      STATUS+0, 2
	GOTO       L__main12
	MOVF       main_i_L0+0, 0
	SUBLW      0
L__main12:
	BTFSC      STATUS+0, 0
	GOTO       L_main9
;preesssbutton.c,23 :: 		i--;
	MOVLW      1
	SUBWF      main_i_L0+0, 1
	BTFSS      STATUS+0, 0
	DECF       main_i_L0+1, 1
L_main9:
;preesssbutton.c,24 :: 		}
L_main8:
;preesssbutton.c,25 :: 		}
L_main6:
;preesssbutton.c,26 :: 		}
	GOTO       L_main0
;preesssbutton.c,27 :: 		}
L_end_main:
	GOTO       $+0
; end of _main
