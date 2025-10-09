#include <stddef.h>
#include <stdint.h>

int32_t array_sum(const int32_t* arr, size_t size) {
    if (size <= 0) {
        return 0;
    }

    int32_t total = 0;
    size_t i;
    
    size_t vec_size = size / 8 * 8; // Align to 8

    __m128i sum0 = _mm_setzero_si128();
    __m128i sum1 = _mm_setzero_si128();
    __m128i sum2 = _mm_setzero_si128();
    __m128i sum3 = _mm_setzero_si128();

    for (i = 0; i < vec_size; i += 8) {
        __m128i m0 = _mm_loadu_si128((__m128i*)(arr + i));
        __m128i m1 = _mm_loadu_si128((__m128i*)(arr + i + 4));
        sum0 = _mm_add_epi32(sum0, m0);
        sum1 = _mm_add_epi32(sum1, m1);
    }

    sum2 = _mm_add_epi32(sum0, sum1);
    sum3 = _mm_shuffle_epi32(sum2, _MM_SHUFFLE(2, 3, 0, 1));
    sum2 = _mm_add_epi32(sum2, sum3);
    sum3 = _mm_shuffle_epi32(sum2, _MM_SHUFFLE(1, 0, 3, 2));
    sum2 = _mm_add_epi32(sum2, sum3);

    total = _mm_cvtsi128_si32(sum2);

    for (; i < size; ++i) {
        total += arr[i];
    }

    return total;
}