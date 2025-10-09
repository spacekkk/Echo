void array_inc(int *array, int size) {
    int i;
    
    for (i = 0; i < size; ++i) {
        array[i] += 1;
    }
}