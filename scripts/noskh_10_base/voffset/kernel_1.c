void voffset(int *arr, int length, int offset) {
    if (length <= 0) return;
    int i, size = length;
    if (length >= 8) {
        int offset_8 = (length / 8) * 8;
        int *ptr = arr;
        for (i = 0; i < offset_8; i += 8) {
            ptr[i] += offset;
            ptr[i+1] += offset;
            ptr[i+2] += offset;
            ptr[i+3] += offset;
            ptr[i+4] += offset;
            ptr[i+5] += offset;
            ptr[i+6] += offset;
            ptr[i+7] += offset;
        }
        size = length & 7;
    }
    for (i = length - size; i < length; i++) {
        arr[i] += offset;
    }
}