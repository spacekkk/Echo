void array_inc(int *arr, int n) {
    if (n <= 0) return;
    int i;
    for (i = 0; i < (n & ~7); i += 8) {
        arr[i] += 1;
        arr[i + 1] += 1;
        arr[i + 2] += 1;
        arr[i + 3] += 1;
        arr[i + 4] += 1;
        arr[i + 5] += 1;
        arr[i + 6] += 1;
        arr[i + 7] += 1;
    }
    for (; i < n; i++) {
        arr[i] += 1;
    }
}