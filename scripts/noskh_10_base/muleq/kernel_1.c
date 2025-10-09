void muleq(int *a, const int *b, long n) {
    if (n <= 0) 
        return;

    long i;

    // Process multiples of 8
    for (i = 0; i <= n - 8; i += 8) {
        for (int j = 0; j < 8; j++) {
            a[i+j] *= b[i+j];
        }
    }

    // Process remaining elements
    for (; i < n; i++) {
        a[i] *= b[i];
    }
}