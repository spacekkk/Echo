void subeq_sca(int *arr, int scalar, int size) {
    if (size <= 0) return;

    int i = 0;
    if (size >= 8) {
        int limit = size & ~7;
        for (; i < limit; i += 8) {
            arr[i] -= scalar;
            arr[i + 1] -= scalar;
            arr[i + 2] -= scalar;
            arr[i + 3] -= scalar;
            arr[i + 4] -= scalar;
            arr[i + 5] -= scalar;
            arr[i + 6] -= scalar;
            arr[i + 7] -= scalar;
        }
    }

    for (; i < size; ++i) {
        arr[i] -= scalar;
    }
}