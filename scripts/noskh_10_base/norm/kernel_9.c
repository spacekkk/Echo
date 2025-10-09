void norm(float *dest, const float *src, int n) {
    if (n <= 0) return;

    float sum = 0.0f;
    int i;

    for (i = 0; i <= n - 8; i += 8) {
        sum += src[i] + src[i + 1] + src[i + 2] + src[i + 3];
        sum += src[i + 4] + src[i + 5] + src[i + 6] + src[i + 7];
    }
    
    for (; i < n; i++) {
        sum += src[i];
    }

    if (sum <= 0.0f) return;

    for (i = 0; i <= n - 8; i += 8) {
        dest[i] = src[i] / sum;
        dest[i + 1] = src[i + 1] / sum;
        dest[i + 2] = src[i + 2] / sum;
        dest[i + 3] = src[i + 3] / sum;
        dest[i + 4] = src[i + 4] / sum;
        dest[i + 5] = src[i + 5] / sum;
        dest[i + 6] = src[i + 6] / sum;
        dest[i + 7] = src[i + 7] / sum;
    }
    
    for (; i < n; i++) {
        dest[i] = src[i] / sum;
    }
}