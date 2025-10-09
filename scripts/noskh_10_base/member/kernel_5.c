#include <stddef.h>
#include <stdint.h>

int member(int *arr, size_t n, int x) {
    if (n <= 0) return 0;

    size_t i;
    for (i = 0; i + 7 < n; i += 8) {
        if (arr[i] == x || arr[i + 1] == x || arr[i + 2] == x || arr[i + 3] == x ||
            arr[i + 4] == x || arr[i + 5] == x || arr[i + 6] == x || arr[i + 7] == x) {
            return 1;
        }
    }

    for (; i < n; ++i) {
        if (arr[i] == x) return 1;
    }

    return 0;
}