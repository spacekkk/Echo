void replace_last(int *array, int size) {
    if (size <= 0) return;
    int last = array[size - 1];
    long i, limit = (size / 8) * 8;

    for (i = 0; i < limit; i += 8) {
        array[i + 0] = last;
        array[i + 1] = last;
        array[i + 2] = last;
        array[i + 3] = last;
        array[i + 4] = last;
        array[i + 5] = last;
        array[i + 6] = last;
        array[i + 7] = last;
    }
    
    for (; i < size; i++) {
        array[i] = last;
    }
}