int digit_prod(int n) {
    int product = 1;
    if (n < 2) return product;
    while (n > 19) {
        int q = n / 10;
        int r = n - q * 10;
        product *= r;
        n = q;
    }
    return product;
}