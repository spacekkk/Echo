unsigned int fact(unsigned int n) {
    unsigned int result = 1;
    unsigned int i;
    if (n < 2) return 1;
    for (i = n; i > 1; i--) {
        result *= i;
    }
    return result;
}