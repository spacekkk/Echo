#include <math.h>

float len(float *a, int n) {
    float sum = 0;
    if (n <= 0)
        return 0;

    int i = 0;
    for (; i + 3 < n; i += 4) {
        sum += a[i] * a[i];
        sum += a[i + 1] * a[i + 1];
        sum += a[i + 2] * a[i + 2];
        sum += a[i + 3] * a[i + 3];
    }
    for (; i < n; i++) {
        sum += a[i] * a[i];
    }

    return sqrtf(sum);
}