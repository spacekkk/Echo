#include <stddef.h>

void norm(float *a, size_t n) {
    if (n <= 0) return;

    float sum = 0.0f;
    size_t i;
    for (i = 0; i + 7 < n; i += 8) {
        sum += a[i] + a[i+1] + a[i+2] + a[i+3] + a[i+4] + a[i+5] + a[i+6] + a[i+7];
    }
    for (; i < n; i++) {
        sum += a[i];
    }

    if (sum == 0) return;

    for (i = 0; i + 3 < n; i += 4) {
        a[i] /= sum;
        a[i+1] /= sum;
        a[i+2] /= sum;
        a[i+3] /= sum;
    }
    for (; i < n; i++) {
        a[i] /= sum;
    }
}