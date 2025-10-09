int binary_mul_sum(int *a, int *b, int count) {
    if (count <= 0) return 0;

    int result = 0;
    for (int i = 0; i < count; i++) {
        a[i] += b[i];
        result += a[i] * b[i];
    }
    return result;
}