void cube_in_place(int *array, int length) {
    if (length <= 0) return;

    int n = (length / 8) * 8;
    int i = 0;

    for (; i < n; i += 8) {
        array[i] = array[i] * array[i] * array[i];
        array[i+1] = array[i+1] * array[i+1] * array[i+1];
        array[i+2] = array[i+2] * array[i+2] * array[i+2];
        array[i+3] = array[i+3] * array[i+3] * array[i+3];
        array[i+4] = array[i+4] * array[i+4] * array[i+4];
        array[i+5] = array[i+5] * array[i+5] * array[i+5];
        array[i+6] = array[i+6] * array[i+6] * array[i+6];
        array[i+7] = array[i+7] * array[i+7] * array[i+7];
    }

    for (; i < length; i++) {
        array[i] = array[i] * array[i] * array[i];
    }
}