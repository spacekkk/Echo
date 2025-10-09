#include <stddef.h>

int sum_abs(const int *arr, size_t count) {
    int sum = 0;
    size_t i = 0;

    if (count <= 0) return 0;

    size_t vectorizable_count = count & (size_t)-8;
    size_t vector_iterations = vectorizable_count / 8;
    
    for (size_t v = 0; v < vector_iterations; v++) {
        for (int j = 0; j < 8; ++j) {
            int val = arr[i+j];
            int abs_val = val < 0 ? -val : val;
            sum += abs_val;
        }
        i += 8;
    }

    for (; i < count; ++i) {
        int val = arr[i];
        int abs_val = val < 0 ? -val : val;
        sum += abs_val;
    }

    return sum;
}