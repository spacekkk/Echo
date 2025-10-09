void ger(int n, int m, float *a, float *x, float *y) {
    if (n <= 0 || m <= 0) return;

    for (int i = 0; i < n; i++) {
        float xi = x[i];
        if (xi != 0.0f) {
            for (int j = 0; j < m; j++) {
                a[i * m + j] += xi * y[j];
            }
        }
    }
}