void fourth_in_place(int *arr, int n) {
    if (n <= 0) return;

    int remElements = n % 8;
    int limit = n - remElements;

    for (int i = 0; i < limit; i += 8) {
        arr[i] = arr[i] * arr[i] * arr[i] * arr[i];
        arr[i+1] = arr[i+1] * arr[i+1] * arr[i+1] * arr[i+1];
        arr[i+2] = arr[i+2] * arr[i+2] * arr[i+2] * arr[i+2];
        arr[i+3] = arr[i+3] * arr[i+3] * arr[i+3] * arr[i+3];
        arr[i+4] = arr[i+4] * arr[i+4] * arr[i+4] * arr[i+4];
        arr[i+5] = arr[i+5] * arr[i+5] * arr[i+5] * arr[i+5];
        arr[i+6] = arr[i+6] * arr[i+6] * arr[i+6] * arr[i+6];
        arr[i+7] = arr[i+7] * arr[i+7] * arr[i+7] * arr[i+7];
    }

    for (int i = limit; i < n; i++) {
        arr[i] = arr[i] * arr[i] * arr[i] * arr[i];
    }
}