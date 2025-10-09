int binary_digits(int n) {
    int count = 1;
    if (n < 2) {
        return count;
    }
    unsigned int num = n;
    do {
        count++;
        num >>= 1;
        n = num;
    } while (n > 3);
    return count;
}