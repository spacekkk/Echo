void vneg(int *array, int n) {
    if (n <= 0) return;
    int i;
    for (i = 0; i + 7 < n; i += 8) {
        array[i] = -array[i];
        array[i + 1] = -array[i + 1];
        array[i + 2] = -array[i + 2];
        array[i + 3] = -array[i + 3];
        array[i + 4] = -array[i + 4];
        array[i + 5] = -array[i + 5];
        array[i + 6] = -array[i + 6];
        array[i + 7] = -array[i + 7];
    }
    for (; i < n; ++i) {
        array[i] = -array[i];
    }
}