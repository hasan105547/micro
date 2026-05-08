
_main:

;single_digit.c,6 :: 		void main() {
;single_digit.c,7 :: 		TRISB = 0x00;   // PORTB as output
	CLRF       TRISB+0
;single_digit.c,8 :: 		PORTB = 0x00;   // display OFF
	CLRF       PORTB+0
;single_digit.c,10 :: 		TRISD = 0xFF;   // PORTD as input
	MOVLW      255
	MOVWF      TRISD+0
;single_digit.c,11 :: 		PORTD = 0x00;
	CLRF       PORTD+0
;single_digit.c,13 :: 		while(1) {
L_main0:
;single_digit.c,15 :: 		if(PORTD.F0 == 1) {
	BTFSS      PORTD+0, 0
	GOTO       L_main2
;single_digit.c,16 :: 		Delay_ms(50);         // small debounce
	MOVLW      130
	MOVWF      R12+0
	MOVLW      221
	MOVWF      R13+0
L_main3:
	DECFSZ     R13+0, 1
	GOTO       L_main3
	DECFSZ     R12+0, 1
	GOTO       L_main3
	NOP
	NOP
;single_digit.c,17 :: 		if(PORTD.F0 == 1) {  // still pressed?
	BTFSS      PORTD+0, 0
	GOTO       L_main4
;single_digit.c,18 :: 		flag = !flag;     // toggle ON/OFF
	MOVF       _flag+0, 0
	MOVLW      1
	BTFSS      STATUS+0, 2
	MOVLW      0
	MOVWF      _flag+0
;single_digit.c,19 :: 		while(PORTD.F0 == 1); // wait until release
L_main5:
	BTFSS      PORTD+0, 0
	GOTO       L_main6
	GOTO       L_main5
L_main6:
;single_digit.c,20 :: 		}
L_main4:
;single_digit.c,21 :: 		}
L_main2:
;single_digit.c,24 :: 		if(flag == 1) {
	MOVF       _flag+0, 0
	XORLW      1
	BTFSS      STATUS+0, 2
	GOTO       L_main7
;single_digit.c,25 :: 		PORTB = ar[i];  // show current number
	MOVF       _i+0, 0
	ADDLW      _ar+0
	MOVWF      FSR
	MOVF       INDF+0, 0
	MOVWF      PORTB+0
;single_digit.c,28 :: 		for(j=0; j<30; j++) {
	CLRF       _j+0
L_main8:
	MOVLW      30
	SUBWF      _j+0, 0
	BTFSC      STATUS+0, 0
	GOTO       L_main9
;single_digit.c,29 :: 		Delay_ms(10);
	MOVLW      26
	MOVWF      R12+0
	MOVLW      248
	MOVWF      R13+0
L_main11:
	DECFSZ     R13+0, 1
	GOTO       L_main11
	DECFSZ     R12+0, 1
	GOTO       L_main11
	NOP
;single_digit.c,30 :: 		if(PORTD.F0 == 1) { // button pressed ? stop
	BTFSS      PORTD+0, 0
	GOTO       L_main12
;single_digit.c,31 :: 		flag = 0;
	CLRF       _flag+0
;single_digit.c,32 :: 		while(PORTD.F0 == 1); // wait release
L_main13:
	BTFSS      PORTD+0, 0
	GOTO       L_main14
	GOTO       L_main13
L_main14:
;single_digit.c,33 :: 		break;
	GOTO       L_main9
;single_digit.c,34 :: 		}
L_main12:
;single_digit.c,28 :: 		for(j=0; j<30; j++) {
	INCF       _j+0, 1
;single_digit.c,35 :: 		}
	GOTO       L_main8
L_main9:
;single_digit.c,37 :: 		if(flag == 1) { // if still running ? increment number
	MOVF       _flag+0, 0
	XORLW      1
	BTFSS      STATUS+0, 2
	GOTO       L_main15
;single_digit.c,38 :: 		i++;
	INCF       _i+0, 1
;single_digit.c,39 :: 		if(i > 9) i = 0; // reset after 9
	MOVF       _i+0, 0
	SUBLW      9
	BTFSC      STATUS+0, 0
	GOTO       L_main16
	CLRF       _i+0
L_main16:
;single_digit.c,40 :: 		}
L_main15:
;single_digit.c,41 :: 		}
	GOTO       L_main17
L_main7:
;single_digit.c,44 :: 		PORTB = 0xFF; // optional: hide display if you want
	MOVLW      255
	MOVWF      PORTB+0
;single_digit.c,45 :: 		}
L_main17:
;single_digit.c,46 :: 		}
	GOTO       L_main0
;single_digit.c,47 :: 		}
L_end_main:
	GOTO       $+0
; end of _main
