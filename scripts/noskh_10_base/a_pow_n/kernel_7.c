int a_pow_n(int a, int n) {
    if (n <= 0) {
        return 1;
    }
    
    int result = 1;
    while (n > 0) {
        if (n & 1) {
            result *= a;
        }
        a *= a;
        n >>= 1;
    }
    
    return result;
}