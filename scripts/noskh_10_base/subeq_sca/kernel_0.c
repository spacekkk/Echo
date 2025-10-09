void subeq_sca(int *array, int offset, int length) {
    if (length <= 0) return;

    int i = 0;

    if (length >= 8) {
        int simd_length = length & -8;
        int simd_offset = offset;
        int *end = array + simd_length;

        while (array + i < end) {
            __m128i val = _mm_set1_epi32(simd_offset);
            for (int j = 0; j < 4; ++j) {
                __m128i data1 = _mm_loadu_si128((__m128i *)(array + i));
                data1 = _mm_sub_epi32(data1, val);
                _mm_storeu_si128((__m128i *)(array + i), data1);
                __m128i data2 = _mm_loadu_si128((__m128i *)(array + i + 4));
                data2 = _mm_sub_epi32(data2, val);
                _mm_storeu_si128((__m128i *)(array + i + 4), data2);
                i += 8;
            }
        }

        if (simd_length < length) {
            for (; i < length; ++i) {
                array[i] -= offset;
            }
        }
    } else {
        while (i < length) {
            array[i] -= offset;
            ++i;
        }
    }
}