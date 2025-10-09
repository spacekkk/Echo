void matscal(int *matrix, int rows, int cols, int scalar) {
    int i, j;

    if (cols <= 0 || rows <= 0) return;

    for (i = 0; i < rows; ++i) {
        for (j = 0; j < cols; ++j) {
            matrix[i * cols + j] *= scalar;
        }
    }
}