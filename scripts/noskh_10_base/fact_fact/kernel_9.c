int fact_fact(int n) {
    int result = 1;
    if (n < 3) {
        return result;
    }

    for (int i = n; i > 2; i--) {
        result *= i;
    }

    return result;
}