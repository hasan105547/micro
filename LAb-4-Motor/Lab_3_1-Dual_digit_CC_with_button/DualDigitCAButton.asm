
_init:

;DualDigitCAButton.c,8 :: 		void init(){
;DualDigitCAButton.c,9 :: 		TRISB = 0x00;   // Segment pins output
	CLRF       TRISB+0
;DualDigitCAButton.c,10 :: 		TRISC = 0x00;   // Control pins output (RC0, RC1)
	CLRF       TRISC+0
;DualDigitCAButton.c,11 :: 		TRISD = 0xFF;   // Buttons input (RD0 = INC, RD1 = DEC)
	MOVLW      255
	MOVWF      TRISD+0
;DualDigitCAButton.c,12 :: 		PORTB = 0x00;
	CLRF       PORTB+0
;DualDigitCAButton.c,13 :: 		PORTC = 0x00;
	CLRF       PORTC+0
;DualDigitCAButton.c,14 :: 		}
L_end_init:
	RETURN
; end of _init

_display_number:

;DualDigitCAButton.c,16 :: 		void display_number(){
;DualDigitCAButton.c,17 :: 		tens = count / 10;
	MOVLW      10
	MOVWF      R4+0
	MOVF       _count+0, 0
	MOVWF      R0+0
	CALL       _Div_8X8_U+0
	MOVF       R0+0, 0
	MOVWF      FLOC__display_number+0
	MOVF       FLOC__display_number+0, 0
	MOVWF      _tens+0
;DualDigitCAButton.c,18 :: 		ones = count % 10;
	MOVLW      10
	MOVWF      R4+0
	MOVF       _count+0, 0
	MOVWF      R0+0
	CALL       _Div_8X8_U+0
	MOVF       R8+0, 0
	MOVWF      R0+0
	MOVF       R0+0, 0
	MOVWF      _ones+0
;DualDigitCAButton.c,21 :: 		PORTB = segment[tens];
	MOVF       FLOC__display_number+0, 0
	ADDLW      _segment+0
	MOVWF      FSR
	MOVF       INDF+0, 0
	MOVWF      PORTB+0
;DualDigitCAButton.c,22 :: 		PORTC.F0 = 1;      // enable tens display
	BSF        PORTC+0, 0
;DualDigitCAButton.c,23 :: 		PORTC.F1 = 0;      // disable ones display
	BCF        PORTC+0, 1
;DualDigitCAButton.c,24 :: 		Delay_ms(5);
	MOVLW      13
	MOVWF      R12+0
	MOVLW      251
	MOVWF      R13+0
L_display_number0:
	DECFSZ     R13+0, 1
	GOTO       L_display_number0
	DECFSZ     R12+0, 1
	GOTO       L_display_number0
	NOP
	NOP
;DualDigitCAButton.c,27 :: 		PORTB = segment[ones];
	MOVF       _ones+0, 0
	ADDLW      _segment+0
	MOVWF      FSR
	MOVF       INDF+0, 0
	MOVWF      PORTB+0
;DualDigitCAButton.c,28 :: 		PORTC.F0 = 0;      // disable tens display
	BCF        PORTC+0, 0
;DualDigitCAButton.c,29 :: 		PORTC.F1 = 1;      // enable ones display
	BSF        PORTC+0, 1
;DualDigitCAButton.c,30 :: 		Delay_ms(5);
	MOVLW      13
	MOVWF      R12+0
	MOVLW      251
	MOVWF      R13+0
L_display_number1:
	DECFSZ     R13+0, 1
	GOTO       L_display_number1
	DECFSZ     R12+0, 1
	GOTO       L_display_number1
	NOP
	NOP
;DualDigitCAButton.c,31 :: 		}
L_end_display_number:
	RETURN
; end of _display_number

_main:

;DualDigitCAButton.c,33 :: 		void main() {
;DualDigitCAButton.c,34 :: 		init();
	CALL       _init+0
;DualDigitCAButton.c,36 :: 		while (1) {
L_main2:
;DualDigitCAButton.c,38 :: 		display_number();
	CALL       _display_number+0
;DualDigitCAButton.c,41 :: 		if(PORTD.F0 == 1){
	BTFSS      PORTD+0, 0
	GOTO       L_main4
;DualDigitCAButton.c,42 :: 		while(PORTD.F0 == 1);   // wait for release
L_main5:
	BTFSS      PORTD+0, 0
	GOTO       L_main6
	GOTO       L_main5
L_main6:
;DualDigitCAButton.c,43 :: 		if(count < 99) count++;
	MOVLW      99
	SUBWF      _count+0, 0
	BTFSC      STATUS+0, 0
	GOTO       L_main7
	INCF       _count+0, 1
L_main7:
;DualDigitCAButton.c,44 :: 		}
L_main4:
;DualDigitCAButton.c,47 :: 		if(PORTD.F1 == 1){
	BTFSS      PORTD+0, 1
	GOTO       L_main8
;DualDigitCAButton.c,48 :: 		while(PORTD.F1 == 1);   // wait for release
L_main9:
	BTFSS      PORTD+0, 1
	GOTO       L_main10
	GOTO       L_main9
L_main10:
;DualDigitCAButton.c,49 :: 		if(count > 0) count--;
	MOVF       _count+0, 0
	SUBLW      0
	BTFSC      STATUS+0, 0
	GOTO       L_main11
	DECF       _count+0, 1
L_main11:
;DualDigitCAButton.c,50 :: 		}
L_main8:
;DualDigitCAButton.c,51 :: 		}
	GOTO       L_main2
;DualDigitCAButton.c,52 :: 		}
L_end_main:
	GOTO       $+0
; end of _main
