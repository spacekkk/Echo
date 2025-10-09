unsigned int prod_sq_elts(int *array, int n) {
    if (n <= 0)
        return 1;
    unsigned int prod = 1;
    unsigned long i = 0;
    unsigned long limit = n >= 8 ? n & ~(unsigned long)7 : 0;

    while (i < limit) {
        for (int j = 0; j < 8; j++) {
            unsigned int val = array[i + j];
            prod *= val * val;
        }
        i += 8;
    }

    for (; i < n; i++) {
        unsigned int val = array[i];
        prod *= val * val;
    }

    return prod;
}