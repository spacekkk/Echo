int last_zero_idx(int *arr, int n) {
    if (n <= 0) return 0;

    int last_zero = 0;
    int i = 0;
    int limit = n & ~3;
    
    while (i < limit) {
        if (arr[i] == 0) last_zero = i;
        if (arr[i + 1] == 0) last_zero = i + 1;
        if (arr[i + 2] == 0) last_zero = i + 2;
        if (arr[i + 3] == 0) last_zero = i + 3;
        i += 4;
    }

    int remaining = n & 3;
    while (remaining > 0) {
        if (arr[i] == 0) last_zero = i;
        i++;
        remaining--;
    }

    return last_zero;
}