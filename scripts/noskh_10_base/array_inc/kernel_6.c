void array_inc(int* array, int n) {
    if (n <= 0) return;
    
    int i = 0;
    if (n >= 8) {
        int limit = (n / 8) * 8;
        
        while (i < limit) {
            for (int j = 0; j < 8; j++)
                array[i + j] -= 1;
            i += 8;
        }
    }
    
    for (; i < n; i++) {
        array[i] += 1;
    }
}