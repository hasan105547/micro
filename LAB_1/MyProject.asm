
_myDelay_ms:

;MyProject.c,2 :: 		void myDelay_ms(unsigned int time_ms) {
;MyProject.c,4 :: 		for(i = 0; i < time_ms; i++) {
	CLRF       R1+0
	CLRF       R1+1
L_myDelay_ms0:
	MOVF       FARG_myDelay_ms_time_ms+1, 0
	SUBWF      R1+1, 0
	BTFSS      STATUS+0, 2
	GOTO       L__myDelay_ms10
	MOVF       FARG_myDelay_ms_time_ms+0, 0
	SUBWF      R1+0, 0
L__myDelay_ms10:
	BTFSC      STATUS+0, 0
	GOTO       L_myDelay_ms1
;MyProject.c,5 :: 		Delay_ms(1);   // Built-in mikroC constant delay
	MOVLW      3
	MOVWF      R12+0
	MOVLW      151
	MOVWF      R13+0
L_myDelay_ms3:
	DECFSZ     R13+0, 1
	GOTO       L_myDelay_ms3
	DECFSZ     R12+0, 1
	GOTO       L_myDelay_ms3
	NOP
	NOP
;MyProject.c,4 :: 		for(i = 0; i < time_ms; i++) {
	INCF       R1+0, 1
	BTFSC      STATUS+0, 2
	INCF       R1+1, 1
;MyProject.c,6 :: 		}
	GOTO       L_myDelay_ms0
L_myDelay_ms1:
;MyProject.c,7 :: 		}
L_end_myDelay_ms:
	RETURN
; end of _myDelay_ms

_main:

;MyProject.c,9 :: 		void main() {
;MyProject.c,12 :: 		TRISB = 0x00;   // PORTB as output
	CLRF       TRISB+0
;MyProject.c,13 :: 		PORTB = 0x00;   // All pins OFF initially
	CLRF       PORTB+0
;MyProject.c,15 :: 		while(1) {
L_main4:
;MyProject.c,17 :: 		for(on_time = 1; on_time <= 5; on_time++) {
	MOVLW      1
	MOVWF      main_on_time_L0+0
	MOVLW      0
	MOVWF      main_on_time_L0+1
L_main6:
	MOVF       main_on_time_L0+1, 0
	SUBLW      0
	BTFSS      STATUS+0, 2
	GOTO       L__main12
	MOVF       main_on_time_L0+0, 0
	SUBLW      5
L__main12:
	BTFSS      STATUS+0, 0
	GOTO       L_main7
;MyProject.c,18 :: 		off_time = 6 - on_time;   // Keep total cycle time = 6 sec
	MOVF       main_on_time_L0+0, 0
	SUBLW      6
	MOVWF      main_off_time_L0+0
	MOVF       main_on_time_L0+1, 0
	BTFSS      STATUS+0, 0
	ADDLW      1
	CLRF       main_off_time_L0+1
	SUBWF      main_off_time_L0+1, 1
;MyProject.c,21 :: 		PORTB.F0 = 1;             // Turn ON LED at RB0
	BSF        PORTB+0, 0
;MyProject.c,22 :: 		myDelay_ms(on_time * 1000); // Delay ON_time seconds
	MOVF       main_on_time_L0+0, 0
	MOVWF      R0+0
	MOVF       main_on_time_L0+1, 0
	MOVWF      R0+1
	MOVLW      232
	MOVWF      R4+0
	MOVLW      3
	MOVWF      R4+1
	CALL       _Mul_16X16_U+0
	MOVF       R0+0, 0
	MOVWF      FARG_myDelay_ms_time_ms+0
	MOVF       R0+1, 0
	MOVWF      FARG_myDelay_ms_time_ms+1
	CALL       _myDelay_ms+0
;MyProject.c,25 :: 		PORTB.F0 = 0;             // Turn OFF LED
	BCF        PORTB+0, 0
;MyProject.c,26 :: 		myDelay_ms(off_time * 1000); // Delay OFF_time seconds
	MOVF       main_off_time_L0+0, 0
	MOVWF      R0+0
	MOVF       main_off_time_L0+1, 0
	MOVWF      R0+1
	MOVLW      232
	MOVWF      R4+0
	MOVLW      3
	MOVWF      R4+1
	CALL       _Mul_16X16_U+0
	MOVF       R0+0, 0
	MOVWF      FARG_myDelay_ms_time_ms+0
	MOVF       R0+1, 0
	MOVWF      FARG_myDelay_ms_time_ms+1
	CALL       _myDelay_ms+0
;MyProject.c,17 :: 		for(on_time = 1; on_time <= 5; on_time++) {
	INCF       main_on_time_L0+0, 1
	BTFSC      STATUS+0, 2
	INCF       main_on_time_L0+1, 1
;MyProject.c,27 :: 		}
	GOTO       L_main6
L_main7:
;MyProject.c,28 :: 		}
	GOTO       L_main4
;MyProject.c,29 :: 		}
L_end_main:
	GOTO       $+0
; end of _main
