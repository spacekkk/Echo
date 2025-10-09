void diveq_sca(int *array, int size, int divisor) {
    if (size <= 0) return;
    
    int limit = size & ~1;
    int i = 0;

    while (i < limit) {
        array[i] /= divisor;
        array[i+1] /= divisor;
        i += 2;
    }

    if (size & 1) {
        array[i] /= divisor;
    }
}