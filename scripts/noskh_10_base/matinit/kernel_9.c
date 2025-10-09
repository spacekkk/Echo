void matinit(int *matrix, int rows, int cols, int value) {
    if (rows <= 0 || cols <= 0)
        return;

    int columns_aligned = cols & ~7;
    int row_size = cols;
    long total_elements = (long)rows * cols;
    long full_vloads = columns_aligned / 8;
    long remaining = cols - columns_aligned;

    for (int r = 0; r < rows; r++) {
        int *row_ptr = matrix + r * row_size;
        long i;
        for (i = 0; i < full_vloads * 8; i += 8) {
            row_ptr[i] = value;
            row_ptr[i + 1] = value;
            row_ptr[i + 2] = value;
            row_ptr[i + 3] = value;
            row_ptr[i + 4] = value;
            row_ptr[i + 5] = value;
            row_ptr[i + 6] = value;
            row_ptr[i + 7] = value;
        }
        for (i = columns_aligned; i < cols; i++) {
            row_ptr[i] = value;
        }
    }
}