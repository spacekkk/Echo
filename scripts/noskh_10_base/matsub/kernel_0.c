void matsub(int *a, int *b, int n, int m) {
    if (m <= 0 || n <= 0) return;

    int rows = m, cols = n;
    int alignedCols = (cols & ~7) + ((cols & 7) ? 8 : 0);
    int loops = alignedCols >> 3;
    int leftoverCols = cols & 7;

    for (int row = 0; row < rows; row++) {
        int *rowA = a + row * cols;
        int *rowB = b + row * cols;
        __m128i vecA, vecB;

        for (int colSet = 0; colSet < loops; colSet++) {
            vecB = _mm_loadu_si128((__m128i *)&rowB[colSet * 8]);
            vecA = _mm_loadu_si128((__m128i *)&rowA[colSet * 8]);
            vecB = _mm_sub_epi32(vecA, vecB);
            _mm_storeu_si128((__m128i *)&rowB[colSet * 8], vecB);
        }

        for (int leftoverCol = loops * 8; leftoverCol < cols; leftoverCol++) {
            rowB[leftoverCol] -= rowA[leftoverCol];
        }
    }
}