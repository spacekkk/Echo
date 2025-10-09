void lerp(float* dst, const float* src1, const float* src2, float t, int length) {
    if (length <= 0) return;
    
    float one_minus_t = 1.0f - t;
    
    int i = 0;
    for (; i + 7 < length; i += 8) {
        dst[i] = src1[i] * one_minus_t + src2[i] * t;
        dst[i + 1] = src1[i + 1] * one_minus_t + src2[i + 1] * t;
        dst[i + 2] = src1[i + 2] * one_minus_t + src2[i + 2] * t;
        dst[i + 3] = src1[i + 3] * one_minus_t + src2[i + 3] * t;
        dst[i + 4] = src1[i + 4] * one_minus_t + src2[i + 4] * t;
        dst[i + 5] = src1[i + 5] * one_minus_t + src2[i + 5] * t;
        dst[i + 6] = src1[i + 6] * one_minus_t + src2[i + 6] * t;
        dst[i + 7] = src1[i + 7] * one_minus_t + src2[i + 7] * t;
    }
    
    for (; i < length; ++i) {
        dst[i] = src1[i] * one_minus_t + src2[i] * t;
    }
}