void fourth_in_place(int *arr, int size) {
    if (size <= 0) return;

    int limit = size >= 8 ? (size & -8) : 0;
    int i = 0;

    for (; i < limit; i += 8) {
        for (int j = 0; j < 8; ++j) {
            arr[i + j] *= arr[i + j];
            arr[i + j] *= arr[i + j];
        }
    }

    while (i < size) {
        arr[i] *= arr[i];
        arr[i] *= arr[i];
        ++i;
    }
}