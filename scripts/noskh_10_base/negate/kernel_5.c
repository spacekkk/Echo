void negate(int *arr, int n) {
    if (n <= 0) return;

    int aligned_n = n & -8;
    for (int i = 0; i < aligned_n; i += 8) {
        arr[i] = -arr[i];
        arr[i + 1] = -arr[i + 1];
        arr[i + 2] = -arr[i + 2];
        arr[i + 3] = -arr[i + 3];
        arr[i + 4] = -arr[i + 4];
        arr[i + 5] = -arr[i + 5];
        arr[i + 6] = -arr[i + 6];
        arr[i + 7] = -arr[i + 7];
    }

    for (int i = aligned_n; i < n; ++i) {
        arr[i] = -arr[i];
    }
}