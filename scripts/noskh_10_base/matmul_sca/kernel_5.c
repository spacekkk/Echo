void matmul_sca(int *out, const int *mat_a, const int *mat_b, int scalar, int n, int m) {
    if (n <= 0 || m <= 0) return;
    int aligned_m = (m + 8 - 1) & -8;
    int remainder = m % 4;
    
    for (int i = 0; i < n; i++) {
        const int *a_ptr = mat_a + i * m;
        int *out_ptr = out + i * m;

        for (int j = 0; j < aligned_m; j += 8) {
            for (int k = 0; k < 8; k++) {
                if (j + k < m) {
                    out_ptr[j + k] = a_ptr[j + k] * scalar;
                }
            }
        }

        for (int j = m - remainder; j < m; j++) {
            out_ptr[j] = a_ptr[j] * scalar;
        }
    }
}