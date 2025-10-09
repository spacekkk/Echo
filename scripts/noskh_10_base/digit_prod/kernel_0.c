int digit_prod(int n) {
    int prod = 1;
    if (n < 2) return prod;
    do {
        int digit = n % 10;
        prod *= digit;
        n /= 10;
    } while (n > 0);
    return prod;
}