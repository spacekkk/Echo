void muleq(int *a, const int *b, long n) {
    if (n <= 0) return;

    long i = 0;
    
    if (n >= 8) {
        long nn = n & ~7L;
        long limit = (nn - 8) / 8 + 1;
        
        for (long j = 0; j < limit; ++j) {
            for (long k = 0; k < 8; ++k, ++i) {
                a[i] *= b[i];
            }
        }
        
        for (; i < n; ++i) {
            a[i] *= b[i];
        }
        
        return;
    }

    for (; i < n; i++) {
        a[i] *= b[i];
    }
}