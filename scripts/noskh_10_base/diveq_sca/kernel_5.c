void diveq_sca(int* arr, int n, int divisor) {
    if (n <= 0) return;
    int i = 0;
    for (; i < (n & ~1); i += 2) {
        arr[i] /= divisor;
        arr[i + 1] /= divisor;
    }
    if (n & 1) {
        arr[i] /= divisor;
    }
}