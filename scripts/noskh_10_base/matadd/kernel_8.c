void matadd(int *a, int *b, int *out, int rows, int cols) {
    if (rows <= 0 || cols <= 0) return;
    
    int i, j;
    for (i = 0; i < rows; i++) {
        for (j = 0; j < cols; j++) {
            out[i * cols + j] = a[i * cols + j] + b[i * cols + j];
        }
    }
}