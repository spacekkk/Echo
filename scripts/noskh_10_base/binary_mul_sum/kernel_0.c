int binary_mul_sum(int *a, int *b, int n) {
    if (n <= 0) return 0;
    int sum = 0;
    if (n < 8 || ((a + n <= b) || (b + n <= a))) {
        for (int i = 0; i < n; i++) {
            a[i] += b[i];
            sum += a[i] * b[i];
        }
    } else {
        int i = 0;
        __m128i s = _mm_setzero_si128();
        for (; i <= n - 8; i += 8) {
            __m128i a0 = _mm_loadu_si128((__m128i*)&a[i]);
            __m128i a1 = _mm_loadu_si128((__m128i*)&a[i + 4]);
            __m128i b0 = _mm_loadu_si128((__m128i*)&b[i]);
            __m128i b1 = _mm_loadu_si128((__m128i*)&b[i + 4]);
            a0 = _mm_add_epi32(a0, b0);
            a1 = _mm_add_epi32(a1, b1);
            _mm_storeu_si128((__m128i*)&a[i], a0);
            _mm_storeu_si128((__m128i*)&a[i + 4], a1);
            __m128i result0 = _mm_mul_epu32(a0, b0);
            __m128i result1 = _mm_mul_epu32(a1, b1);
            __m128i temp0 = _mm_srli_si128(result0, 4);
            __m128i temp1 = _mm_srli_si128(result1, 4);
            result0 = _mm_add_epi32(result0, temp0);
            result1 = _mm_add_epi32(result1, temp1);
            s = _mm_add_epi32(s, _mm_add_epi32(result0, result1));
        }
        sum = _mm_cvtsi128_si32(_mm_hadd_epi32(s, s));
        for (; i < n; i++) {
            a[i] += b[i];
            sum += a[i] * b[i];
        }
    }
    return sum;
}