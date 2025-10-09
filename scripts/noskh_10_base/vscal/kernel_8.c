void vscal(int *array, int factor, int size) {
    if (size <= 0) return;

    int limit = size & ~7;
    for (int i = 0; i < limit; i += 8) {
        array[i] *= factor;
        array[i + 1] *= factor;
        array[i + 2] *= factor;
        array[i + 3] *= factor;
        array[i + 4] *= factor;
        array[i + 5] *= factor;
        array[i + 6] *= factor;
        array[i + 7] *= factor;
    }

    for (int i = limit; i < size; i++) {
        array[i] *= factor;
    }
}