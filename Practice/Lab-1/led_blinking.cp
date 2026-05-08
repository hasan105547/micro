#line 1 "E:/ICE 3-1/Microcontroller and Computer Architecture/Lab/Practice/Lab-1/led_blinking.c"
unsigned short flag = 0;

void main() {
 TRISB = 0x00;
 PORTB = 0x00;

 TRISD = 0xFF;
 PORTD = 0x00;

 while(1) {

 if (PORTD.F0 == 1) {
 Delay_ms(20);
 if (PORTD.F0 == 1) {
 flag = !flag;
 while(PORTD.F0 == 1);
 }
 }


 if(flag == 1) {
 PORTB.F0 = 1;
 PORTB.F1 = 0;
 Delay_ms(300);

 PORTB.F0 = 0;
 PORTB.F1 = 1;
 Delay_ms(300);
 }
 else {
 PORTB.F0 = 0;
 PORTB.F1 = 0;
 }
 }
}
