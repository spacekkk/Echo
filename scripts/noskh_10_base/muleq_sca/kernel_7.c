void muleq_sca(int *arr, int factor, int size) {
    if (size <= 0) return;

    int i = 0;
    
    if (size >= 8) {
        int limit = size & ~7;
        
        for (; i < limit; i += 8) {
            arr[i] *= factor;
            arr[i + 1] *= factor;
            arr[i + 2] *= factor;
            arr[i + 3] *= factor;
            arr[i + 4] *= factor;
            arr[i + 5] *= factor;
            arr[i + 6] *= factor;
            arr[i + 7] *= factor;
        }
    }
    
    for (; i < size; i++) {
        arr[i] *= factor;
    }
}