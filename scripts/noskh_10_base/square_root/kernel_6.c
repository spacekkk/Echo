void square_root(float *array, int length) {
    if (length <= 0) return;

    int i;
    for (i = 0; i < length; i++) {
        if (array[i] > 0) {
            array[i] = sqrtf(array[i]);
        }
    }
}