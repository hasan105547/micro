char arrayca[] = {0x3F,0x06,0x5B,0x4F,0x66,0x6D,0x7D,0x07,0x7F,0x6F};

void display_number(int num) {
    int d1 = num / 10;   // tens
    int d2 = num % 10;   // ones

    // 1st digit
    PORTC = 0b00000001;
    PORTB = arrayca[d1];
    Delay_ms(3);

    // 2nd digit
    PORTC = 0b00000010;
    PORTB = arrayca[d2];
    Delay_ms(3);
}

void main() {
    int count = 0;
    int running = 0;    // 0 = stop, 1 = run
    int refresh = 0;    // refresh counter for timing

    TRISB = 0x00;  // segment pins
    TRISC = 0x00;  // digit select
    TRISD = 0x03;  // RD0=start, RD1=stop

    PORTB = 0x00;
    PORTC = 0x00;
    PORTD = 0x00;

    while(1) {
        // --- Button control ---
        if(PORTD.F0) {               // Start
            Delay_ms(200);
            if(PORTD.F0) running = 1;
            while(PORTD.F0);
        }

        if(PORTD.F1) {               // Stop
            Delay_ms(200);
            if(PORTD.F1) running = 0;
            while(PORTD.F1);
        }

        // --- Refresh display continuously ---
        display_number(count);

        // --- Slow counting using refresh counter ---
        refresh++;
        if(refresh >= 100) {  // ~100*6ms ˜ 600ms delay
            refresh = 0;
            if(running) {
                count++;
                if(count > 99) count = 0;
            }
        }
    }
}
