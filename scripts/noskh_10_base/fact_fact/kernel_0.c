int fact_fact(int n) {
    int result = 1;
    if (n < 2) return result;

    for (int i = n; i > 1; i--) {
        result *= i;
    }

    return result;
}