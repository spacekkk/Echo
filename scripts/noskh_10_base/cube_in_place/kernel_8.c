void cube_in_place(int *arr, int n) {
    if (n <= 0) return;
    int i = 0;
    for (; i <= n - 8; i += 8) {
        for (int j = 0; j < 8; ++j) {
            int val = arr[i + j];
            arr[i + j] = val * val * val;
        }
    }
    for (; i < n; ++i) {
        int val = arr[i];
        arr[i] = val * val * val;
    }
}