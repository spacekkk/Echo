void array_inc(int *array, int size) {
    if (size <= 0) return;

    int remainder = size % 8;
    int limit = size - remainder;

    for (int i = 0; i < limit; i += 8) {
        array[i] += 1;
        array[i + 1] += 1;
        array[i + 2] += 1;
        array[i + 3] += 1;
        array[i + 4] += 1;
        array[i + 5] += 1;
        array[i + 6] += 1;
        array[i + 7] += 1;
    }
    for (int i = limit; i < size; i++) {
        array[i] += 1;
    }
}