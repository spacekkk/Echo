void add(int *array, int value, int length) {
    int i = 0;

    if (length <= 0) return;

    int aligned_length = length & ~7;
    int vector_loop_limit = aligned_length > 0 ? aligned_length : 0;

    for (i = 0; i < vector_loop_limit; i += 8) {
        array[i] += value;
        array[i+1] += value;
        array[i+2] += value;
        array[i+3] += value;
        array[i+4] += value;
        array[i+5] += value;
        array[i+6] += value;
        array[i+7] += value;
    }

    for (; i < length; ++i) {
        array[i] += value;
    }
}