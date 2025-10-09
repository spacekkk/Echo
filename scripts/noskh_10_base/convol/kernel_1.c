void convol(int n, int m, float *input, float *kernel, float *output) {
    if (n <= 0 || m <= 0) return;

    int kernel_halflen = m / 2;
    int end = n;

    for (int i = 0; i < end; i++) {
        float sum = 0.0f;

        for (int j = 0; j < m; j++) {
            int idx = i - kernel_halflen + j;
            if (idx >= 0 && idx < n) {
                sum += input[idx] * kernel[j];
            }
        }

        output[i] = sum;
    }
}