void replace_first(int *arr, int n) {
    if (n <= 0) return;

    int first = arr[0];
    int i;

    // Align the size to the nearest multiple of 8
    int m = n & ~7;

    // Process chunks of 8 elements
    for (i = 0; i < m; i += 8) {
        arr[i] = first;
        arr[i + 1] = first;
        arr[i + 2] = first;
        arr[i + 3] = first;
        arr[i + 4] = first;
        arr[i + 5] = first;
        arr[i + 6] = first;
        arr[i + 7] = first;
    }

    // Process the remaining elements
    for (; i < n; i++) {
        arr[i] = first;
    }
}