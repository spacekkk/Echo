void matinit(int *matrix, int cols, int rows, int value) {
    if (cols <= 0 || rows <= 0) return;

    int aligned_cols = cols & ~7;
    int i = 0, j;
    long *ptr = (long *)matrix;

    __m128i vec_value = _mm_set1_epi32(value);

    for (j = 0; j < rows; j++) {
        int *row_ptr = matrix + j * cols;
        for (i = 0; i < aligned_cols; i += 8) {
            _mm_storeu_si128((__m128i *)(row_ptr + i), vec_value);
            _mm_storeu_si128((__m128i *)(row_ptr + i + 4), vec_value);
        }
        for (; i < cols; ++i) {
            row_ptr[i] = value;
        }
    }
}