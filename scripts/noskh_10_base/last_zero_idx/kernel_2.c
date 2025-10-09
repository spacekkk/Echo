int last_zero_idx(int *arr, int size) {
    if (size <= 0)
        return 0;

    int last_zero = 0;
    int limit = size & -4;
    int remainder = size & 3;

    for (int i = 0; i < limit; i += 4) {
        if (arr[i] == 0) last_zero = i;
        if (arr[i + 1] == 0) last_zero = i + 1;
        if (arr[i + 2] == 0) last_zero = i + 2;
        if (arr[i + 3] == 0) last_zero = i + 3;
    }
    
    for (int i = limit; i < size; i++) {
        if (arr[i] == 0) last_zero = i;
    }

    return last_zero;
}