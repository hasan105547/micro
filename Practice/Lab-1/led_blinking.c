unsigned short flag = 0;

void main() {
    TRISB = 0x00;   // PORTB as output
    PORTB = 0x00;   // Initialize PORTB = 0

    TRISD = 0xFF;   // PORTD as input
    PORTD = 0x00;   // Clear PORTD

    while(1) {
        // --- Button check (debounce) ---
        if (PORTD.F0 == 1) {
            Delay_ms(20);  // small debounce
            if (PORTD.F0 == 1) {
                flag = !flag;            // toggle ON/OFF
                while(PORTD.F0 == 1);   // wait until release
            }
        }

        // --- LED blinking (non-blocking style) ---
        if(flag == 1) {
            PORTB.F0 = 1;
            PORTB.F1 = 0;
            Delay_ms(200);   // very small delay

            PORTB.F0 = 0;
            PORTB.F1 = 1;
            Delay_ms(200);   // very small delay
        }
        else {
            PORTB.F0 = 0;
            PORTB.F1 = 0;
        }
    }
}
