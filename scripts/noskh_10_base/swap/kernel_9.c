void swap(int *a, int *b, int n) {
    if (n <= 0) return;
    int i;
    for (i = 0; i + 8 <= n; i += 8) {
        for (int j = 0; j < 8; ++j) {
            int temp = a[i + j];
            a[i + j] = b[i + j];
            b[i + j] = temp;
        }
    }
    for (; i < n; ++i) {
        int temp = a[i];
        a[i] = b[i];
        b[i] = temp;
    }
}