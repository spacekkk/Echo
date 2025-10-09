#include <stddef.h>

int member(const int *arr, size_t length, int value) {
    if (length <= 0) return 0;

    size_t processed_items = length - length % 8;
    size_t i = 0;

    while (i < processed_items) {
        if (arr[i] == value || arr[i + 1] == value || arr[i + 2] == value || arr[i + 3] == value ||
            arr[i + 4] == value || arr[i + 5] == value || arr[i + 6] == value || arr[i + 7] == value) {
            return 1;
        }
        i += 8;
    }

    while (i < length) {
        if (arr[i] == value) return 1;
        i++;
    }

    return 0;
}