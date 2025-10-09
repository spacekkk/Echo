void diveq_sca(int *arr, int size, int divisor) {
    if (size <= 0) return;

    int i = 0;
    int limit = (size & ~1);

    for (; i < limit; i += 2) {
        arr[i] /= divisor;
        arr[i + 1] /= divisor;
    }

    if (size & 1) {
        arr[i] /= divisor;
    }
}