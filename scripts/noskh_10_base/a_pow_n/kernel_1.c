int a_pow_n(int a, int n) {
    if (n <= 0)
        return 1;

    int limit = 8;
    if (n >= limit) {
        int block = n & ~7;
        int m = (block - 8) / 8 + 1;
        int leftover = n & 7;

        unsigned long long result = 1;
        for (int i = 0; i < m; i++) {
            unsigned long long temp_a = a;
            unsigned long long temp_b = a;
            result *= temp_a * temp_b;
            result *= temp_a * temp_b;
            result *= temp_a * temp_b;
            result *= temp_a * temp_b;
        }

        n -= block;
        if (n == 0) {
            return (int)result;
        }
        a = (int)result;
    }
    
    int res = 1;
    while (n-- > 0) {
        res *= a;
    }

    return res;
}