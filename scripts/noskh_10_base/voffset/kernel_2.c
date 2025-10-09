void voffset(int *arr, int n, int offset) {
    if (n <= 0) return;
    int i;
    if (n >= 8) {
        int *end = arr + (n & ~7);
        for (i = 0; i < (n & ~7); i += 8) {
            arr[i] += offset;
            arr[i + 1] += offset;
            arr[i + 2] += offset;
            arr[i + 3] += offset;
            arr[i + 4] += offset;
            arr[i + 5] += offset;
            arr[i + 6] += offset;
            arr[i + 7] += offset;
        }
    }
    for (; i < n; ++i) {
        arr[i] += offset;
    }
}