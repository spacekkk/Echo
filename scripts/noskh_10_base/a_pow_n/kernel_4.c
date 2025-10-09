int a_pow_n(int a, int n) {
    if (n <= 0) return 1;
    if (n >= 8) {
        int i;
        long long res1 = 1, res2 = 1;
        for (i = 0; i < (n & ~7); i += 8) {
            res1 *= (long long)a * a * a * a * a * a * a;
            res2 *= (long long)a * a * a * a * a * a * a * a;
        }

        res1 *= res1;
        res1 *= res2;
        a = res1;
    }
    
    n = n & 7;
    while (n-- > 0) {
        a *= a;
    }
    return a;
}