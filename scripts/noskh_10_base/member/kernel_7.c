#include <stddef.h>
#include <stdint.h>

int member(const int *arr, size_t n, int x) {
    if (n <= 0) {
        return 0;
    }

    for (size_t i = 0; i < n; ++i) {
        if (arr[i] == x) {
            return 1;
        }
    }

    return 0;
}