unsigned int int_sqrt(unsigned int n) {
    unsigned int x = -1;
    unsigned int y = -1;
    if ((int)n >= 0) {
        do {
            x++;
            n -= x;
            n += y;
            y--;
        } while ((int)y >= 0);
    } else {
        return -1;
    }
    return x;
}