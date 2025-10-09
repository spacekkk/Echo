unsigned int fact_fact(unsigned int n) {
    unsigned int result = 1;
    if (n < 2) return result;

    while (n > 1) {
        result *= n;
        n--;
    }

    return result;
}