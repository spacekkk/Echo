#include <stdint.h>
#include <stddef.h>

int eq(const int *arr1, const int *arr2, size_t len) {
    if (len <= 0)
        return 1;

    size_t aligned_len = len & ~7;
    for (size_t i = 0; i < aligned_len; i += 8) {
        if ((arr1[i] != arr2[i]) || (arr1[i+1] != arr2[i+1]) ||
            (arr1[i+2] != arr2[i+2]) || (arr1[i+3] != arr2[i+3]) ||
            (arr1[i+4] != arr2[i+4]) || (arr1[i+5] != arr2[i+5]) ||
            (arr1[i+6] != arr2[i+6]) || (arr1[i+7] != arr2[i+7]))
            return 0;
    }

    for (size_t i = aligned_len; i < len; i++) {
        if (arr1[i] != arr2[i])
            return 0;
    }

    return 1;
}