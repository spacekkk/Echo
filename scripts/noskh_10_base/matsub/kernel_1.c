void matsub(int *a, int *b, int m, int n) {
    if (m <= 0 || n <= 0) {
        return;
    }
    
    int i, j;
    for (j = 0; j < n; j++) {
        for (i = 0; i < m; i++) {
            a[j * m + i] -= b[j * m + i];
        }
    }
}