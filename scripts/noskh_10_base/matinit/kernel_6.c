void matinit(int *matrix, int rows, int cols, int value) {
    if (rows <= 0 || cols <= 0) return;

    int padded_cols = (cols + 7) & ~7; // Align to 8
    int num_elements = rows * padded_cols;

    for (int i = 0; i < rows; ++i) {
        for (int j = 0; j < cols; ++j) {
            matrix[i * cols + j] = value;
        }
        for (int j = cols; j < padded_cols; ++j) {
            matrix[i * cols + j] = value; // padding is also set
        }
    }
}