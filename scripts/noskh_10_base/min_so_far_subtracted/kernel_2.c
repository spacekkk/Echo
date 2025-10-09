#include <stddef.h>
#include <stdint.h>

void min_so_far_subtracted(int32_t* a, int32_t* b, int32_t* result, size_t n) {
    size_t i;
    if (n <= 0) return;

    int32_t* min_k = (int32_t*) __builtin_alloca(n * sizeof(int32_t));
    for (i = 0; i < n; ++i) {
        min_k[i] = INT32_MAX;
    }

    if (n >= 8) {
        size_t aligned_n = n & ~7;
        for (i = 0; i < aligned_n; i += 8) {
            for (int j = 0; j < 8; ++j) {
                if (b[i + j] < min_k[i + j]) {
                    min_k[i + j] = b[i + j];
                }
            }
        }
        for (; i < n; ++i) {
            if (b[i] < min_k[i]) {
                min_k[i] = b[i];
            }
        }
    } else {
        for (i = 0; i < n; ++i) {
            if (b[i] < min_k[i]) {
                min_k[i] = b[i];
            }
        }
    }

    for (i = 0; i < n; ++i) {
        result[i] = a[i] - min_k[i];
    }

    __builtin_alloca(0); // This is not necessary in C code but mirrors stack management in assembler.
}