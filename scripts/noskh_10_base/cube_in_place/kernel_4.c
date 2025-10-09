void cube_in_place(int *arr, int n) {
    if (n <= 0) return;

    int i = 0;
    for (; i + 7 < n; i += 8) {
        for (int j = 0; j < 8; j++) {
            int value = arr[i + j];
            arr[i + j] = value * value * value;
        }
    }

    for (; i < n; i++) {
        int value = arr[i];
        arr[i] = value * value * value;
    }
}