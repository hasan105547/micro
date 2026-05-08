#line 1 "E:/ICE 3-1/Microcontroller and Computer Architecture/Lab/Lab-9-Dot Matrix/MATRIX.c"
void MSDelay(unsigned char Time)
{
 unsigned char y,z;
 for(y=0;y<Time;y++)
 for(z=0;z<20;z++);
}

void main()
{
 TRISC = 0b00000000;
 TRISD = 0b00000000;

 while(1)
 {
 PORTD = 0b10000000; PORTC = 0b00000000; MSDelay(10);
 PORTD = 0b01000000; PORTC = 0b11111111; MSDelay(10);
 PORTD = 0b00100000; PORTC = 0b11111111; MSDelay(10);
 PORTD = 0b00010000; PORTC = 0b00011000; MSDelay(10);
 PORTD = 0b00001000; PORTC = 0b00011000; MSDelay(10);
 PORTD = 0b00000100; PORTC = 0b11111111; MSDelay(10);
 PORTD = 0b00000010; PORTC = 0b11111111; MSDelay(10);
 PORTD = 0b00000001; PORTC = 0b00000000; MSDelay(10);
 }
}
