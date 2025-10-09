void vfill(int *array, int value, int count) {
    if (count <= 0) return;

    int index = 0;
    if (count >= 8) {
        for (int i = 0; i < (count & ~7); i += 8) {
            array[i] = value;
            array[i + 1] = value;
            array[i + 2] = value;
            array[i + 3] = value;
            array[i + 4] = value;
            array[i + 5] = value;
            array[i + 6] = value;
            array[i + 7] = value;
        }
        index = count & ~7;
    }
    for (; index < count; index++) {
        array[index] = value;
    }
}