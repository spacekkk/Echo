int last_zero_idx(int *arr, int n) {
    if (n <= 0)
        return 0;

    int last_index = 0;
    int i = 0;
    
    for (i = 0; i <= n - 4; i += 4) {
        if (arr[i] == 0) last_index = i;
        if (arr[i + 1] == 0) last_index = i + 1;
        if (arr[i + 2] == 0) last_index = i + 2;
        if (arr[i + 3] == 0) last_index = i + 3;
    }

    while (i < n) {
        if (arr[i] == 0)
            last_index = i;
        i++;
    }

    return last_index;
}