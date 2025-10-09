void fourth_in_place(int *arr, int n) {
    int i;
    if (n <= 0) return;
    int limit = (n >= 8) ? (n & ~7) : 0;

    for (i = 0; i < limit; i += 8) {
        for (int j = 0; j < 8; j++) {
            arr[i + j] *= arr[i + j];
            arr[i + j] *= arr[i + j];
        }
    }

    for (; i < n; i++) {
        arr[i] *= arr[i];
        arr[i] *= arr[i];
    }
}