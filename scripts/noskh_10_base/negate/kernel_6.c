void negate(int *arr, int n) {
    if (n <= 0) return;

    int i;

    if (n >= 8) {
        int iter_count = (n / 8) * 8;
        for (i = 0; i < iter_count; i += 8) {
            arr[i] = -arr[i];
            arr[i + 1] = -arr[i + 1];
            arr[i + 2] = -arr[i + 2];
            arr[i + 3] = -arr[i + 3];
            arr[i + 4] = -arr[i + 4];
            arr[i + 5] = -arr[i + 5];
            arr[i + 6] = -arr[i + 6];
            arr[i + 7] = -arr[i + 7];
        }
        for (; i < n; i++) {
            arr[i] = -arr[i];
        }
    } else {
        for (i = 0; i < n; i++) {
            arr[i] = -arr[i];
        }
    }
}