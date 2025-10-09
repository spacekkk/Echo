void convol(int n, int m, const float *input, const float *kernel, float *output) {
    if (n <= 0) return;
    if (m <= 0) return;
    
    for (int i = 0; i < n; i++) {
        float sum = 0.0;
        
        for (int j = 0; j < m; j++) {
            int k = i - j;
            if (k >= 0 && k < n) {
                sum += input[k] * kernel[j];
            }
        }
        
        output[i] = sum;
    }
}