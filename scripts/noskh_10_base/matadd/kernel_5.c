void matadd(int *A, int *B, int *C, int rows, int cols) {
    if (rows <= 0 || cols <= 0) return;
    
    int i, j;
    for (i = 0; i < rows; i++) {
        for (j = 0; j < cols; j++) {
            C[i * cols + j] = A[i * cols + j] + B[i * cols + j];
        }
    }
}