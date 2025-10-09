#include <stdint.h>

int prod_elts(uint32_t *arr, int n) {
    if (n <= 0) return 1;

    int prod = 1;
    if (n >= 8) {
        for (int i = 0; i < n; i++) {
            prod *= arr[i];
        }
    } else {
        for (int i = 0; i < n; i++) {
            prod *= arr[i];
        }
    }

    return prod;
}