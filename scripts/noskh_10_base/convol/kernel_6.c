void convol(int n, int m, const float *input, const float *kernel, float *output) {
    if (n <= 0 || m <= 0) return;
    
    int kernel_mid = m / 2;
    int max_index = n - 1;
    
    for (int i = 0; i < n; ++i) {
        output[i] = 0.0f;
        
        for (int j = 0; j < m; ++j) {
            int idx = i - kernel_mid + j;
            
            if (idx >= 0 && idx <= max_index) {
                output[i] += input[idx] * kernel[j];
            }
        }
    }
}