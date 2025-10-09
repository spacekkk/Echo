void fir(const int *coeff, const int *input, int *output, int length, int filterLen) {
    if (length <= 0) return;
    
    for (int i = 0; i < length; i++) {
        output[i] = 0;
        int j;
        for (j = 0; j < filterLen - 1; j += 2) {
            output[i] += input[i + j] * coeff[j] + input[i + j + 1] * coeff[j + 1];
        }
        if (filterLen % 2) {
            output[i] += input[i + j] * coeff[j];
        }
    }
}