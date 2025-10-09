void ger(int n, int m, float *a, float *x, float *y, float *b) {
    if (n <= 0 || m <= 0) return;

    int block_size = n & ~7;
    float *end_x = x + n;

    for (int i = 0; i < m; ++i) {
        float *curr_x = x;
        float yi = y[i];

        for (int j = 0; j < block_size; j += 8) {
            a[j] += curr_x[j] * yi;
            a[j + 1] += curr_x[j + 1] * yi;
            a[j + 2] += curr_x[j + 2] * yi;
            a[j + 3] += curr_x[j + 3] * yi;
            a[j + 4] += curr_x[j + 4] * yi;
            a[j + 5] += curr_x[j + 5] * yi;
            a[j + 6] += curr_x[j + 6] * yi;
            a[j + 7] += curr_x[j + 7] * yi;
        }

        for (int j = block_size; j < n; ++j) {
            a[j] += curr_x[j] * yi;
        }

        a += n;
    }
}