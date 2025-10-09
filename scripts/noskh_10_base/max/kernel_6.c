#include <stddef.h>
#include <stdint.h>

size_t max(int32_t *array, size_t n) {
    if (n <= 0) {
        return SIZE_MAX;
    }

    size_t max_index = SIZE_MAX;
    int32_t max_value = INT32_MIN;
    size_t i = 0;

    size_t n_aligned = n & ~3;
    for (; i < n_aligned; i += 4) {
        int32_t val = array[i];
        if (val > max_value) {
            max_index = i;
            max_value = val;
        }
        val = array[i + 1];
        if (val > max_value) {
            max_index = i + 1;
            max_value = val;
        }
        val = array[i + 2];
        if (val > max_value) {
            max_index = i + 2;
            max_value = val;
        }
        val = array[i + 3];
        if (val > max_value) {
            max_index = i + 3;
            max_value = val;
        }
    }

    size_t n_remainder = n & 3;
    for (; n_remainder > 0; --n_remainder, ++i) {
        int32_t val = array[i];
        if (val > max_value) {
            max_index = i;
            max_value = val;
        }
    }

    return max_index;
}