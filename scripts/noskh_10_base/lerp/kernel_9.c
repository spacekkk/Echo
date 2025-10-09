void lerp(float* output, float* a, float* b, float t_b, float t_a, int n) {
    if (n <= 0) return;
    float factor_a = t_a;
    float factor_b = t_b - t_a;
    for (int i = 0; i < n; i++) {
        output[i] = a[i] * factor_a + b[i] * factor_b;
    }
}