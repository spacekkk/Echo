#include <stddef.h>

int array_sum(const int *array, size_t n) {
    int sum = 0;

    if (n <= 0) {
        return sum;
    }

    size_t i = 0;

    // Vectorized loop for larger arrays
    if (n >= 8) {
        size_t limit = n & ~(size_t)7;  // Largest multiple of 8 less than n
        __m128i sum1 = _mm_setzero_si128();
        __m128i sum2 = _mm_setzero_si128();

        while (i < limit) {
            __m128i vec1 = _mm_loadu_si128((__m128i *)&array[i]);
            __m128i vec2 = _mm_loadu_si128((__m128i *)&array[i+4]);
            sum1 = _mm_add_epi32(sum1, vec1);
            sum2 = _mm_add_epi32(sum2, vec2);
            i += 8;
        }

        // Horizontal addition of sums
        sum1 = _mm_add_epi32(sum1, sum2);
        sum1 = _mm_hadd_epi32(sum1, sum1);
        sum1 = _mm_hadd_epi32(sum1, sum1);

        sum = _mm_extract_epi32(sum1, 0);
    }

    // Handle remaining elements
    for (; i < n; ++i) {
        sum += array[i];
    }

    return sum;
}