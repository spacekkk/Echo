void sum_of_positives(int *a, int *b, int *result, int n) {
    int i, j = 0;
    if (n <= 0)
        return;
    if (n == 1) {
        if (a[0] > 0) {
            int sum = a[0] + ((a[0] > b[0]) ? a[0] : b[0]);
            result[j++] = sum;
        }
        return;
    }
    for (i = 0; i < n - 1; i += 2) {
        if (a[i] > 0) {
            int sum = a[i] + ((a[i] > b[i]) ? a[i] : b[i]);
            result[j++] = sum;
        }
        if (a[i + 1] > 0) {
            int sum = a[i + 1] + ((a[i + 1] > b[i + 1]) ? a[i + 1] : b[i + 1]);
            result[j++] = sum;
        }
    }
    if (i < n && a[i] > 0) {
        int sum = a[i] + ((a[i] > b[i]) ? a[i] : b[i]);
        result[j++] = sum;
    }
}