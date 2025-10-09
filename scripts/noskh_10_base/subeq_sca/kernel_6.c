void subeq_sca(int *array, int subtract_value, int n) {
    if (n <= 0) return;

    int aligned_n = n & ~7;
    if (aligned_n >= 8) {
        for (int i = 0; i < aligned_n; i += 8) {
            array[i] -= subtract_value;
            array[i + 1] -= subtract_value;
            array[i + 2] -= subtract_value;
            array[i + 3] -= subtract_value;
            array[i + 4] -= subtract_value;
            array[i + 5] -= subtract_value;
            array[i + 6] -= subtract_value;
            array[i + 7] -= subtract_value;
        }
    }
    
    for (int i = aligned_n; i < n; ++i) {
        array[i] -= subtract_value;
    }
}