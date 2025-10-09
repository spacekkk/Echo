#include <stddef.h>

void vfill(int *array, size_t n, int value) {
    if (n <= 0) return;
    
    for (size_t i = 0; i < n; i++) {
        array[i] = value;
    }
}