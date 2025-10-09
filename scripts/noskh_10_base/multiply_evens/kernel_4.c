void multiply_evens(int *A, int *B, int *C, int n) {
    if (n <= 0) return;
    for (int i = 0; i < n; i += 2) {
        int diff1 = A[i] - B[i];
        if (diff1 % 2 != 0) continue;
        C[0] = diff1 * B[0];
        if (i + 1 >= n) return;
        int diff2 = A[i + 1] - B[i + 1];
        if (diff2 % 2 != 0) continue;
        C[0] = diff2 * B[0];
    }
}