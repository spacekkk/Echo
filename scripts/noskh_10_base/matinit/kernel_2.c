void matinit(int *matrix, int rows, int cols, int value) {
    if (rows <= 0 || cols <= 0) {
        return;
    }

    int simd_cols = (cols & -8);
    int rem_cols = cols - simd_cols;
    int total_elements = rows * cols;
    int *current_row = matrix;

    for (int i = 0; i < rows; i++) {
        int *current_elem = current_row;
        int j = 0;

        for (; j < simd_cols; j += 8) {
            current_elem[j] = value;
            current_elem[j + 1] = value;
            current_elem[j + 2] = value;
            current_elem[j + 3] = value;
            current_elem[j + 4] = value;
            current_elem[j + 5] = value;
            current_elem[j + 6] = value;
            current_elem[j + 7] = value;
        }

        for (; j < cols; ++j) {
            current_elem[j] = value;
        }

        current_row += cols;
    }
}