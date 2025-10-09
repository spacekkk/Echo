void lerp(float *dest, const float *start, const float *end, float alpha, int count) {
    if (count <= 0) return;
    
    float beta = 1.0f - alpha;
    int i;

    for (i = 0; i < count; i++) {
        dest[i] = start[i] * beta + end[i] * alpha;
    }
}