void merge(int *A, int *B, int *C, int p, int q) {
    int i = 0, j = 0, k = 0;
    int limit = p + q;
    
    while (k < limit) {
        if (i >= p) {
            C[k++] = B[j++];
        } else if (j >= q) {
            C[k++] = A[i++];
        } else if (A[i] <= B[j]) {
            C[k++] = A[i++];
        } else {
            C[k++] = B[j++];
        }
    }
}