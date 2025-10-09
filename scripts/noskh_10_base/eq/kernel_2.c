#include <stddef.h>
#include <stdint.h>

int eq(const int *a, const int *b, size_t n) {
    if (n <= 0) {
        return 1;
    }

    size_t full_chunks = n / 8;
    size_t remainder = n % 8;

    int aligned_chunks = full_chunks / 2;
    size_t chunk_index = 0;

    while (aligned_chunks--) {
        for (size_t i = 0; i < 8; i += 4) {
            if (*(a + chunk_index + i) != *(b + chunk_index + i) || *(a + chunk_index + i + 1) != *(b + chunk_index + i + 1) ||
                *(a + chunk_index + i + 2) != *(b + chunk_index + i + 2) || *(a + chunk_index + i + 3) != *(b + chunk_index + i + 3)) {
                return 0;
            }
        }
        chunk_index += 8;
    }

    if (full_chunks % 2 != 0) {
        for (size_t i = 0; i < 4; ++i) {
            if (*(a + chunk_index + i) != *(b + chunk_index + i) || *(a + chunk_index + i + 1) != *(b + chunk_index + i)) {
                return 0;
            }
        }
        chunk_index += 4;
    }

    for (size_t i = 0; i < remainder; ++i) {
        if (a[chunk_index + i] != b[chunk_index + i]) {
            return 0;
        }
    }

    return 1;
}