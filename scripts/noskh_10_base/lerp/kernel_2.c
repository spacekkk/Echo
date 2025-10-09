void lerp(float *dst, const float *a, const float *b, float t, int n) {
    if (n <= 0) return;
    float t0 = 1.0f - t;
    int i;
    
    for (i = 0; i < n; ++i) {
        dst[i] = t0 * a[i] + t * b[i];
    }
}