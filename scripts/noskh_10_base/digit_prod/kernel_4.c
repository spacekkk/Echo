int digit_prod(int n) {
    int prod = 1;
    if (n < 2)
        return 1;

    while (n > 19) {
        int q = n / 10;
        int r = n % 10;
        prod *= r;
        n = q;
    }
    
    return prod;
}