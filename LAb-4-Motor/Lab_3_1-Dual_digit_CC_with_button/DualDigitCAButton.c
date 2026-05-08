// Common cathode 7-segment display patterns (0–9)
char segment[] = {0x3F,0x06,0x5B,0x4F,0x66,
                  0x6D,0x7D,0x07,0x7F,0x6F};

unsigned short count = 0;
unsigned short tens=0, ones=0;

void init(){
     TRISB = 0x00;   // Segment pins output
     TRISC = 0x00;   // Control pins output (RC0, RC1)
     TRISD = 0xFF;   // Buttons input (RD0 = INC, RD1 = DEC)
     PORTB = 0x00;
     PORTC = 0x00;
}

void display_number(){
     tens = count / 10;
     ones = count % 10;

     // ---- show tens ----
     PORTB = segment[tens];
     PORTC.F0 = 1;      // enable tens display
     PORTC.F1 = 0;      // disable ones display
     Delay_ms(5);

     // ---- show ones ----
     PORTB = segment[ones];
     PORTC.F0 = 0;      // disable tens display
     PORTC.F1 = 1;      // enable ones display
     Delay_ms(5);
}

void main() {
    init();

    while (1) {
          // Refresh display constantly
          display_number();

          // Increment button
          if(PORTD.F0 == 1){
              while(PORTD.F0 == 1);   // wait for release
              if(count < 99) count++;
          }

          // Decrement button
          if(PORTD.F1 == 1){
              while(PORTD.F1 == 1);   // wait for release
              if(count > 0) count--;
          }
    }
}
