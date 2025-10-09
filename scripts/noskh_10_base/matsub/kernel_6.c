void matsub(int *A, int *B, int rows, int cols) {
    if (rows <= 0 || cols <= 0) return;

    int paddedCols = (cols + 7) & ~7;
    int halfCols = paddedCols / 2;
    int row, col;

    for (row = 0; row < rows; row++) {
        for (col = 0; col < halfCols * 2; col += 2) {
            int a1 = B[row * cols + col];
            int a2 = B[row * cols + col + 1];
            A[row * cols + col] -= a1;
            A[row * cols + col + 1] -= a2;
        }

        if (cols & 1) {
            A[row * cols + paddedCols - 1] -= B[row * cols + paddedCols - 1];
        }
    }
}