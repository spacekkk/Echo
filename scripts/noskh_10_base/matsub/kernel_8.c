void matsub(int *A, int *B, int rows, int cols) {
    if (rows <= 0 || cols <= 0) return;
    
    for (int i = 0; i < rows; ++i) {
        for (int j = 0; j < cols; ++j) {
            A[i * cols + j] -= B[i * cols + j];
        }
    }
}