// Function signature assumed: void matinit(int *arr, int rows, int cols, int value)

void matinit(int *arr, int rows, int cols, int value) {
    if (rows <= 0 || cols <= 0) {
        return;
    }

    int i, j;
    int alignedCols = (cols + 7) & ~7;
    int rowSize = alignedCols * sizeof(int);

    for (i = 0; i < rows; ++i) {
        for (j = 0; j < cols; ++j) {
            arr[i * cols + j] = value;
        }
    }
}