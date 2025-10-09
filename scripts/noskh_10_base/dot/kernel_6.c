int dot(const int *a, const int *b, int n) {
    int sum = 0;
    if (n <= 0) return 0;
    
    int i = 0;
    int limit = n & (~7);  // process in batches of 8
    for (; i < limit; i += 8) {
        sum += a[i] * b[i];
        sum += a[i + 1] * b[i + 1];
        sum += a[i + 2] * b[i + 2];
        sum += a[i + 3] * b[i + 3];
        sum += a[i + 4] * b[i + 4];
        sum += a[i + 5] * b[i + 5];
        sum += a[i + 6] * b[i + 6];
        sum += a[i + 7] * b[i + 7];
    }

    for (; i < n; i++) {
        sum += a[i] * b[i];
    }

    return sum;
}