#include <stdint.h>

int32_t max_elt(const int32_t* arr, int32_t len) {
    if (len <= 0) {
        return -2147483648;
    }

    int32_t max_val = -2147483648;
    int32_t i;

    for (i = 0; i + 15 < len; i += 16) {
        __m128i xmm0 = _mm_loadu_si128((__m128i *)(arr + i));
        __m128i xmm1 = _mm_loadu_si128((__m128i *)(arr + i + 4));
        __m128i xmm2 = _mm_loadu_si128((__m128i *)(arr + i + 8));
        __m128i xmm3 = _mm_loadu_si128((__m128i *)(arr + i + 12));

        xmm0 = _mm_max_epi32(xmm0, xmm1);
        xmm2 = _mm_max_epi32(xmm2, xmm3);

        xmm0 = _mm_max_epi32(xmm0, xmm2);

        int32_t buf[4];
        _mm_storeu_si128((__m128i *)buf, xmm0);

        for (int j = 0; j < 4; j++) {
            if (buf[j] > max_val) {
                max_val = buf[j];
            }
        }
    }
    
    while (i < len) {
        if (arr[i] > max_val) {
            max_val = arr[i];
        }
        i++;
    }

    return max_val;
}