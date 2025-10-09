void vneg(int *arr, int n) {
    if (n <= 0) return;

    int i = 0;
    int limit = n >= 8 ? n & ~7 : 0;

    for (; i < limit; i += 8) {
        arr[i + 0] = -arr[i + 0];
        arr[i + 1] = -arr[i + 1];
        arr[i + 2] = -arr[i + 2];
        arr[i + 3] = -arr[i + 3];
        arr[i + 4] = -arr[i + 4];
        arr[i + 5] = -arr[i + 5];
        arr[i + 6] = -arr[i + 6];
        arr[i + 7] = -arr[i + 7];
    }

    for (; i < n; ++i) {
        arr[i] = -arr[i];
    }
}