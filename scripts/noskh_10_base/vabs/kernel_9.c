void vabs(int *array, int size) {
    if (size <= 0) {
        return;
    }

    int i;
    for (i = 0; i < (size & ~7); i += 8) {
        array[i] = array[i] < 0 ? -array[i] : array[i];
        array[i+1] = array[i+1] < 0 ? -array[i+1] : array[i+1];
        array[i+2] = array[i+2] < 0 ? -array[i+2] : array[i+2];
        array[i+3] = array[i+3] < 0 ? -array[i+3] : array[i+3];
        array[i+4] = array[i+4] < 0 ? -array[i+4] : array[i+4];
        array[i+5] = array[i+5] < 0 ? -array[i+5] : array[i+5];
        array[i+6] = array[i+6] < 0 ? -array[i+6] : array[i+6];
        array[i+7] = array[i+7] < 0 ? -array[i+7] : array[i+7];
    }

    if (i < size) {
        for (; i < size; i++) {
            array[i] = array[i] < 0 ? -array[i] : array[i];
        }
    }
}