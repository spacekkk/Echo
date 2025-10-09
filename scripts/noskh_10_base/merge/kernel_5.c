void merge(int *a, int *b, int *c, int n, int m) {
    int i = 0, j = 0, k = 0;
    int total = n + m;

    while (k < total) {
        if (i >= n) {
            c[k++] = b[j++];
        } else if (j >= m) {
            c[k++] = a[i++];
        } else if (a[i] <= b[j]) {
            c[k++] = a[i++];
        } else {
            c[k++] = b[j++];
        }
    }
}