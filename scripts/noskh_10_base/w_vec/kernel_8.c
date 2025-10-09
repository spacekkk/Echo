void w_vec(float *a, float *b, float *c, float x, int n) {
    if (n <= 0) return;
    
    int i;
    for (i = 0; i < (n & ~1); i += 2) {
        c[i] = a[i] * x + b[i];
        c[i+1] = a[i+1] * x + b[i+1];
    }
    
    if (i < n) {
        c[i] = a[i] * x + b[i];
    }
}