void vneg(int *arr, int n) {
    if (n <= 0) return;

    int aligned_n = n & -8;
    int64_t *long_arr = (int64_t *)arr;
    int64_t *end = long_arr + (aligned_n >> 1);

    for (int64_t *p = long_arr; p < end; ++p) {
        int *p_int = (int *)p;
        *p_int = -*p_int;
        *(p_int + 1) = -*(p_int + 1);
    }

    if (aligned_n < n) {
        for (int i = aligned_n; i < n; i++) {
            arr[i] = -arr[i];
        }
    }
}