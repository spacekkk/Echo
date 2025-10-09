unsigned int int_sqrt(unsigned int n) {
    unsigned int x = -1;
    unsigned int y = -1;
    if ((int)n < 0) {
        return -1;
    }
    while (x >= 0) {
        x++;
        n -= x;
        y += n;
        x = y - 1;
    }
    return x;
}