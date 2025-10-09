void fourth_in_place(int *arr, int n) {
    if (n <= 0)
        return;

    int i;
    for (i = 0; i <= n - 8; i += 8) {
        for (int j = 0; j < 8; ++j) {
            int temp = arr[i + j];
            temp *= temp;
            arr[i + j] = temp * temp;
        }
    }

    for (; i < n; ++i) {
        int temp = arr[i];
        temp *= temp;
        arr[i] = temp * temp;
    }
}