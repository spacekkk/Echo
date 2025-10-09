void ger(int n, int m, float *A, float *x, float *y, int lda) {
    if (n <= 0 || m <= 0) return;
    
    int i, j;
    for (i = 0; i < n; ++i) {
        for (j = 0; j < m; j += 2) {
            float temp0 = x[i] * y[j];
            A[i * lda + j] += temp0;
            
            if (j + 1 < m) {
                float temp1 = x[i] * y[j + 1];
                A[i * lda + j + 1] += temp1;
            }
        }
    }
}