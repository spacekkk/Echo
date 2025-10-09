void matadd(int *A, int *B, int *C, int numRows, int numCols) {
    if (numRows <= 0 || numCols <= 0) {
        return;
    }
    for (int i = 0; i < numRows; i++) {
        for (int j = 0; j < numCols; j++) {
            C[i * numCols + j] = A[i * numCols + j] + B[i * numCols + j];
        }
    }
}