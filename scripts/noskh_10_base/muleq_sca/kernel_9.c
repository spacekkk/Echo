void muleq_sca(int *array, int factor, int n) {
    if (n <= 0) return;

    int limit = n & ~7;
    int i;

    for (i = 0; i < limit; i += 8) {
        array[i] *= factor;
        array[i + 1] *= factor;
        array[i + 2] *= factor;
        array[i + 3] *= factor;
        array[i + 4] *= factor;
        array[i + 5] *= factor;
        array[i + 6] *= factor;
        array[i + 7] *= factor;
    }

    for (; i < n; i++) {
        array[i] *= factor;
    }
}