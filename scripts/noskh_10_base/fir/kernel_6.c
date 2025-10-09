void fir(int *output, int *input, int *coeffs, int len) {
    if (len <= 0) return;
    int i = 0;
    int j, sum;
    for (i = 0; i < len; i++) {
        output[i] = 0;
        for (j = 0; j < len; j++) {
            sum = input[i + j] * coeffs[j];
            output[i] += sum;
        }
    }
}