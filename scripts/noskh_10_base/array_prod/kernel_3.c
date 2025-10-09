#include <stddef.h>

int array_prod(const int *arr, size_t n) {
    if (n <= 0) return 1;
    
    int result = 1;
    size_t i = 0;

    while (i < n) {
        result *= arr[i];
        i++;
    }

    return result;
}