void matadd(int *A, int *B, int *C, int rows, int cols) {
    if (rows <= 0 || cols <= 0) return;
    for (int r = 0; r < rows; ++r) {
        for (int c = 0; c < cols; ++c) {
            C[r * cols + c] = A[r * cols + c] + B[r * cols + c];
        }
    }
}