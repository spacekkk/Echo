int last_elem(int *array, int size) {
    if (size <= 0) {
        return 0;
    }
    return array[size - 1];
}