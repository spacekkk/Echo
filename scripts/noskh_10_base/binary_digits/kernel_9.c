int binary_digits(unsigned int n) {
    int digits = 1;
    if (n < 2) {
        return digits;
    }
    unsigned int value = n;
    do {
        digits++;
        value >>= 1;
    } while (value > 1);
    return digits;
}