void matadd(int *dst, int *src1, int *src2, int rows, int cols) {
    if (rows <= 0 || cols <= 0) return;

    for (int i = 0; i < rows; i++) {
        for (int j = 0; j < cols; j++) {
            dst[i * cols + j] = src1[i * cols + j] + src2[i * cols + j];
        }
    }
}