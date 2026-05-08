
_display_number:

;Dual_digitbutton_ca.c,3 :: 		void display_number(int num) {
;Dual_digitbutton_ca.c,4 :: 		int d1 = num / 10;   // tens
	MOVLW      10
	MOVWF      R4+0
	MOVLW      0
	MOVWF      R4+1
	MOVF       FARG_display_number_num+0, 0
	MOVWF      R0+0
	MOVF       FARG_display_number_num+1, 0
	MOVWF      R0+1
	CALL       _Div_16x16_S+0
	MOVF       R0+0, 0
	MOVWF      FLOC__display_number+0
	MOVF       R0+1, 0
	MOVWF      FLOC__display_number+1
	MOVLW      10
	MOVWF      R4+0
	MOVLW      0
	MOVWF      R4+1
	MOVF       FARG_display_number_num+0, 0
	MOVWF      R0+0
	MOVF       FARG_display_number_num+1, 0
	MOVWF      R0+1
	CALL       _Div_16x16_S+0
	MOVF       R8+0, 0
	MOVWF      R0+0
	MOVF       R8+1, 0
	MOVWF      R0+1
;Dual_digitbutton_ca.c,5 :: 		int d2 = num % 10;   // ones
	MOVF       R0+0, 0
	MOVWF      display_number_d2_L0+0
	MOVF       R0+1, 0
	MOVWF      display_number_d2_L0+1
;Dual_digitbutton_ca.c,8 :: 		PORTC = 0b00000001;
	MOVLW      1
	MOVWF      PORTC+0
;Dual_digitbutton_ca.c,9 :: 		PORTB = arrayca[d1];
	MOVF       FLOC__display_number+0, 0
	ADDLW      _arrayca+0
	MOVWF      FSR
	MOVF       INDF+0, 0
	MOVWF      PORTB+0
;Dual_digitbutton_ca.c,10 :: 		Delay_ms(3);
	MOVLW      8
	MOVWF      R12+0
	MOVLW      201
	MOVWF      R13+0
L_display_number0:
	DECFSZ     R13+0, 1
	GOTO       L_display_number0
	DECFSZ     R12+0, 1
	GOTO       L_display_number0
	NOP
	NOP
;Dual_digitbutton_ca.c,13 :: 		PORTC = 0b00000010;
	MOVLW      2
	MOVWF      PORTC+0
;Dual_digitbutton_ca.c,14 :: 		PORTB = arrayca[d2];
	MOVF       display_number_d2_L0+0, 0
	ADDLW      _arrayca+0
	MOVWF      FSR
	MOVF       INDF+0, 0
	MOVWF      PORTB+0
;Dual_digitbutton_ca.c,15 :: 		Delay_ms(3);
	MOVLW      8
	MOVWF      R12+0
	MOVLW      201
	MOVWF      R13+0
L_display_number1:
	DECFSZ     R13+0, 1
	GOTO       L_display_number1
	DECFSZ     R12+0, 1
	GOTO       L_display_number1
	NOP
	NOP
;Dual_digitbutton_ca.c,16 :: 		}
L_end_display_number:
	RETURN
; end of _display_number

_main:

