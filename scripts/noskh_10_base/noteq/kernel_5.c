#include <stdbool.h>
#include <stddef.h>
#include <stdint.h>

bool noteq(const int32_t *array1, const int32_t *array2, size_t n) {
    if (n <= 0) {
        return false;
    }

    size_t i = 0;
    size_t blocks = n / 8;
    size_t remaining = n % 8;

    for (size_t block = 0; block < blocks; ++block) {
        for (int j = 0; j < 8; ++j, ++i) {
            if (array1[i] != array2[i]) {
                return true;
            }
        }
    }

    for (size_t j = 0; j < remaining; ++j, ++i) {
        if (array1[i] != array2[i]) {
            return true;
        }
    }

    return false;
}