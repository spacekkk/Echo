unsigned long long fact(unsigned int n) {
    unsigned long long result = 1;
    if (n < 2) return result;
    for (unsigned int i = 1; i <= n; ++i) {
        result *= i;
    }
    return result;
}