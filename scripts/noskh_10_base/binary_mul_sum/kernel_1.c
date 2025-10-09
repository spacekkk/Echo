int binary_mul_sum(int *a, int *b, int n) {
    int sum = 0;

    if (n <= 0) return 0;

    for (int i = 0; i < n; i++) {
        a[i] += b[i];
        sum += a[i] * b[i];
    }
    return sum;
}