void vscal(int *array, int scalar, int n) {
    if (n <= 0) {
        return;
    }

    int i;
    for (i = 0; i <= n - 8; i += 8) {
        array[i] *= scalar;
        array[i + 1] *= scalar;
        array[i + 2] *= scalar;
        array[i + 3] *= scalar;
        array[i + 4] *= scalar;
        array[i + 5] *= scalar;
        array[i + 6] *= scalar;
        array[i + 7] *= scalar;
    }
    
    for (; i < n; ++i) {
        array[i] *= scalar;
    }
}