int a_pow_n(int a, int n) {
    if (n <= 0) return 1;
    if (n >= 8) {
        int n8 = n & -8;
        int result = 1;
        for (int i = 0; i < (n8 >> 3) + 1; ++i) {
            result *= a;
        }
        n -= n8;
        while (n--) {
            result *= a;
        }
        return result;
    } else {
        int result = 1;
        while (n--) {
            result *= a;
        }
        return result;
    }
}