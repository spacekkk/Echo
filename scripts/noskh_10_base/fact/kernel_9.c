unsigned long long fact(int n) {
    unsigned long long result = 1;
    int i;
    if (n < 2) return result;
    for (i = 2; i <= n; i++) {
        result *= i;
    }
    return result;
}