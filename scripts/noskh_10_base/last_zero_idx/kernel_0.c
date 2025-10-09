int last_zero_idx(int *arr, int len) {
    if (len <= 0)
        return 0;

    int res = 0;
    int n = (len & ~3);
    for (int i = 0; i < n; i += 4) {
        if (arr[i] == 0) res = i;
        if (arr[i + 1] == 0) res = i + 1;
        if (arr[i + 2] == 0) res = i + 2;
        if (arr[i + 3] == 0) res = i + 3;
    }

    for (int i = n; i < len; ++i) {
        if (arr[i] == 0) res = i;
    }

    return res;
}