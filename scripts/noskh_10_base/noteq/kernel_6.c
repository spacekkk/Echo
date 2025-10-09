#include <stddef.h>

int noteq(const int *a, const int *b, size_t length) {
    size_t i = 0;
    if (length <= 8) {
        while (i < length) {
            if (a[i] != b[i]) {
                return 1;
            }
            i++;
        }
        return 0;
    }

    size_t len = length & ~7;
    for (; i < len; i += 16) {
        __m128i va0 = _mm_loadu_si128((__m128i*)(a + i));
        __m128i vb0 = _mm_loadu_si128((__m128i*)(b + i));
        __m128i cmp = _mm_cmpeq_epi32(va0, vb0);
        int result = _mm_movemask_epi8(cmp);

        if (result != 0xffff) {
            return 1;
        }

        __m128i va1 = _mm_loadu_si128((__m128i*)(a + i + 4));
        __m128i vb1 = _mm_loadu_si128((__m128i*)(b + i + 4));
        cmp = _mm_cmpeq_epi32(va1, vb1);
        result = _mm_movemask_epi8(cmp);

        if (result != 0xffff) {
            return 1;
        }
    }

    for (; i < length; i++) {
        if (a[i] != b[i]) {
            return 1;
        }
    }

    return 0;
}