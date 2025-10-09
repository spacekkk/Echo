void lerp(int n, float *out, const float *a, const float *b, float alpha, float beta) {
    if (n <= 0) return;
    
    for (int i = 0; i < n; i++) {
        out[i] = a[i] * beta + b[i] * alpha;
    }
}