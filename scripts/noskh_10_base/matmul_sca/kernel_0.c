void matmul_sca(int *A, int *B, int *C, int N, int M) {
    if (N <= 0 || M <= 0) return;
    
    int C_stride = M; 
    int B_stride = N; 
    int offset;
    
    for (int i = 0; i < N; i++) {
        for (int j = 0; j < M; j++) {
            C[i * C_stride + j] = 0;
            for (int k = 0; k < N; k++) {
                offset = k * M;
                C[i * C_stride + j] += A[i * N + k] * B[offset + j];
            }
        }
    }
}