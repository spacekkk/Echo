int binary_digits(int n) {
    int count = 1;
    if (n < 2)
        return count;
    int x = n;
    while (x > 3) {
        count++;
        x >>= 1;
        n = x;
    }
    return count;
}