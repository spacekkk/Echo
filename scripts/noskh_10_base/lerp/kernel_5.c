void lerp(float *output, const float *a, const float *b, float t, int n) {
    for (int i = 0; i < n; ++i) {
        output[i] = a[i] * t + b[i] * (1.0f - t);
    }
}