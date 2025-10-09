void negate(int *arr, int n) {
    if (n <= 0)
        return;
    int limit = n >= 8 ? (n & ~7) : 0;
    for (int i = 0; i < limit; i += 16) {
        for (int j = 0; j < 16 && i + j < limit; j += 4) {
            arr[i + j] = -arr[i + j];
            arr[i + j + 1] = -arr[i + j + 1];
            arr[i + j + 2] = -arr[i + j + 2];
            arr[i + j + 3] = -arr[i + j + 3];
        }
    }
    for (int i = limit; i < n; ++i) {
        arr[i] = -arr[i];
    }
}