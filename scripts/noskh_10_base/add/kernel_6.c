void add(int *array, int increment, int size) {
    if (size <= 0) return;
    int count = size;
    int i = 0;

    if (count >= 8) {
        for (; i <= count - 8; i += 8) {
            array[i] += increment;
            array[i + 1] += increment;
            array[i + 2] += increment;
            array[i + 3] += increment;
            array[i + 4] += increment;
            array[i + 5] += increment;
            array[i + 6] += increment;
            array[i + 7] += increment;
        }
    }

    for (; i < count; ++i) {
        array[i] += increment;
    }
}