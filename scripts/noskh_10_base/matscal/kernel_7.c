void matscal(int *matrix, int rows, int cols, int scalar) {
    if (rows <= 0 || cols <= 0) return;
    
    int i, j;
    
    for (i = 0; i < rows; ++i) {
        for (j = 0; j < cols; ++j) {
            matrix[i * cols + j] *= scalar;
        }
    }
}