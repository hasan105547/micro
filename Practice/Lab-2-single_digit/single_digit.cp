#line 1 "E:/ICE 3-1/Microcontroller and Computer Architecture/Lab/Practice/Lab-2-single_digit/single_digit.c"
char ar[] = {0xC0,0xF9,0xA4,0xB0,0x99,0x92,0x82,0xF8,0x80,0x90};
unsigned char flag = 0;
unsigned char i = 0;
unsigned char j;

void main() {
 TRISB = 0x00;
 PORTB = 0x00;

 TRISD = 0xFF;
 PORTD = 0x00;

 while(1) {

 if(PORTD.F0 == 1) {
 Delay_ms(50);
 if(PORTD.F0 == 1) {
 flag = !flag;
 while(PORTD.F0 == 1);
 }
 }


 if(flag == 1) {
 PORTB = ar[i];


 for(j=0; j<30; j++) {
 Delay_ms(10);
 if(PORTD.F0 == 1) {
 flag = 0;
 while(PORTD.F0 == 1);
 break;
 }
 }

 if(flag == 1) {
 i++;
 if(i > 9) i = 0;
 }
 }
 else {

 PORTB = 0xFF;
 }
 }
}
