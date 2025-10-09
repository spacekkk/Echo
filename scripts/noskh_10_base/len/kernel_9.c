#include <math.h>

float len(float *a, int n) {
    float sum = 0.0f;
    if (n <= 0) return sum;

    int simd_end = n & ~3;
    int i = 0;
    for (; i < simd_end; i += 4) {
        sum += a[i] * a[i];
        sum += a[i + 1] * a[i + 1];
        sum += a[i + 2] * a[i + 2];
        sum += a[i + 3] * a[i + 3];
    }

    for (; i < n; ++i) {
        sum += a[i] * a[i];
    }

    return sqrtf(sum);
}