int binary_digits(int n) {
    int count = 1;
    if (n < 2) return count;
    unsigned int num = (unsigned int)n;
    while (num > 3) {
        count++;
        num >>= 1;
    }
    return count;
}