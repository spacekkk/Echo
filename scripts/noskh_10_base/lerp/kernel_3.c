void lerp(float *output, const float *a, const float *b, float t, int n) {
    if (n <= 0) 
        return;

    float one_minus_t = 1.0f - t;

    int i = 0;
    if (n < 8) {
        for (i = 0; i < n; ++i) {
            output[i] = a[i] * one_minus_t + b[i] * t;
        }
    } else {
        if (a < b) {
            if (b < output || output < a) {
                for (i = 0; i < n; ++i) {
                    output[i] = a[i] * one_minus_t + b[i] * t;
                }
            } else {
                for (i = n - 1; i >= 0; --i) {
                    output[i] = a[i] * one_minus_t + b[i] * t;
                }
            }
        } else {
            for (i = 0; i < n; ++i) {
                output[i] = a[i] * one_minus_t + b[i] * t;
            }
        }
        int rem = n % 8;
        int limit = n - rem;
        for (; i < limit; i += 8) {
            output[i] = a[i] * one_minus_t + b[i] * t;
            output[i + 1] = a[i + 1] * one_minus_t + b[i + 1] * t;
            output[i + 2] = a[i + 2] * one_minus_t + b[i + 2] * t;
            output[i + 3] = a[i + 3] * one_minus_t + b[i + 3] * t;
            output[i + 4] = a[i + 4] * one_minus_t + b[i + 4] * t;
            output[i + 5] = a[i + 5] * one_minus_t + b[i + 5] * t;
            output[i + 6] = a[i + 6] * one_minus_t + b[i + 6] * t;
            output[i + 7] = a[i + 7] * one_minus_t + b[i + 7] * t;
        }
        for (; i < n; ++i) {
            output[i] = a[i] * one_minus_t + b[i] * t;
        }
    }
}