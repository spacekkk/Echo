float len_sq(const float *arr, int len) {
    if (len <= 0) 
        return 0.0f;

    int limit = len & ~3;
    float result = 0.0f;
    int i = 0;

    for (; i < limit; i += 4) {
        float v0 = arr[i];
        float v1 = arr[i+1];
        float v2 = arr[i+2];
        float v3 = arr[i+3];
        result += v0 * v0 + v1 * v1 + v2 * v2 + v3 * v3;
    }

    for (; i < len; ++i) {
        float v = arr[i];
        result += v * v;
    }

    return result;
}