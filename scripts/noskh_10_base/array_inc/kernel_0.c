void array_inc(int *array, int size) {
    if (size <= 0) return;
    for (int i = 0; i < size; i++) {
        array[i] += 1;
    }
}