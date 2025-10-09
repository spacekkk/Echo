void vscal(int *arr, int scalar, int len) {
    if (len <= 0) return;

    int i = 0;

    for (; i <= len - 8; i += 8) {
        arr[i] *= scalar;
        arr[i + 1] *= scalar;
        arr[i + 2] *= scalar;
        arr[i + 3] *= scalar;
        arr[i + 4] *= scalar;
        arr[i + 5] *= scalar;
        arr[i + 6] *= scalar;
        arr[i + 7] *= scalar;
    }

    for (; i < len; i++) {
        arr[i] *= scalar;
    }
}