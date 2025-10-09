int binary_mul_sum(int *a, int *b, int n) {
    int sum = 0;
    if (n <= 0) {
        return 0;
    }

    if (n >= 8 && (a + n <= b || b + n <= a)) {
        int i;
        for (i = 0; i <= n - 8; i += 8) {
            for (int j = 0; j < 8; j++) {
                a[i + j] += b[i + j];
                sum += a[i + j] * b[i + j];
            }
        }

        for (; i < n; i++) {
            a[i] += b[i];
            sum += a[i] * b[i];
        }
    } else {
        for (int i = 0; i < n; i++) {
            a[i] += b[i];
            sum += a[i] * b[i];
        }
    }
    
    return sum;
}