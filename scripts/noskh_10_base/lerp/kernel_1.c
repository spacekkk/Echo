void lerp(float *out, const float *a, const float *b, float t, int count) {
    if (count <= 0) return;
    float s = 1.0f - t;

    for (int i = 0; i < count; i++) {
        out[i] = a[i] * s + b[i] * t;
    }
}