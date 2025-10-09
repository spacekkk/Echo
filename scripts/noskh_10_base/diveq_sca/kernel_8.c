void diveq_sca(int *array, int size, int divisor) {
    if (size <= 0) {
        return;
    }
    
    int max_index = size;
    int max_pair_index = size & -2;
    int i = 0;
    
    while (i < max_pair_index) {
        array[i] /= divisor;
        array[i + 1] /= divisor;
        i += 2;
    }
    
    if (max_index & 1) {
        array[i] /= divisor;
    }
}