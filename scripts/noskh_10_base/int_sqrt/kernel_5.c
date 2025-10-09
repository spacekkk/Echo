unsigned int int_sqrt(int n) {
    if (n < 0) {
        return 4294967295U;
    }
    unsigned int x = 4294967295U;
    unsigned int y = 4294967295U;
    while (y >= 0) {
        y++;
        n -= y;
        n += x;
        x--;
    }
    return y;
}