int a_pow_n(int a, int n) {
    if (n <= 0)
        return 1;
    
    unsigned int result = 1;
    unsigned int base = a;
    
    while (n) {
        if (n & 1)
            result *= base;
        base *= base;
        n >>= 1;
    }

    return result;
}