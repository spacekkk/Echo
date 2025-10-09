unsigned int fact_fact(unsigned int n) {
    unsigned int result = 1;
    if (n < 2) return result;
    unsigned int limit = n;

    unsigned int threshold = n < 24 ? 0 : n - 24;
    for (unsigned int i = n; i > threshold; --i) {
        result *= i;
    }

    while (threshold >= 4) {
        limit = threshold;
        threshold -= 4;
        unsigned int temp = (limit * (limit - 1)) *
                            ((limit - 2) * (limit - 3));
        result *= temp;
    }

    while (threshold > 1) {
        result *= threshold;
        --threshold;
    }

    return result;
}