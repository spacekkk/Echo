void fir(int* output, const int* input, const int* coeffs, int length) {
    if (length <= 0) return;

    for (int i = 0; i < length; i++) {
        output[i] = 0;

        for (int j = 0; j < length; j++) {
            if ((j + i) < length)
                output[i] += input[j + i] * coeffs[j];
        }
    }
}