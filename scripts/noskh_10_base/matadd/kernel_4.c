void matadd(int *a, int *b, int *c, int rows, int cols) {
    if (rows <= 0 || cols <= 0) return;

    for (int i = 0; i < rows; i++) {
        for (int j = 0; j < cols; j++) {
             c[i * cols + j] = a[i * cols + j] + b[i * cols + j];
        }
    }
}