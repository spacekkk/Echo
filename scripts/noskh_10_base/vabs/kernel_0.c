void vabs(int *array, int size) {
    if (size <= 0) {
        return;
    }

    int i;
    for (i = 0; i < size; i++) {
        if (array[i] < 0) {
            array[i] = -array[i];
        }
    }
}