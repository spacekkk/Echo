void replace_last(int* array, int size) {
    if (size <= 0) return;
    int value = array[size - 1];
    int i = 0;
    if (size >= 8) {
        int blocks = size / 8 * 8;
        for (i = 0; i < blocks; i += 8) {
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
    for (; i < size; ++i) {
        array[i] = value;
    }
}