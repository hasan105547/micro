#line 1 "E:/ICE 3-1/Microcontroller and Computer Architecture/Lab/Lab_3_1-Dual_digit_CC_with_button/DualDigitCAButton.c"

char segment[] = {0x3F,0x06,0x5B,0x4F,0x66,
 0x6D,0x7D,0x07,0x7F,0x6F};

unsigned short count = 0;
unsigned short tens=0, ones=0;

void init(){
 TRISB = 0x00;
 TRISC = 0x00;
 TRISD = 0xFF;
 PORTB = 0x00;
 PORTC = 0x00;
}

void display_number(){
 tens = count / 10;
 ones = count % 10;


 PORTB = segment[tens];
 PORTC.F0 = 1;
 PORTC.F1 = 0;
 Delay_ms(5);


 PORTB = segment[ones];
 PORTC.F0 = 0;
 PORTC.F1 = 1;
 Delay_ms(5);
}

void main() {
 init();

 while (1) {

 display_number();


 if(PORTD.F0 == 1){
 while(PORTD.F0 == 1);
 if(count < 99) count++;
 }


 if(PORTD.F1 == 1){
 while(PORTD.F1 == 1);
 if(count > 0) count--;
 }
 }
}
