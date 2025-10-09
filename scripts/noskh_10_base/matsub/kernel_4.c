void matsub(int *dst, const int *src, int rows, int cols) {
    if (rows <= 0 || cols <= 0) return;
    int alignedCols = cols & ~7;
    int processElements = alignedCols;
    int extraElements = cols - alignedCols;
    
    for (int i = 0; i < rows; ++i) {
        int j;
        for (j = 0; j < processElements; j += 8) {
            for (int k = 0; k < 8; ++k) {
                dst[i * cols + j + k] -= src[i * cols + j + k];
            }
        }

        for (; j < cols; ++j) {
            dst[i * cols + j] -= src[i * cols + j];
        }
    }
}