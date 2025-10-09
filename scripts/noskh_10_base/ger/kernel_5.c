#include <stddef.h>

void ger(int n, int m, float *x, float *y, float *A) {
    if (n <= 0 || m <= 0) return;
    
    for (size_t i = 0; i < n; i++) {
        for (size_t j = 0; j < m; j++) {
            A[i * m + j] += x[i] * y[j];
        }
    }
}