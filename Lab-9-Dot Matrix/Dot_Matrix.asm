
_offState:

;Dot_Matrix.c,14 :: 		void offState() {
;Dot_Matrix.c,15 :: 		PORTC = 0x00;
	CLRF       PORTC+0
;Dot_Matrix.c,16 :: 		PORTD = 0x00;
	CLRF       PORTD+0
;Dot_Matrix.c,17 :: 		delay_ms(200);  // Short delay between characters
	MOVLW      3
	MOVWF      R11+0
	MOVLW      8
	MOVWF      R12+0
	MOVLW      119
	MOVWF      R13+0
L_offState0:
	DECFSZ     R13+0, 1
	GOTO       L_offState0
	DECFSZ     R12+0, 1
	GOTO       L_offState0
	DECFSZ     R11+0, 1
	GOTO       L_offState0
;Dot_Matrix.c,18 :: 		}
L_end_offState:
	RETURN
; end of _offState

_displayChar:

;Dot_Matrix.c,21 :: 		void displayChar(char row_data[]) {
;Dot_Matrix.c,22 :: 		for(i = 0; i < 150; i++) {        // Repeat frame to keep visible
	CLRF       _i+0
	CLRF       _i+1
L_displayChar1:
	MOVLW      128
	XORWF      _i+1, 0
	MOVWF      R0+0
	MOVLW      128
	SUBWF      R0+0, 0
	BTFSS      STATUS+0, 2
	GOTO       L__displayChar12
	MOVLW      150
	SUBWF      _i+0, 0
L__displayChar12:
	BTFSC      STATUS+0, 0
	GOTO       L_displayChar2
;Dot_Matrix.c,23 :: 		for(j = 0; j < 8; j++) {
	CLRF       _j+0
	CLRF       _j+1
L_displayChar4:
	MOVLW      128
	XORWF      _j+1, 0
	MOVWF      R0+0
	MOVLW      128
	SUBWF      R0+0, 0
	BTFSS      STATUS+0, 2
	GOTO       L__displayChar13
	MOVLW      8
	SUBWF      _j+0, 0
L__displayChar13:
	BTFSC      STATUS+0, 0
	GOTO       L_displayChar5
;Dot_Matrix.c,24 :: 		PORTD = col_data[j];      // Activate one column
	MOVF       _j+0, 0
	ADDLW      _col_data+0
	MOVWF      FSR
	MOVF       INDF+0, 0
	MOVWF      PORTD+0
;Dot_Matrix.c,25 :: 		PORTC = row_data[j];      // Set row data for that column
	MOVF       _j+0, 0
	ADDWF      FARG_displayChar_row_data+0, 0
	MOVWF      FSR
	MOVF       INDF+0, 0
	MOVWF      PORTC+0
;Dot_Matrix.c,26 :: 		delay_ms(1);              // Small delay for persistence
	MOVLW      3
	MOVWF      R12+0
	MOVLW      151
	MOVWF      R13+0
L_displayChar7:
	DECFSZ     R13+0, 1
	GOTO       L_displayChar7
	DECFSZ     R12+0, 1
	GOTO       L_displayChar7
	NOP
	NOP
;Dot_Matrix.c,23 :: 		for(j = 0; j < 8; j++) {
	INCF       _j+0, 1
	BTFSC      STATUS+0, 2
	INCF       _j+1, 1
;Dot_Matrix.c,27 :: 		}
	GOTO       L_displayChar4
L_displayChar5:
;Dot_Matrix.c,22 :: 		for(i = 0; i < 150; i++) {        // Repeat frame to keep visible
	INCF       _i+0, 1
	BTFSC      STATUS+0, 2
	INCF       _i+1, 1
;Dot_Matrix.c,28 :: 		}
	GOTO       L_displayChar1
L_displayChar2:
;Dot_Matrix.c,29 :: 		offState();                       // Clear matrix before next character
	CALL       _offState+0
;Dot_Matrix.c,30 :: 		}
L_end_displayChar:
	RETURN
; end of _displayChar

_main:

;Dot_Matrix.c,32 :: 		void main() {
;Dot_Matrix.c,33 :: 		TRISC = 0x00; // Rows as output
	CLRF       TRISC+0
;Dot_Matrix.c,34 :: 		TRISD = 0x00; // Columns as output
	CLRF       TRISD+0
;Dot_Matrix.c,35 :: 		PORTC = 0x00;
	CLRF       PORTC+0
;Dot_Matrix.c,36 :: 		PORTD = 0x00;
	CLRF       PORTD+0
;Dot_Matrix.c,38 :: 		while(1) {
L_main8:
;Dot_Matrix.c,39 :: 		displayChar(row_dataS);
	MOVLW      _row_dataS+0
	MOVWF      FARG_displayChar_row_data+0
	CALL       _displayChar+0
;Dot_Matrix.c,40 :: 		displayChar(row_dataO);
	MOVLW      _row_dataO+0
	MOVWF      FARG_displayChar_row_data+0
	CALL       _displayChar+0
;Dot_Matrix.c,41 :: 		displayChar(row_dataH);
	MOVLW      _row_dataH+0
	MOVWF      FARG_displayChar_row_data+0
	CALL       _displayChar+0
;Dot_Matrix.c,42 :: 		displayChar(row_dataE);
	MOVLW      _row_dataE+0
	MOVWF      FARG_displayChar_row_data+0
	CALL       _displayChar+0
;Dot_Matrix.c,43 :: 		displayChar(row_dataL);
	MOVLW      _row_dataL+0
	MOVWF      FARG_displayChar_row_data+0
	CALL       _displayChar+0
;Dot_Matrix.c,44 :: 		}
	GOTO       L_main8
;Dot_Matrix.c,45 :: 		}
L_end_main:
	GOTO       $+0
; end of _main
