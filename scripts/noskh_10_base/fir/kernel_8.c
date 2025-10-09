void fir(const int *input, int *output, const int *coeff, int n) {
    if (n <= 0) return;
    
    for (int k = 0; k < n; ++k) {
        output[k] = 0;
        
        for (int j = 0; j < k; ++j) {
            output[k] += input[j] * coeff[k - j];
        }
        
        if ((k % 2) == 1) {
            output[k] += input[k] * coeff[0];
        }
    }
}