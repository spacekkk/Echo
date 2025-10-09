#include <stddef.h>
#include <stdint.h>

int sum_abs(const int *array, size_t length) {
    int sum = 0;

    if (length <= 0) {
        return 0;
    }

    size_t limit = length & ~0x7;
    size_t i = 0;

    while (i < limit) {
        for (size_t j = 0; j < 8 && i < limit; ++j, ++i) {
            sum += array[i] < 0 ? -array[i] : array[i];
        }
    }

    for (; i < length; ++i) {
        sum += array[i] < 0 ? -array[i] : array[i];
    }

    return sum;
}