void voffset(int *arr, int offset, int len) {
    int i;
    if (len <= 0) {
        return;
    }
    
    int aligned_len = (len >= 8) ? len & ~7 : 0;
    
    for (i = 0; i < aligned_len; i += 8) {
        arr[i] += offset;
        arr[i + 1] += offset;
        arr[i + 2] += offset;
        arr[i + 3] += offset;
        arr[i + 4] += offset;
        arr[i + 5] += offset;
        arr[i + 6] += offset;
        arr[i + 7] += offset;
    }
    
    for (; i < len; i++) {
        arr[i] += offset;
    }
}