void matinit(int *array, int rows, int cols, int value) {
    if (rows <= 0 || cols <= 0) return;

    int total = rows * ((cols + 7) & -8);
    int i = 0;
    for (; i + 8 <= total; i += 8) {
        array[i] = value;
        array[i+1] = value;
        array[i+2] = value;
        array[i+3] = value;
        array[i+4] = value;
        array[i+5] = value;
        array[i+6] = value;
        array[i+7] = value;
    }
    
    for (; i < total; i++) {
        array[i] = value;
    }
}