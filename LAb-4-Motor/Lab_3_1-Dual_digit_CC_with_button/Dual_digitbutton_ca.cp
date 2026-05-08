#line 1 "E:/ICE 3-1/Microcontroller and Computer Architecture/Lab/Lab_3_1-Dual_digit_CC_with_button/Dual_digitbutton_ca.c"
char arrayca[] = {0x3F,0x06,0x5B,0x4F,0x66,0x6D,0x7D,0x07,0x7F,0x6F};

void display_number(int num) {
 int d1 = num / 10;
 int d2 = num % 10;


 PORTC = 0b00000001;
 PORTB = arrayca[d1];
 Delay_ms(3);


 PORTC = 0b00000010;
 PORTB = arrayca[d2];
 Delay_ms(3);
}

void main() {
 int count = 0;
 int running = 0;
 int refresh = 0;

 TRISB = 0x00;
 TRISC = 0x00;
 TRISD = 0x03;

 PORTB = 0x00;
 PORTC = 0x00;
 PORTD = 0x00;

 while(1) {

 if(PORTD.F0) {
 Delay_ms(200);
 if(PORTD.F0) running = 1;
 while(PORTD.F0);
 }

 if(PORTD.F1) {
 Delay_ms(200);
 if(PORTD.F1) running = 0;
 while(PORTD.F1);
 }


 display_number(count);


 refresh++;
 if(refresh >= 100) {
 refresh = 0;
 if(running) {
 count++;
 if(count > 99) count = 0;
 }
 }
 }
}
