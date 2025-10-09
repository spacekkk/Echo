void vrecip(float *arr, int n) {
    if (n <= 0) return;

    int end = (n < 4) ? 0 : (n & ~3);

    for (int i = 0; i < end; i += 4) {
        float x[4];
        for (int j = 0; j < 4; ++j) {
            x[j] = 1.0f / arr[i + j];
        }
        for (int j = 0; j < 4; ++j) {
            arr[i + j] = x[j];
        }
    }

    for (int i = end; i < n; ++i) {
        arr[i] = 1.0f / arr[i];
    }
}