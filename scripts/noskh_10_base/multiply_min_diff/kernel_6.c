void multiply_min_diff(int *a, int *b, int *c, int size) {
    if (size <= 0) return;

    int min_diff = 10000, diff;
    for (int i = 0; i < size; i++) {
        diff = a[i] - b[i];
        if (diff < min_diff) {
            min_diff = diff;
        }
    }

    for (int i = 0; i < size; i++) {
        c[i] = a[i] - min_diff;
    }
}