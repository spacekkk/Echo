#include <stddef.h>
#include <stdint.h>

uint32_t array_prod(const uint32_t *array, size_t size) {
    if (size <= 0) return 1;

    uint32_t product = 1;

    if (size >= 8) {
        size_t limit = size & ~7; 
        for (size_t i = 0; i < limit; i += 8) {
            uint64_t chunk_product = 1;

            for (int j = 0; j < 8; ++j) {
                chunk_product *= array[i + j];
            }

            product *= (chunk_product & 0xFFFFFFFF) * (chunk_product >> 32);
        }

        size_t remainder = size - limit;
        for (size_t i = limit; i < limit + remainder; ++i) {
            product *= array[i];
        }
    } else {
        for (size_t i = 0; i < size; ++i) {
            product *= array[i];
        }
    }

    return product;
}