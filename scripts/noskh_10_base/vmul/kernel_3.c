void vmul(int *result, const int *a, const int *b, int n) {
    int i = 0;
    if (n <= 0)
        return;
    
    int limit = n & ~7;
    if (__builtin_expect(limit > 0, 1)) {
        do {
            result[i] = a[i] * b[i];
            result[i+1] = a[i+1] * b[i+1];
            result[i+2] = a[i+2] * b[i+2];
            result[i+3] = a[i+3] * b[i+3];
            result[i+4] = a[i+4] * b[i+4];
            result[i+5] = a[i+5] * b[i+5];
            result[i+6] = a[i+6] * b[i+6];
            result[i+7] = a[i+7] * b[i+7];
            i += 8;
        } while (i < limit);
    }
    
    for (; i < n; i++) {
        result[i] = a[i] * b[i];
    }
}