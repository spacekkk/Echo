void matmul_sca(int *A, int *B, int *C, int rows, int cols, int scalar) {
    if (rows <= 0 || cols <= 0) return;

    for (int i = 0; i < rows; i++) {
        for (int j = 0; j < cols; j++) {
            C[i * cols + j] = A[i * cols + j] * scalar;
        }
    }
}