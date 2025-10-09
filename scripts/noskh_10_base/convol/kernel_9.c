void convol(int n, int m, float *output, const float *input, const float *kernel) {
    if (n <= 0) return;
    if (m <= 0) return;

    int mm = m & ~1;
    int i = 0, j = 0;

    while (i < n) {
        float sum = 0.0f;

        if (m != 1) {
            for (j = 0; j < mm; j += 2) {
                sum += input[i + j] * kernel[j] + input[i + j + 1] * kernel[j + 1];
            }

            if (j < m) {
                sum += input[i + j] * kernel[j];
            }
        } else {
            sum = input[i] * kernel[0];
        }

        output[i] = sum;
        i++;
    }
}