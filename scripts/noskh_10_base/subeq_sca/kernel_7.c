void subeq_sca(int *array, int n, int value) {
    if (n <= 0) return;

    int vectorized_end = n & ~7;
    int i = 0;

    for (; i < vectorized_end; i += 8) {
        array[i] -= value;
        array[i+1] -= value;
        array[i+2] -= value;
        array[i+3] -= value;
        array[i+4] -= value;
        array[i+5] -= value;
        array[i+6] -= value;
        array[i+7] -= value;
    }

    for (; i < n; i++) {
        array[i] -= value;
    }
}