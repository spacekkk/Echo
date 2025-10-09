void vscal(int *arr, int scalar, int n) {
    if (n <= 0) return;

    int i = 0;
    for (; i <= n - 8; i += 8) {
        arr[i] *= scalar;
        arr[i + 1] *= scalar;
        arr[i + 2] *= scalar;
        arr[i + 3] *= scalar;
        arr[i + 4] *= scalar;
        arr[i + 5] *= scalar;
        arr[i + 6] *= scalar;
        arr[i + 7] *= scalar;
    }

    for (; i < n; ++i) {
        arr[i] *= scalar;
    }
}