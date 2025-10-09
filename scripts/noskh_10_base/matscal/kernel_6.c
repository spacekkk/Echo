void matscal(int *matrix, int cols, int rows, int scalar) {
    if (cols <= 0 || rows <= 0) return;
    
    int fullCols = (cols / 8) * 8;
    
    for (int i = 0; i < rows; i++) {
        int *row = matrix + i * cols;
        
        for (int j = 0; j < fullCols; j += 8) {
            row[j] *= scalar;
            row[j + 1] *= scalar;
            row[j + 2] *= scalar;
            row[j + 3] *= scalar;
            row[j + 4] *= scalar;
            row[j + 5] *= scalar;
            row[j + 6] *= scalar;
            row[j + 7] *= scalar;
        }
        
        for (int j = fullCols; j < cols; j++) {
            row[j] *= scalar;
        }
    }
}