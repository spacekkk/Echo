void subeq_sca(int *arr, int value, int size) {
    if (size <= 0) return;

    int limit = size;
    if (size >= 8) {
        int aligned_size = size & ~7;
        int *end_8 = arr + aligned_size;
        int *end_4 = arr + aligned_size - 4;

        while (arr < end_8) {
            arr[0] -= value;
            arr[1] -= value;
            arr[2] -= value;
            arr[3] -= value;
            arr[4] -= value;
            arr[5] -= value;
            arr[6] -= value;
            arr[7] -= value;
            arr += 8;
        }

        if (arr <= end_4) {
            arr[0] -= value;
            arr[1] -= value;
            arr[2] -= value;
            arr[3] -= value;
            arr += 4;
        }

        limit -= aligned_size;
    }

    for (int i = 0; i < limit; ++i) {
        arr[i] -= value;
    }
}