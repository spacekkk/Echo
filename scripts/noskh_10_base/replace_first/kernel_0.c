#include <stddef.h>

void replace_first(int *arr, size_t n) {
    if (n <= 0) return;

    int first = arr[0];
    size_t i;

    if (n >= 8) {
        size_t remainder = n % 8;
        size_t chunks = n / 8;

        for (i = 0; i < chunks * 8; i += 8) {
            arr[i] = first;
            arr[i + 1] = first;
            arr[i + 2] = first;
            arr[i + 3] = first;
            arr[i + 4] = first;
            arr[i + 5] = first;
            arr[i + 6] = first;
            arr[i + 7] = first;
        }

        for (size_t j = 0; j < remainder; ++j) {
            arr[i + j] = first;
        }
    } else {
        for (i = 0; i < n; ++i) {
            arr[i] = first;
        }
    }
}