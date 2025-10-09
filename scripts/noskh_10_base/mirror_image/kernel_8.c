#include <stddef.h>

int mirror_image(int *arr1, int *arr2, size_t n) {
    if (n <= 0) {
        return 1;
    }

    size_t m = n;
    size_t half = (m + 1) / 2;

    for (size_t i = 0; i < half; ++i) {
        if (arr1[i] != arr2[n - i - 1]) {
            return 0;
        }
    }

    return 1;
}