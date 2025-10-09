void elementwise_sum_of_negated_sum_and_max(int *array1, int *array2, int *result, int n) {
    int negated_sum_buffer[4];
    for (int i = 0; i < n; i++) {
        if (i % 4 == 0) {
            negated_sum_buffer[0] = 1;
            for (int j = 0; j < 4 && i + j < n; j++) {
                negated_sum_buffer[j] -= array1[i + j];
                result[i + j] = negated_sum_buffer[j];
            }
        }
    }

    for (int i = 0; i < n; i += 8) {
        int limit = i + 8 < n ? i + 8 : n;
        for (int j = i; j < limit; j++) {
            int max_val = array1[j] > array2[j] ? array1[j] : array2[j];
            result[j] += max_val;
        }
    }
}