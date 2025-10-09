void vabs(int *arr, int n) {
    if (n <= 0) {
        return;
    }

    int i;
    for (i = 0; i + 7 < n; i += 8) {
        arr[i + 0] = arr[i + 0] < 0 ? -arr[i + 0] : arr[i + 0];
        arr[i + 1] = arr[i + 1] < 0 ? -arr[i + 1] : arr[i + 1];
        arr[i + 2] = arr[i + 2] < 0 ? -arr[i + 2] : arr[i + 2];
        arr[i + 3] = arr[i + 3] < 0 ? -arr[i + 3] : arr[i + 3];
        arr[i + 4] = arr[i + 4] < 0 ? -arr[i + 4] : arr[i + 4];
        arr[i + 5] = arr[i + 5] < 0 ? -arr[i + 5] : arr[i + 5];
        arr[i + 6] = arr[i + 6] < 0 ? -arr[i + 6] : arr[i + 6];
        arr[i + 7] = arr[i + 7] < 0 ? -arr[i + 7] : arr[i + 7];
    }
    for (; i < n; ++i) {
        arr[i] = arr[i] < 0 ? -arr[i] : arr[i];
    }
}