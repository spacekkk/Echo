#include <math.h>

float len(float *arr, int n) {
    if (n <= 0)
        return 0.0f;

    float sum = 0.0f;

    int i;
    for (i = 0; i < (n & ~3); i += 4) {
        sum += arr[i] * arr[i] + arr[i+1] * arr[i+1] + arr[i+2] * arr[i+2] + arr[i+3] * arr[i+3];
    }

    for (; i < n; ++i) {
        sum += arr[i] * arr[i];
    }

    return sqrtf(sum);
}