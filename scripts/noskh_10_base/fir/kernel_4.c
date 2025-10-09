void fir(int *output, int *signal, int *coeff, int length) {
    if (length <= 0) return;

    int i, j, sum, temp1, temp2;
    int length_minus_one = length - 1;

    for (i = 0; i < length; i++) {
        output[i] = 0;
        sum = 0;
        for (j = 0; j <= ((length_minus_one - i) & -2); j += 2) {
            temp1 = signal[i + j] * coeff[j];
            temp2 = signal[i + j + 1] * coeff[j + 1];
            sum += temp1 + temp2;
        }
        if (j <= length_minus_one - i) {
            sum += signal[i + j] * coeff[j];
        }
        output[i] = sum;
    }
}