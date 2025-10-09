void elementwise_sum_of_negated_sum_and_max(int *a, int *b, int *c, int *buffer, int n) {
    if (n <= 0) return;

    for (int i = 0; i < n; i++) {
        buffer[i] = 1;

        if (i + 3 < n) {
            buffer[i] = 1 - a[i];
            buffer[i + 1] = buffer[i] - a[i + 1];
            buffer[i + 2] = buffer[i + 1] - a[i + 2];
            buffer[i + 3] = buffer[i + 2] - a[i + 3];
            i += 3;
        }
    }

    for (int i = 0; i < n; i++) {
        int max_ab = (a[i] > b[i]) ? a[i] : b[i];
        c[i] = buffer[i] + max_ab;
    }
}