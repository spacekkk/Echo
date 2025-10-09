void add(int *array, int value, int length) {
    if (length <= 0) return;

    int i;
    for (i = 0; i < length - (length % 8); i += 8) {
        array[i] += value;
        array[i + 1] += value;
        array[i + 2] += value;
        array[i + 3] += value;
        array[i + 4] += value;
        array[i + 5] += value;
        array[i + 6] += value;
        array[i + 7] += value;
    }

    for (; i < length; ++i) {
        array[i] += value;
    }
}