;Dual_digitbutton_ca.c,18 :: 		void main() {
;Dual_digitbutton_ca.c,19 :: 		int count = 0;
	CLRF       main_count_L0+0
	CLRF       main_count_L0+1
	CLRF       main_running_L0+0
	CLRF       main_running_L0+1
	CLRF       main_refresh_L0+0
	CLRF       main_refresh_L0+1
;Dual_digitbutton_ca.c,23 :: 		TRISB = 0x00;  // segment pins
	CLRF       TRISB+0
;Dual_digitbutton_ca.c,24 :: 		TRISC = 0x00;  // digit select
	CLRF       TRISC+0
;Dual_digitbutton_ca.c,25 :: 		TRISD = 0x03;  // RD0=start, RD1=stop
	MOVLW      3
	MOVWF      TRISD+0
;Dual_digitbutton_ca.c,27 :: 		PORTB = 0x00;
	CLRF       PORTB+0
;Dual_digitbutton_ca.c,28 :: 		PORTC = 0x00;
	CLRF       PORTC+0
;Dual_digitbutton_ca.c,29 :: 		PORTD = 0x00;
	CLRF       PORTD+0
;Dual_digitbutton_ca.c,31 :: 		while(1) {
L_main2:
;Dual_digitbutton_ca.c,33 :: 		if(PORTD.F0) {               // Start
	BTFSS      PORTD+0, 0
	GOTO       L_main4
;Dual_digitbutton_ca.c,34 :: 		Delay_ms(200);
	MOVLW      3
	MOVWF      R11+0
	MOVLW      8
	MOVWF      R12+0
	MOVLW      119
	MOVWF      R13+0
L_main5:
	DECFSZ     R13+0, 1
	GOTO       L_main5
	DECFSZ     R12+0, 1
	GOTO       L_main5
	DECFSZ     R11+0, 1
	GOTO       L_main5
;Dual_digitbutton_ca.c,35 :: 		if(PORTD.F0) running = 1;
	BTFSS      PORTD+0, 0
	GOTO       L_main6
	MOVLW      1
	MOVWF      main_running_L0+0
	MOVLW      0
	MOVWF      main_running_L0+1
L_main6:
;Dual_digitbutton_ca.c,36 :: 		while(PORTD.F0);
L_main7:
	BTFSS      PORTD+0, 0
	GOTO       L_main8
	GOTO       L_main7
L_main8:
;Dual_digitbutton_ca.c,37 :: 		}
L_main4:
;Dual_digitbutton_ca.c,39 :: 		if(PORTD.F1) {               // Stop
	BTFSS      PORTD+0, 1
	GOTO       L_main9
;Dual_digitbutton_ca.c,40 :: 		Delay_ms(200);
	MOVLW      3
	MOVWF      R11+0
	MOVLW      8
	MOVWF      R12+0
	MOVLW      119
	MOVWF      R13+0
L_main10:
	DECFSZ     R13+0, 1
	GOTO       L_main10
	DECFSZ     R12+0, 1
	GOTO       L_main10
	DECFSZ     R11+0, 1
	GOTO       L_main10
;Dual_digitbutton_ca.c,41 :: 		if(PORTD.F1) running = 0;
	BTFSS      PORTD+0, 1
	GOTO       L_main11
	CLRF       main_running_L0+0
	CLRF       main_running_L0+1
L_main11:
;Dual_digitbutton_ca.c,42 :: 		while(PORTD.F1);
L_main12:
	BTFSS      PORTD+0, 1
	GOTO       L_main13
	GOTO       L_main12
L_main13:
;Dual_digitbutton_ca.c,43 :: 		}
L_main9:
;Dual_digitbutton_ca.c,46 :: 		display_number(count);
	MOVF       main_count_L0+0, 0
	MOVWF      FARG_display_number_num+0
	MOVF       main_count_L0+1, 0
	MOVWF      FARG_display_number_num+1
	CALL       _display_number+0
;Dual_digitbutton_ca.c,49 :: 		refresh++;
	INCF       main_refresh_L0+0, 1
	BTFSC      STATUS+0, 2
	INCF       main_refresh_L0+1, 1
;Dual_digitbutton_ca.c,50 :: 		if(refresh >= 100) {  // ~100*6ms ˜ 600ms delay
	MOVLW      128
	XORWF      main_refresh_L0+1, 0
	MOVWF      R0+0
	MOVLW      128
	SUBWF      R0+0, 0
	BTFSS      STATUS+0, 2
	GOTO       L__main19
	MOVLW      100
	SUBWF      main_refresh_L0+0, 0
L__main19:
	BTFSS      STATUS+0, 0
	GOTO       L_main14
;Dual_digitbutton_ca.c,51 :: 		refresh = 0;
	CLRF       main_refresh_L0+0
	CLRF       main_refresh_L0+1
;Dual_digitbutton_ca.c,52 :: 		if(running) {
	MOVF       main_running_L0+0, 0
	IORWF      main_running_L0+1, 0
	BTFSC      STATUS+0, 2
	GOTO       L_main15
;Dual_digitbutton_ca.c,53 :: 		count++;
	INCF       main_count_L0+0, 1
	BTFSC      STATUS+0, 2
	INCF       main_count_L0+1, 1
;Dual_digitbutton_ca.c,54 :: 		if(count > 99) count = 0;
	MOVLW      128
	MOVWF      R0+0
	MOVLW      128
	XORWF      main_count_L0+1, 0
	SUBWF      R0+0, 0
	BTFSS      STATUS+0, 2
	GOTO       L__main20
	MOVF       main_count_L0+0, 0
	SUBLW      99
L__main20:
	BTFSC      STATUS+0, 0
	GOTO       L_main16
	CLRF       main_count_L0+0
	CLRF       main_count_L0+1
L_main16:
;Dual_digitbutton_ca.c,55 :: 		}
L_main15:
;Dual_digitbutton_ca.c,56 :: 		}
L_main14:
;Dual_digitbutton_ca.c,57 :: 		}
	GOTO       L_main2
;Dual_digitbutton_ca.c,58 :: 		}
L_end_main:
	GOTO       $+0
; end of _main
