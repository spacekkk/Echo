void elementwise_sum_of_negated_sum_and_max(int* a, int* b, int* result, int n) {
    if (n <= 0) return;

    int negated_sum[n];
    int i = 0;

    for (; i <= n - 4; i += 4) {
        negated_sum[i] = 1 - a[i];
        negated_sum[i + 1] = negated_sum[i] - a[i + 1];
        negated_sum[i + 2] = negated_sum[i + 1] - a[i + 2];
        negated_sum[i + 3] = negated_sum[i + 2] - a[i + 3];
    }

    while (i < n) {
        negated_sum[i] = (i == 0 ? 1 : negated_sum[i - 1]) - a[i];
        i++;
    }

    for (i = 0; i <= n - 8; i += 8) {
        for (int j = 0; j < 8; ++j) {
            int x = a[i + j];
            int y = b[i + j];
            int max_val = (x > y) ? x : y;
            result[i + j] = negated_sum[i + j] + max_val;
        }
    }
    
    while (i < n) {
        int x = a[i];
        int y = b[i];
        int max_val = (x > y) ? x : y;
        result[i] = negated_sum[i] + max_val;
        i++;
    }
}