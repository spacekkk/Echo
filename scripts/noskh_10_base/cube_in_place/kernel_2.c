void cube_in_place(int *arr, int size) {
    if (size <= 0) return;
    int i = 0;
    for (; i + 7 < size; i += 8) {
        for (int j = 0; j < 8; j++) {
            int x = arr[i + j];
            arr[i + j] = x * x * x;
        }
    }
    for (; i < size; i++) {
        int x = arr[i];
        arr[i] = x * x * x;
    }
}