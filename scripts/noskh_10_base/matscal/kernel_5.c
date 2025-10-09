void matscal(unsigned int *matrix, unsigned int rows, unsigned int cols, unsigned int scalar) {
    if (rows <= 0 || cols <= 0) {
        return;
    }
    
    unsigned int row, col;
    for (row = 0; row < rows; row++) {
        for (col = 0; col < cols; col++) {
            matrix[row * cols + col] *= scalar;
        }
    }
}