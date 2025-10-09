int a_pow_n(int base, int exponent) {
    if (exponent <= 0)
        return 1;
    int result = 1;
    for (int i = 0; i < exponent; i++) {
        result *= base;
    }
    return result;
}