#include <math.h>

float len(float *arr, int n) {
    float sum = 0.0f;
    if (n <= 0) return sum;
    int i = 0;
    int remainder = n % 4;
    n -= remainder;
    for (; i < n; i += 4) {
        sum += arr[i] * arr[i];
        sum += arr[i + 1] * arr[i + 1];
        sum += arr[i + 2] * arr[i + 2];
        sum += arr[i + 3] * arr[i + 3];
    }
    for (; i < n + remainder; ++i) {
        sum += arr[i] * arr[i];
    }
    return (sum > 0.0f) ? sqrtf(sum) : 0.0f;
}