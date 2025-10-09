#include <stdbool.h>
#include <stddef.h>
#include <stdint.h>

bool arrays_not_equal(const int32_t *arr1, const int32_t *arr2, size_t len) {
    if (len <= 0) {
        return false;
    }

    size_t aligned_len = len & ~0x7;
    size_t i = 0;

    if (aligned_len >= 8) {
        __m128i mask = _mm_set1_epi32(0xFFFF);
        __m128i result0 = _mm_setzero_si128();
        __m128i result1 = _mm_setzero_si128();

        for (; i < aligned_len; i += 8) {
            __m128i vec1_0 = _mm_loadu_si128((__m128i*)(arr1 + i));
            __m128i vec1_1 = _mm_loadu_si128((__m128i*)(arr1 + i + 4));
            __m128i vec2_0 = _mm_loadu_si128((__m128i*)(arr2 + i));
            __m128i vec2_1 = _mm_loadu_si128((__m128i*)(arr2 + i + 4));

            __m128i cmp0 = _mm_cmpeq_epi32(vec1_0, vec2_0);
            __m128i cmp1 = _mm_cmpeq_epi32(vec1_1, vec2_1);

            cmp0 = _mm_andnot_si128(cmp0, mask);
            result0 = _mm_or_si128(result0, cmp0);

            cmp1 = _mm_andnot_si128(cmp1, mask);
            result1 = _mm_or_si128(result1, cmp1);
        }

        __m128i final_result = _mm_or_si128(result0, result1);
        if (_mm_movemask_epi8(final_result) != 0) {
            return true;
        }
    }

    for (; i < len; ++i) {
        if (arr1[i] != arr2[i]) {
            return true;
        }
    }

    return false;
}