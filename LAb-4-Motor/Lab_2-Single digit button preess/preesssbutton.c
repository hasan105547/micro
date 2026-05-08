char array[] = {0xC0, 0xF9, 0xA4, 0xB0, 0x99, 0x92, 0x82, 0xF8, 0x80, 0x90};

void main() {
    int i = 0;
    TRISB = 0x00;
    TRISD = 0xFF;

    while (1) 
    {
        portb = array[i];

        if (portd.f0 == 0xFF) 
        {
            delay_ms(200);
            if (portd.f0 == 0xFF) 
            {
                if (i < 9)
                    i++;
            }
        }

        if (portd.f1 == 0xFF) 
        {
            delay_ms(200);
            if (portd.f1 == 0xFF) 
            {
                if (i > 0)
                    i--;
            }
        }
    }
}
