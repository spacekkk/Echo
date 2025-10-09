void subtract_of_min_reverse(int *a, int *b, int *result, int n) {
    if (n <= 0) return;

    int vectorized_end = n - n % 8;
    for (int i = 0; i < vectorized_end; i += 8) {
        int min_a[8], reverse_a[8];
        for (int j = 0; j < 8; j++) {
            reverse_a[j] = a[n - 1 - (i + j)];
            min_a[j] = (b[i + j] < reverse_a[j]) ? b[i + j] : reverse_a[j];
        }
        for (int j = 0; j < 8; j++) {
            result[i + j] = a[i + j] - min_a[j];
        }
    }

    if (n % 8 != 0) {
        for (int i = vectorized_end; i < n; i++) {
            int reverse_a = a[n - 1 - i];
            int min_val = (b[i] < reverse_a) ? b[i] : reverse_a;
            result[i] = a[i] - min_val;
        }
    }
}