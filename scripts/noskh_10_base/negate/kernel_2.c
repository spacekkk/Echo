void negate(int *arr, int n) {
    if (n <= 0) return;

    int i = 0;

    if (n >= 8) {
        int aligned_end = n & ~7;
        long vector_iterations = (aligned_end - 8) / 8 + 1;
        
        for (long j = 0; j < vector_iterations * 2; j+=2) {
            for (int k = 0; k < 8; k++) {
                arr[i * 8 + k] = -arr[i * 8 + k];
            }
            i++;
        }

        int tail = vector_iterations * 8;
        for (; tail < n; tail++) {
            arr[tail] = -arr[tail];
        }
    } else {
        while (i < n) {
            arr[i] = -arr[i];
            i++;
        }
    }
}