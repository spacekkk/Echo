void matsub(int *a, int *b, int rows, int cols) {
    if (rows <= 0 || cols <= 0) {
        return;
    }

    int aligned_cols = cols & ~7;
    int vectorizable_cols = aligned_cols;
    
    for (int r = 0; r < rows; ++r) {
        int *a_ptr = a + r * cols;
        int *b_ptr = b + r * cols;

        for (int c = 0; c < vectorizable_cols; c += 8) {
            for (int i = 0; i < 8; ++i) {
                a_ptr[c + i] -= b_ptr[c + i];
            }
        }

        for (int c = vectorizable_cols; c < cols; ++c) {
            a_ptr[c] -= b_ptr[c];
        }
    }
}