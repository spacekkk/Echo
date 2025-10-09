void fir(int *output, const int *input, const int *coeffs, int length) {
    if (length <= 0) return;
    int extended_length = length + 1;
    for (int j = 0; j < length; j++) {
        output[j] = 0;
        for (int i = 0; i < length + 1; i++) {
            if (i < length) {
                output[j] += input[j + i] * coeffs[i];
            }
        }
    }
}