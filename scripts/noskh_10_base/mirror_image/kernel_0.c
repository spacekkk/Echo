#include <stddef.h>
#include <stdint.h>

int mirror_image(int *array1, int *array2, size_t len) {
    if (len <= 0) {
        return 1;
    }

    size_t half_len = len / 2;
    size_t mid_point = (len % 2 == 0) ? half_len : half_len + 1;
    size_t offset = len - 1;

    for (size_t i = 0; i < mid_point; ++i) {
        int val1 = array1[i];
        int val2 = array2[offset - i];
        if (val1 != val2) {
            return 0;
        }
    }

    return 1;
}