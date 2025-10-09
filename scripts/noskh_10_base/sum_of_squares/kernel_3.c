#include <stddef.h>
#include <stdint.h>

int sum_of_squares(const int *arr, size_t size) {
    if (size <= 0) {
        return 0;
    }

    size_t i = 0;
    int sum = 0;

    if (size >= 8) {
        size_t limit = size & ~7;
        for (; i < limit; i += 8) {
            sum += arr[i] * arr[i];
            sum += arr[i + 1] * arr[i + 1];
            sum += arr[i + 2] * arr[i + 2];
            sum += arr[i + 3] * arr[i + 3];
            sum += arr[i + 4] * arr[i + 4];
            sum += arr[i + 5] * arr[i + 5];
            sum += arr[i + 6] * arr[i + 6];
            sum += arr[i + 7] * arr[i + 7];
        }
    }

    for (; i < size; i++) {
        sum += arr[i] * arr[i];
    }

    return sum;
}