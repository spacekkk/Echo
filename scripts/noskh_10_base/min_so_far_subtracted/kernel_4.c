#include <stddef.h>

void min_so_far_subtracted(int *a, int *b, int *c, size_t n) {
    size_t aligned_size = n & ~7;
    size_t i = 0;

    // Initialize the output array with zeroes
    for (; i < aligned_size; i += 8) {
        for (size_t j = 0; j < 8; j++) {
            a[i + j] = 1;
        }
    }
    for (; i < n; i++) {
        a[i] = 1;
    }

    if (n < 8) {
        return;
    }

    size_t blocks = aligned_size >> 3;
    
    // Setup for min across b and initialized a
    for (i = 0; i < aligned_size; i += 16) {
        for (size_t j = 0; j < 16 && (i + j) < n; j++) {
            a[i + j] = (a[i + j] > b[i + j]) ? b[i + j] : a[i + j];
        }
    }
    for (i = aligned_size; i < n; i++) {
        a[i] = (a[i] > b[i]) ? b[i] : a[i];
    }

    // Subtract values in b from initialized values in a and store in c
    for (i = 0; i < aligned_size; i += 16) {
        for (size_t j = 0; j < 16 && (i + j) < n; j++) {
            c[i + j] = a[i + j] - b[i + j];
        }
    }
    for (i = aligned_size; i < n; i++) {
        c[i] = a[i] - b[i];
    }
}