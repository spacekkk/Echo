void matscal(int* matrix, int rows, int cols, int scalar) {
    if (rows <= 0 || cols <= 0) return;

    int row_index;
    for (row_index = 0; row_index < rows; ++row_index) {
        int col_index;
        int* row_ptr = matrix + row_index * cols;
        for (col_index = 0; col_index < cols; ++col_index) {
            row_ptr[col_index] *= scalar;
        }
    }
}