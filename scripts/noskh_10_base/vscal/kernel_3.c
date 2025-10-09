void vscal(int *arr, int scalar, int length) {
    int i = 0;
    if (length <= 0) return;
    while (i + 8 <= length) {
        arr[i] *= scalar;
        arr[i + 1] *= scalar;
        arr[i + 2] *= scalar;
        arr[i + 3] *= scalar;
        arr[i + 4] *= scalar;
        arr[i + 5] *= scalar;
        arr[i + 6] *= scalar;
        arr[i + 7] *= scalar;
        i += 8;
    }
    for (; i < length; i++) {
        arr[i] *= scalar;
    }
}