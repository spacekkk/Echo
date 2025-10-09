void fir(int* output, const int* input, const int* filter, int length) {
    if (length <= 0) return;
    
    for (int i = 0; i < length; ++i) {
        output[i] = 0;
        for (int j = 0; j <= i && j < length; ++j) {
            output[i] += input[i - j] * filter[j];
        }
    }
}