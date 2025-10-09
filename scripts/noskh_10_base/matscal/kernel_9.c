void matscal(int *matrix, int rows, int cols, int scalar) {
    if (rows <= 0 || cols <= 0) return;
    
    int aligned_cols = (cols & ~7);
    int *end_row = matrix + rows * cols;

    for (int *row = matrix; row < end_row; row += cols) {
        int *col = row;

        for (; col < row + aligned_cols; col += 8) {
            for (int i = 0; i < 8; i++) {
                col[i] *= scalar;
            }
        }

        for (; col < row + cols; col++) {
            *col *= scalar;
        }
    }
}