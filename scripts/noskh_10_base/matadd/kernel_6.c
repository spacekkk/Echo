void matadd(int *a, int *b, int rows, int cols) {
    if (rows <= 0 || cols <= 0)
        return;

    int rows_aligned = (rows & ~7);
    int cols_aligned = (cols & ~7);

    for (int i = 0; i < rows; i++) {
        int j = 0;
        for (; j < cols_aligned; j += 8) {
            int idx = i * cols + j;
            __m128i *a_ptr = (__m128i *)(a + idx);
            __m128i *b_ptr = (__m128i *)(b + idx);
            __m128i v1 = _mm_loadu_si128(a_ptr);
            __m128i v2 = _mm_loadu_si128(b_ptr);
            __m128i r = _mm_add_epi32(v1, v2);
            _mm_storeu_si128(a_ptr, r);

            v1 = _mm_loadu_si128(a_ptr+1);
            v2 = _mm_loadu_si128(b_ptr+1);
            r = _mm_add_epi32(v1, v2);
            _mm_storeu_si128(a_ptr+1, r);
        }

        for (; j < cols; j++) {
            a[i * cols + j] += b[i * cols + j];
        }
    }
}