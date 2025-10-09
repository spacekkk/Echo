int last_zero_idx(int *arr, int n) {
    if (n <= 0) return 0;
    
    int last_idx = 0;
    int i = 0;
    int end_aligned = n & ~3;
    
    for (; i < end_aligned; i += 4) {
        if (arr[i] == 0) last_idx = i;
        if (arr[i + 1] == 0) last_idx = i + 1;
        if (arr[i + 2] == 0) last_idx = i + 2;
        if (arr[i + 3] == 0) last_idx = i + 3;
    }

    for (; i < n; ++i) {
        if (arr[i] == 0) last_idx = i;
    }

    return last_idx;
}