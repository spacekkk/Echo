int digit_prod(int n) {
    int product = 1;
    if (n < 2) return product;
    
    while (n > 19) {
        int quotient = (unsigned long long)n * 3435973837 >> 35;
        int remainder = n - 10 * quotient;
        product *= remainder;
        n = quotient;
    }
    
    return product;
}