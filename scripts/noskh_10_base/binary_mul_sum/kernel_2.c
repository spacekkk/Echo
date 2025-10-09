int binary_mul_sum(int* arr_a, int* arr_b, int n) {
    if (n <= 0) return 0;

    int sum = 0;
    int i = 0;
    if (n >= 8) {
        for (; i <= n - 8; i += 8) {
            for (int j = 0; j < 8; ++j) {
                arr_a[i + j] += arr_b[i + j];
                sum += arr_a[i + j] * arr_b[i + j];
            }
        }
    }

    for (; i < n; ++i) {
        arr_a[i] += arr_b[i];
        sum += arr_a[i] * arr_b[i];
    }

    return sum;
}