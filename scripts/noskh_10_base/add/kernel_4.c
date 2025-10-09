void add(int *array, int size, int value) {
    if (size <= 0) return;
    
    int i;
    for (i = 0; i + 7 < size; i += 8) {
        array[i] += value;
        array[i+1] += value;
        array[i+2] += value;
        array[i+3] += value;
        array[i+4] += value;
        array[i+5] += value;
        array[i+6] += value;
        array[i+7] += value;
    }
    
    for (; i < size; i++) {
        array[i] += value;
    }
}