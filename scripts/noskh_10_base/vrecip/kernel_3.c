void vrecip(float *array, int n) {
    if (n <= 0)
        return;

    int i;
    for (i = 0; i < (n & ~3); i += 4) {
        array[i] = 1.0f / array[i];
        array[i + 1] = 1.0f / array[i + 1];
        array[i + 2] = 1.0f / array[i + 2];
        array[i + 3] = 1.0f / array[i + 3];
    }

    for (; i < n; ++i) {
        array[i] = 1.0f / array[i];
    }
}