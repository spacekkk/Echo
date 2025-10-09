#include <stddef.h>

int sum_of_squares(const int* array, size_t size) {
    if (size <= 0) {
        return 0;
    }

    int sum = 0;
    size_t i = 0;

    size_t blocks = size / 8;
    for (size_t b = 0; b < blocks; ++b) {
        for (size_t j = 0; j < 8; ++j) {
            sum += array[i] * array[i];
            i++;
        }
    }

    for (; i < size; ++i) {
        sum += array[i] * array[i];
    }

    return sum;
}