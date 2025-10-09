void vfill(int *arr, int value, int len) {
    if (len <= 0) return;

    long idx = 0;
    int simd_width = 8;  
    if (len >= simd_width) {
        long num_simd_ops = len & -simd_width;
        __m128i vec_value = _mm_set1_epi32(value);

        for (; idx <= num_simd_ops - simd_width; idx += simd_width) {
            _mm_storeu_si128((__m128i *)(arr + idx), vec_value);
            _mm_storeu_si128((__m128i *)(arr + idx + simd_width / 4), vec_value);
            _mm_storeu_si128((__m128i *)(arr + idx + 2 * simd_width / 4), vec_value);
            _mm_storeu_si128((__m128i *)(arr + idx + 3 * simd_width / 4), vec_value);
        }
    }
    
    for (; idx < len; ++idx) {
        arr[idx] = value;
    }
}