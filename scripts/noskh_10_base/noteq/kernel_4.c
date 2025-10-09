#include <stddef.h>
#include <stdint.h>

int noteq(const int *a, const int *b, size_t size) {
    if (size <= 0) {
        return 0;
    }
    
    size_t aligned_size = (size / 8) * 8;
    size_t i;

    for (i = 0; i < aligned_size; i += 16) {
        for (int j = 0; j < 16 && i + j < size; ++j) {
            if (a[i + j] != b[i + j]) {
                return 1;
            }
        }
    }

    for (i = aligned_size; i < size; ++i) {
        if (a[i] != b[i]) {
            return 1;
        }
    }

    return 0;
}