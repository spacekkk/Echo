void subeq_sca(int *array, int size, int value) {
    if (size <= 0) return;

    int copiedSize = size;
    int limit = copiedSize > 8 ? copiedSize & -8 : 0;
    
    for (int i = 0; i < limit; i++) {
        array[i] -= value;
    }

    for (int i = limit; i < size; i++) {
        array[i] -= value;
    }
}