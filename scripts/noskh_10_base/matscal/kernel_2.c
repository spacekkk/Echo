void matscal(int *matrix, int rows, int cols, int scalar) {
    if (rows <= 0 || cols <= 0) return;
    
    int row, col;
    for (row = 0; row < rows; ++row) {
        for (col = 0; col < cols; ++col) {
            matrix[row * cols + col] *= scalar;
        }
    }
}