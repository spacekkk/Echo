void sum_of_positives(int* a, int* b, int* c, int n) {
    if (n <= 0) return;
    int idx = 0;
    int output_pos = 0;
    while (idx < n - 1) {
        int x = a[idx];
        if (x > 0) {
            int y = b[idx];
            if (x > y) x += y;
            c[output_pos++] = x;
        }
        idx++;
        int x_next = a[idx];
        if (x_next > 0) {
            int y_next = b[idx];
            if (x_next > y_next) x_next += y_next;
            c[output_pos++] = x_next;
        }
        idx++;
    }
    if (idx < n) {
        int x = a[idx];
        if (x > 0) {
            int y = b[idx];
            if (x > y) x += y;
            c[output_pos++] = x;
        }
    }
}