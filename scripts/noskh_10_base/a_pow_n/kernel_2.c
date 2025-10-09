int a_pow_n(int a, int n) {
    if (n <= 0) {
        return 1;
    }

    int r = 1;
    int multiplier = n >= 8 ? 8 : n;

    while (multiplier--) {
        r *= a;
    }

    n -= 8;

    while (n > 0) {
        r *= a;
        n--;
    }

    return r;
}