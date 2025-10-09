void swap(int *a, int *b, int n) {
    if (n <= 0) return;

    long long *p1 = (long long *)a;
    long long *p2 = (long long *)b;
    size_t len = (size_t)n / 8;

    if ((len % 2) != 0) {
        for (size_t i = 0; i < len - 1; ++i) {
            long long tmp0 = p1[i];
            long long tmp1 = p1[i + 1];
            p1[i] = p2[i];
            p1[i + 1] = p2[i + 1];
            p2[i] = tmp0;
            p2[i + 1] = tmp1;
            i++;
        }
        for (int j = len * 8; j < n; ++j) {
            int temp = a[j];
            a[j] = b[j];
            b[j] = temp;
        }
    } else {
        for (size_t i = 0; i < len; ++i) {
            long long tmp = p1[i];
            p1[i] = p2[i];
            p2[i] = tmp;
        }
        for (int j = len * 8; j < n; ++j) {
            int temp = a[j];
            a[j] = b[j];
            b[j] = temp;
        }
    }
}