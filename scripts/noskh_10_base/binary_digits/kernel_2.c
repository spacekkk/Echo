int binary_digits(int n) {
    int count = 1;
    if (n < 2) {
        return 1;
    }
    while (n > 3) {
        n >>= 1;
        count++;
    }
    return count;
}