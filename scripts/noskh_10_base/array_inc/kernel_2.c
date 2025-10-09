void array_inc(int* array, int length) {
    int i;
    if (length <= 0) return;

    for (i = 0; i < (length & ~7); i += 8) {
        array[i] += 1;
        array[i+1] += 1;
        array[i+2] += 1;
        array[i+3] += 1;
        array[i+4] += 1;
        array[i+5] += 1;
        array[i+6] += 1;
        array[i+7] += 1;
    }

    for (; i < length; i++) {
        array[i] += 1;
    }
}