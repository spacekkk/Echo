int digit_prod(int n) {
    int result = 1;
    if (n < 2) return result;
    
    while (n > 19) {
        int q = (int)((unsigned long)n * 3435973837U >> 35);
        int r = n - (q * 10);
        result *= r;
        n = q;
    }
    
    return result;
}