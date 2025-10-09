void vneg(int* array, int n) {
    if (n <= 0) return;

    int limit = n / 8 * 8;
    int i;

    for (i = 0; i < limit; i += 8) {
        for (int j = 0; j < 8; j++) {
            array[i + j] = -array[i + j];
        }
    }

    for (; i < n; i++) {
        array[i] = -array[i];
    }
}