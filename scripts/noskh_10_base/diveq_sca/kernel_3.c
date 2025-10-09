void diveq_sca(int* arr, int n, int divisor) {
    if (n <= 0) {
        return;
    }

    int loop_count = n & -2;
    int i = 0;

    for (; i < loop_count; i += 2) {
        arr[i] /= divisor;
        arr[i + 1] /= divisor;
    }

    if (n & 1) {
        arr[i] /= divisor;
    }
}