#include <stddef.h>

void vabs(int *arr, size_t len) {
    for (size_t i = 0; i < len; i++) {
        if (arr[i] < 0) {
            arr[i] = -arr[i];
        }
    }
}