void convol(int n, int m, float *output, const float *input, const float *kernel) {
    int i, j;
    for (i = 0; i < n; i++) {
        output[i] = 0.0f;
        for (j = 0; j < m; j++) {
            if ((i - j) >= 0) {
                output[i] += input[i - j] * kernel[j];
            }
        }
    }
}