void elementwise_sum_of_negated_sum_and_max(int* a, int* b, int* c, int n) {
    int temp[n];
    int i;

    for (i = 0; i < n; i++) {
        temp[i] = 1;
        temp[i] -= a[i];
    }

    for (i = 0; i < n; i++) {
        int max_val;
        if (b[i] > a[i]) {
            max_val = b[i];
        } else {
            max_val = a[i];
        }
        c[i] = temp[i] + max_val;
    }
}