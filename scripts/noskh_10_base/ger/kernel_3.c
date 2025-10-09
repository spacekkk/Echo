void ger(float* a, float* b, float* c, int m, int n, int lda) {
    if (m <= 0 || n <= 0) return;
    
    int i, j;
    for (j = 0; j < n; j++) {
        for (i = 0; i < m; i++) {
            c[j * lda + i] += a[i] * b[j];
        }
    }
}