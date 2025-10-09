void convol(int n, int m, const float *input, const float *kernel, float *output) {
    if (n <= 0) return;
    if (m <= 0) return;

    int m_even = m & ~1;
    for (int i = 0; i < n; i++) {
        float sum = 0.0f;
        int j = 0;
        for (; j < m_even; j += 2) {
            float input_val1 = (i - j >= 0) ? input[i - j] : 0.0f;
            float input_val2 = (i - j - 1 >= 0) ? input[i - j - 1] : 0.0f;
            sum += input_val1 * kernel[j] + input_val2 * kernel[j + 1];
        }
        for (; j < m; j++) {
            float input_val = (i - j >= 0) ? input[i - j] : 0.0f;
            sum += input_val * kernel[j];
        }
        output[i] = sum;
    }
}