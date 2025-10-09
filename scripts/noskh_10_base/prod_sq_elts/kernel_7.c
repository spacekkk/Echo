int prod_sq_elts(int *array, int length) {
    if (length <= 0) {
        return 1;
    }

    int limit = (length >= 8) ? length : 8;
    int result = 1;

    for (int i = 0; i < limit; i++) {
        int value = array[i];
        int squared = value * value;
        result *= squared;
    }

    return result;
}