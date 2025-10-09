void vfill(int* array, int value, int size) {
    if (size <= 0) return;
    int i = 0;
    if (size >= 8) {
        for (; i <= size - 8; i += 8) {
            array[i] = value;
            array[i + 1] = value;
            array[i + 2] = value;
            array[i + 3] = value;
            array[i + 4] = value;
            array[i + 5] = value;
            array[i + 6] = value;
            array[i + 7] = value;
        }
    }
    for (; i < size; i++) {
        array[i] = value;
    }
}