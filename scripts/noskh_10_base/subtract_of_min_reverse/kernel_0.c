#include <stddef.h>

void subtract_of_min_reverse(int *a, int *b, int *c, int n) {
    if (n <= 0) return;

    int end = n & ~7;
    size_t i = 0;
    size_t j = n - 1;
    
    for (; i < end; i += 8, j -= 8) {
        for (size_t k = 0; k < 8; ++k) {
            int a_val = a[i + k];
            int b_val = b[j - k];
            int min_val = a[j - k] < b_val ? a[j - k] : b_val;
            c[i + k] = a_val - min_val;
        }
    }
    
    for (; i < n; ++i, --j) {
        int a_val = a[i];
        int b_val = b[j];
        int min_val = a[j] < b_val ? a[j] : b_val;
        c[i] = a_val - min_val;
    }
}