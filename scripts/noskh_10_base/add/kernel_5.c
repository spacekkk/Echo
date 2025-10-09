void add(int* array, int value, int n) {
    if (n <= 0) return;
    
    int aligned_n = n & ~7;
    for (int i = 0; i < aligned_n; i += 8) {
        array[i] += value;
        array[i + 1] += value;
        array[i + 2] += value;
        array[i + 3] += value;
        array[i + 4] += value;
        array[i + 5] += value;
        array[i + 6] += value;
        array[i + 7] += value;
    }
    
    for (int i = aligned_n; i < n; ++i) {
        array[i] += value;
    }
}