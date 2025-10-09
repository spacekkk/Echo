void sum_of_positives(int *a, int *b, int *result, int n) {
    if (n <= 0) return;

    int i = 0, result_index = 0;
    
    if (n != 1) {
        int limit = n & -2;
        for (; i < limit; i += 2) {
            if (a[i] > 0) {
                int max_val = a[i] > b[i] ? a[i] : b[i];
                result[result_index++] = a[i] + max_val;
            }
            if (a[i + 1] > 0) {
                int max_val = a[i + 1] > b[i + 1] ? a[i + 1] : b[i + 1];
                result[result_index++] = a[i + 1] + max_val;
            }
        }
    }
    if (i < n && a[i] > 0) {
        int max_val = a[i] > b[i] ? a[i] : b[i];
        result[result_index++] = a[i] + max_val;
    }
}