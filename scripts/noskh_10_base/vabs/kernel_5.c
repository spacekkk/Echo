#include <stdint.h>

void vabs(int32_t* arr, size_t n) {
    if (n <= 0) return;

    size_t i = 0;
    if (n >= 8) {
        size_t m = n & ~7;
        size_t m8 = m - 8;
        size_t count = (m8 / 8) + 1;
        
        for (size_t j = 0; j < count; j += 2) {
            for (size_t k = 0; k < 8; ++k) {
                int32_t val = arr[i + k];
                arr[i + k] = val < 0 ? -val : val;
            }
            i += 8;
        }
        
        if ((n - m) & 1) {
            int32_t val = arr[i];
            arr[i] = val < 0 ? -val : val;
            i += 1;
        }
    }

    while (i < n) {
        int32_t val = arr[i];
        arr[i] = val < 0 ? -val : val;
        i++;
    }
}