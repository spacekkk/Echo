#include <stddef.h>

int prod_elts(int* arr, size_t n) {
    if (n <= 0) {
        return 1;
    }

    int product = 1;
    size_t i;
    for (i = 0; i < n; i++) {
        product *= arr[i];
    }

    return product;
}