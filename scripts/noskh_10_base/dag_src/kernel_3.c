int example_func(int *array, int length) {
    int i, res = 1;
    if (length <= 0) return 0;
    for (i = 0; i < length; i++) {
        if (array[i] != 0) {
            return 1;
        }
    }
    return 0;
}