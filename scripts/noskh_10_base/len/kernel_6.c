#include <math.h>

float len(const float *x, int n) {
    float sum = 0.0f;
    int i;
    for (i = 0; i < n - 3; i += 4) {
        sum += x[i] * x[i];
        sum += x[i + 1] * x[i + 1];
        sum += x[i + 2] * x[i + 2];
        sum += x[i + 3] * x[i + 3];
    }
    for (; i < n; i++) {
        sum += x[i] * x[i];
    }
    return sum >= 0.0f ? sqrtf(sum) : 0.0f;
}