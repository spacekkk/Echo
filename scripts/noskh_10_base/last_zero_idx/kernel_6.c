int last_zero_idx(int *arr, int len) {
    if (len <= 0)
        return 0;
    
    int idx = 0;
    int i;
    
    for (i = 0; i < (len & ~3); i += 4) {
        if (arr[i] == 0)
            idx = i;
        if (arr[i + 1] == 0)
            idx = i + 1;
        if (arr[i + 2] == 0)
            idx = i + 2;
        if (arr[i + 3] == 0)
            idx = i + 3;
    }
    
    for (; i < len; i++) {
        if (arr[i] == 0)
            idx = i;
    }
    
    return idx;
}