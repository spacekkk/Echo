#include <stdint.h>

void vabs(int32_t *arr, int n) {
    if (n <= 0) return;
    int64_t aligned_size = n & (~7);
    int64_t i = 0;
    for (; i < aligned_size; i += 8) {
        for (int j = 0; j < 8; ++j) {
            int32_t val = arr[i + j];
            arr[i + j] = (val < 0) ? -val : val;
        }
    }
    for (; i < n; ++i) {
        int32_t val = arr[i];
        arr[i] = (val < 0) ? -val : val;
    }
}