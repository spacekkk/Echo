void negate(int *array, int size) {
    if (size <= 0) return;
    int limit = size;
    if (size >= 8) {
        limit = size & ~0x7;
        for (int i = 0; i < limit; i += 8) {
            array[i] = -array[i];
            array[i + 1] = -array[i + 1];
            array[i + 2] = -array[i + 2];
            array[i + 3] = -array[i + 3];
            array[i + 4] = -array[i + 4];
            array[i + 5] = -array[i + 5];
            array[i + 6] = -array[i + 6];
            array[i + 7] = -array[i + 7];
        }
    }
    for (int i = limit; i < size; ++i) {
        array[i] = -array[i];
    }
}