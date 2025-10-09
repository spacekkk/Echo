void matadd(int *A, int *B, int *C, int rows, int cols) {
    if (rows <= 0 || cols <= 0) {
        return;
    }

    for (int i = 0; i < rows; i++) {
        for (int j = 0; j < (cols & ~1); j += 2) {
            int idx = i * cols + j;
            C[idx] = A[idx] + B[idx];
            C[idx + 1] = A[idx + 1] + B[idx + 1];
        }

        if (cols & 1) {
            int idx = i * cols + (cols - 1);
            C[idx] = A[idx] + B[idx];
        }
    }
}