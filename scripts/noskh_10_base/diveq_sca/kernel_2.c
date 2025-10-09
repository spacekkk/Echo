void diveq_sca(int *arr, int len, int divisor) {
    if (len <= 0)
        return;

    int i = 0;
    int limit = len & ~1;

    for (; i < limit; i += 2) {
        arr[i] /= divisor;
        arr[i + 1] /= divisor;
    }

    if (len & 1) {
        arr[i] /= divisor;
    }
}