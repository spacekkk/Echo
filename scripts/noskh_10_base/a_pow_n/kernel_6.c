int a_pow_n(int a, int n) {
    if (n <= 0) return 1;

    unsigned int result = 1;
    unsigned int power = n - (n % 8);

    if (power >= 8) {
        unsigned int i;
        int intermediate = a;
        for (i = power; i > 0; i -= 8) {
            intermediate *= a;
        }
        result = intermediate;
    }

    n -= power;
    while (n-- > 0) {
        result *= a;
    }

    return result;
}