unsigned int a_pow_n(int a, int n) {
    if (n <= 0) {
        return 1;
    }

    unsigned int result = 1;
    unsigned int a_squared = a;

    while (n > 0) {
        if (n & 1) {
            result *= a_squared;
        }
        a_squared *= a_squared;
        n >>= 1;
    }

    return result;
}