char ar[] = {0xC0,0xF9,0xA4,0xB0,0x99,0x92,0x82,0xF8,0x80,0x90}; // 0-9
unsigned char flag = 0;  // toggle ON/OFF
unsigned char i = 0;
unsigned char j;

void main() {
    TRISB = 0x00;   // PORTB as output
    PORTB = 0x00;   // display OFF

    TRISD = 0xFF;   // PORTD as input
    PORTD = 0x00;

    while(1) {
        // --- Button check with debounce ---
        if(PORTD.F0 == 1) {
            Delay_ms(50);         // small debounce
            if(PORTD.F0 == 1) {  // still pressed?
                flag = !flag;     // toggle ON/OFF
                while(PORTD.F0 == 1); // wait until release
            }
        }

        // --- Display counting ---
        if(flag == 1) {
            PORTB = ar[i];  // show current number
            // small responsive delay loop (~300ms)

            for(j=0; j<30; j++) {
                Delay_ms(10);
                if(PORTD.F0 == 1) { // button pressed ? stop
                    flag = 0;
                    while(PORTD.F0 == 1); // wait release
                    break;
                }
            }

            if(flag == 1) { // if still running ? increment number
                i++;
                if(i > 9) i = 0; // reset after 9
            }
        }
       else {
            // display stays at current number ? don't reset i
            PORTB = 0xFF; // optional: hide display if you want
        }
    }
}














/*  just print 1-9

char ar[]={0xC0,0xF9,0xA4,0xB0,0x99,0x92,0x82,0xF8,0x80,0x90,0xC0};
int i=0;
void main()
{
   TRISB=0x00;
   PORTB=0x00;
   while(1)
   {
     for(i;i<11;i++)
     {
        PORTB=ar[i];
        delay_ms(500);
      }
   }
} */