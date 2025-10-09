void subeq_sca(int *array, int scalar, int length) {
    if (length <= 0) return;

    int alignment_bound = length & ~7;
    int i;

    for (i = 0; i < alignment_bound; i += 8) {
        array[i] -= scalar;
        array[i + 1] -= scalar;
        array[i + 2] -= scalar;
        array[i + 3] -= scalar;
        array[i + 4] -= scalar;
        array[i + 5] -= scalar;
        array[i + 6] -= scalar;
        array[i + 7] -= scalar;
    }

    for (; i < length; i++) {
        array[i] -= scalar;
    }
}