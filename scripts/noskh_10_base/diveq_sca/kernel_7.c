void diveq_sca(int *arr, int size, int divisor) {
    if (size <= 0) return;

    int dbl_size = size & -2;
    int i = 0;

    for (; i < dbl_size; i += 2) {
        arr[i] /= divisor;
        arr[i + 1] /= divisor;
    }

    if (size % 2 != 0) {
        arr[i] /= divisor;
    }
}