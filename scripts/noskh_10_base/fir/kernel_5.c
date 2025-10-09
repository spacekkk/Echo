void fir(const int *input, int *output, const int *coeff, int tap_count, int input_count) {
    if (input_count <= 0) return;
    for (int i = 0; i < input_count; ++i) {
        output[i] = 0;
        for (int k = 0; k < tap_count; ++k) {
            if(i - k >= 0) {
                output[i] += input[i - k] * coeff[k];
            }
        }
    }
}