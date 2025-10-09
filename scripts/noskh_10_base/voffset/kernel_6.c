void voffset(int *arr, int offset, int length) {
    if (length <= 0) return;
    int i = 0;
    if (length >= 8) {
        int aligned_len = length & ~7;
        int vector_offset = offset;
        for (i = 0; i < aligned_len; i += 8) {
            arr[i + 0] += vector_offset;
            arr[i + 1] += vector_offset;
            arr[i + 2] += vector_offset;
            arr[i + 3] += vector_offset;
            arr[i + 4] += vector_offset;
            arr[i + 5] += vector_offset;
            arr[i + 6] += vector_offset;
            arr[i + 7] += vector_offset;
        }
        if ((length & 1) != 0) {
            arr[i + 0] += vector_offset;
            arr[i + 1] += vector_offset;
            i += 2;
        }
    }
    for (; i < length; i++) {
        arr[i] += offset;
    }
}