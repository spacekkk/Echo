void fir(int *output, int *input, int *coeffs, int n) {
    if (n <= 0) return;
    
    for (int i = 0; i < n; i++) {
        output[i] = 0;
        int sum = 0;
        
        for (int j = 0; j <= i; j++) {
            sum += input[i - j] * coeffs[j];
        }

        output[i] = sum;
    }
}