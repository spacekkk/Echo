void gemv(int n, int p, float* A, float* x, float* y) {
    if (n <= 0 || p <= 0) return;
    
    int tail_count = p & 3;
    int block_count = p & ~3;
    
    for (int i = 0; i < n; ++i) {
        float result = 0;
        
        for (int j = 0; j < block_count; j += 4) {
            result += A[i * p + j] * x[j] +
                      A[i * p + j + 1] * x[j + 1] +
                      A[i * p + j + 2] * x[j + 2] +
                      A[i * p + j + 3] * x[j + 3];
        }
        
        for (int j = block_count; j < p; ++j) {
            result += A[i * p + j] * x[j];
        }
        
        y[i] = result;
    }
}