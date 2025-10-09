#include <math.h>

float len(const float *arr, int n) {
    float sum = 0.0;

    if (n <= 0) {
        return 0.0;
    }

    int i;
    for (i = 0; i <= (n - 4); i += 4) {
        sum += arr[i] * arr[i] + arr[i + 1] * arr[i + 1] + arr[i + 2] * arr[i + 2] + arr[i + 3] * arr[i + 3];
    }

    for (; i < n; ++i) {
        sum += arr[i] * arr[i];
    }

    return sqrtf(sum);
}