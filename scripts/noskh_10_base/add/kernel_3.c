void add(int *array, int increment, int n) {
    if (n <= 0) return;
    
    int i = 0;
    if (n >= 8) {
        int simd_steps = n & ~7;
        for (; i < simd_steps; i += 8) {
            array[i] += increment;
            array[i + 1] += increment;
            array[i + 2] += increment;
            array[i + 3] += increment;
            array[i + 4] += increment;
            array[i + 5] += increment;
            array[i + 6] += increment;
            array[i + 7] += increment;
        }
    }
    
    for (; i < n; i++) {
        array[i] += increment;
    }
}