void matinit(float *matrix, int rows, int cols, float value) {
    if (rows <= 0 || cols <= 0) return;

    int r, c;
    int alignedCols = cols & ~7;
    int remainder = cols & 7;

    for (r = 0; r < rows; r++) {
        for (c = 0; c < alignedCols; c += 8) {
            matrix[r * cols + c] = value;
            matrix[r * cols + c + 1] = value;
            matrix[r * cols + c + 2] = value;
            matrix[r * cols + c + 3] = value;
            matrix[r * cols + c + 4] = value;
            matrix[r * cols + c + 5] = value;
            matrix[r * cols + c + 6] = value;
            matrix[r * cols + c + 7] = value;
        }

        for (; c < cols; c++) {
            matrix[r * cols + c] = value;
        }
    }
}