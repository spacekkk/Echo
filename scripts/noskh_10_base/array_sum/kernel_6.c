#include <stddef.h>

int array_sum(const int *array, size_t length) {
    int sum = 0;
    size_t i;

    if (length <= 0) {
        return sum;
    }

    size_t limit = length & ~7;
    for (i = 0; i < limit; i += 8) {
        sum += array[i] + array[i+1] + array[i+2] + array[i+3] + 
               array[i+4] + array[i+5] + array[i+6] + array[i+7];
    }
    
    for (; i < length; i++) {
        sum += array[i];
    }

    return sum;
}