void lerp(float* dest, const float* src1, const float* src2, float t, int count) {
    if (count <= 0) return;

    float inv_t = 1.0f - t;
    int i;

    for (i = 0; i < (count & ~7); i += 8) {
        for (int j = 0; j < 8; ++j) {
            dest[i + j] = src1[i + j] * inv_t + src2[i + j] * t;
        }
    }

    for (; i < count; ++i) {
        dest[i] = src1[i] * inv_t + src2[i] * t;
    }
}