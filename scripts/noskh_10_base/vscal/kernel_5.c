void vscal(int *array, int multiplier, int n) {
    if (n <= 0) return;
    
    int i = 0;
    for (; i <= n - 8; i += 8) {
        array[i + 0] *= multiplier;
        array[i + 1] *= multiplier;
        array[i + 2] *= multiplier;
        array[i + 3] *= multiplier;
        array[i + 4] *= multiplier;
        array[i + 5] *= multiplier;
        array[i + 6] *= multiplier;
        array[i + 7] *= multiplier;
    }
    
    for (; i < n; i++) {
        array[i] *= multiplier;
    }
}