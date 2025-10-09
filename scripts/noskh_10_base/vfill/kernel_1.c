#include <stddef.h>

void vfill(int *array, int value, size_t count) {
    size_t i = 0;
    __m128i v = _mm_set1_epi32(value);
    for (; i + 7 < count; i += 8) {
        _mm_storeu_si128((__m128i *)&array[i], v);
        _mm_storeu_si128((__m128i *)&array[i + 4], v);
    }
    for (; i < count; ++i) {
        array[i] = value;
    }
}