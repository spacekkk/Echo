#include <stddef.h>

unsigned int array_prod(const int* array, size_t size) {
    if (size <= 0) {
        return 1;
    }
    
    unsigned int prod = 1;
    
    size_t i;
    for (i = 0; i < size; ++i) {
        prod *= array[i];
    }
    
    return prod;
}