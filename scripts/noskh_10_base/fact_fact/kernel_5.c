unsigned int fact(unsigned int n) {
    unsigned int result = 1;
    for (unsigned int i = 2; i <= n; ++i) {
        result *= i;
    }
    return result;
}