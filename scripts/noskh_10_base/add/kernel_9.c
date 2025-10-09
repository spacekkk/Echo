void add(int* array, int increment, int length) {
    if (length <= 0) return;

    int i;
    for (i = 0; i < (length & ~7); i += 8) {
        array[i] += increment;
        array[i + 1] += increment;
        array[i + 2] += increment;
        array[i + 3] += increment;
        array[i + 4] += increment;
        array[i + 5] += increment;
        array[i + 6] += increment;
        array[i + 7] += increment;
    }

    for (; i < length; ++i) {
        array[i] += increment;
    }
}