#include <stddef.h>
#include <stdint.h>

void replace_first(uint32_t *arr, size_t size) {
    if (size <= 0) return;

    uint32_t first = arr[0];
    size_t i = 0;
    size_t aligned_size = size & ~7;
    
    if (aligned_size) {
        for (size_t block = 0; block < aligned_size; block += 8) {
            for (int j = 0; j < 8; ++j) {
                arr[block + j] = first;
            }
        }
    }
    
    for (i = aligned_size; i < size; ++i) {
        arr[i] = first;
    }
}