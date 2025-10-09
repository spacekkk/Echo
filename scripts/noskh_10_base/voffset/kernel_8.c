void voffset(int *arr, int size, int offset) {
    if (size <= 0) return;

    int i = 0;
    if (size >= 8) {
        int *end = arr + (size & ~7);
        while (arr < end) {
            arr[0] += offset;
            arr[1] += offset;
            arr[2] += offset;
            arr[3] += offset;
            arr[4] += offset;
            arr[5] += offset;
            arr[6] += offset;
            arr[7] += offset;
            arr += 8;
        }
    }

    for (; i < size; ++i) {
        arr[i] += offset;
    }
}