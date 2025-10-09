void array_inc(int *array, int size) {
    if (size <= 0) return;

    int i;
    int limit8 = size & -8; 
    for (i = 0; i < limit8; i += 8) {
        array[i] += 1;
        array[i+1] += 1;
        array[i+2] += 1;
        array[i+3] += 1;
        array[i+4] += 1;
        array[i+5] += 1;
        array[i+6] += 1;
        array[i+7] += 1;
    }

    for (; i < size; ++i) {
        array[i] += 1;
    }
}