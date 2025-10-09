int prod_n_squared(int n) {
    int result = 1;
    if (n < 2) {
        return 1;
    }

    int i;
    for (i = 1; i <= n; i++) {
        result *= i * i;
    }

    return result;
}