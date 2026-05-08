#line 1 "E:/ICE 3-1/Microcontroller and Computer Architecture/Lab/LAB_1/MyProject.c"

void myDelay_ms(unsigned int time_ms) {
 unsigned int i;
 for(i = 0; i < time_ms; i++) {
 Delay_ms(1);
 }
}

void main() {
 unsigned int on_time, off_time;

 TRISB = 0x00;
 PORTB = 0x00;

 while(1) {

 for(on_time = 1; on_time <= 5; on_time++) {
 off_time = 6 - on_time;


 PORTB.F0 = 1;
 myDelay_ms(on_time * 1000);


 PORTB.F0 = 0;
 myDelay_ms(off_time * 1000);
 }
 }
}
