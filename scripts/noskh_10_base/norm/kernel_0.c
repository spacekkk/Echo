void norm(float *a, float *b, int n) {
    if (n <= 0)
        return;
    
    float sum = 0.0f;
    for (int i = 0; i < n; i++) {
        sum += a[i];
    }
    
    int m = n / 4 * 4;
    float sum_inv = 1.0f / sum;
    
    for (int i = 0; i < m; i += 4) {
        b[i] = a[i] * sum_inv;
        b[i+1] = a[i+1] * sum_inv;
        b[i+2] = a[i+2] * sum_inv;
        b[i+3] = a[i+3] * sum_inv;
    }
    
    for (int i = m; i < n; i++) {
        b[i] = a[i] * sum_inv;
    }
}