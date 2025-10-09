int prod_elts(int *arr, int n) {
    if (n <= 0) return 1;
    if (n >= 8) {
        int prod = 1;
        for (int i = 0; i < 8; i++) {
            prod *= arr[i];
        }
        return prod;
    } else {
        int prod = 1;
        for (int i = 0; i < n; i++) {
            prod *= arr[i];
        }
        return prod;
    }
}