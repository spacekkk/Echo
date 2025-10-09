#include <stddef.h>

int prod_elts(int *arr, size_t n) {
    if (n <= 0) return 1;
    int prod = 1;
    for (size_t i = 0; i < n; i++) {
        prod *= arr[i];
    }
    return prod;
}