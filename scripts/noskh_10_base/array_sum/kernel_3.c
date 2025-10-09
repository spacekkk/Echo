#include <stddef.h>

int array_sum(const int* array, size_t n) {
    int sum = 0;
    size_t i;

    if (n <= 0) {
        return sum;
    }
    
    size_t n8 = n & ~7;
    for (i = 0; i < n8; i += 8) {
        sum += array[i] + array[i+1] + array[i+2] + array[i+3] + 
               array[i+4] + array[i+5] + array[i+6] + array[i+7];
    }

    for (; i < n; i++) {
        sum += array[i];
    }

    return sum;
}