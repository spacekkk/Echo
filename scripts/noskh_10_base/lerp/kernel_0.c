void lerp(float *output, const float *a, const float *b, float t, int n) {
    if (n <= 0) return;

    float scaleB = t;
    float scaleA = 1.0f - t;

    int i;
    for (i = 0; i < (n & ~7); i += 8) {
        output[i] = a[i] * scaleA + b[i] * scaleB;
        output[i + 1] = a[i + 1] * scaleA + b[i + 1] * scaleB;
        output[i + 2] = a[i + 2] * scaleA + b[i + 2] * scaleB;
        output[i + 3] = a[i + 3] * scaleA + b[i + 3] * scaleB;
        output[i + 4] = a[i + 4] * scaleA + b[i + 4] * scaleB;
        output[i + 5] = a[i + 5] * scaleA + b[i + 5] * scaleB;
        output[i + 6] = a[i + 6] * scaleA + b[i + 6] * scaleB;
        output[i + 7] = a[i + 7] * scaleA + b[i + 7] * scaleB;
    }

    for (; i < n; i++) {
        output[i] = a[i] * scaleA + b[i] * scaleB;
    }
}