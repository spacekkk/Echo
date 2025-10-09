void elementwise_sum_of_negated_sum_and_max(int *a, int *b, int *c, int n) {
    int temp[n];
    for (int i = 0; i < n; ++i) {
        temp[i] = 1 - a[i];
    }

    for (int i = 0; i < n; ++i) {
        c[i] = temp[i] + (a[i] > b[i] ? a[i] : b[i]);
    }
}