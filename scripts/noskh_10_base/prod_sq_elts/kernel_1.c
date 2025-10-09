int prod_sq_elts(int *arr, int n) {
    if (n <= 0) return 1;

    int prod = 1;
    int i;

    for (i = 0; i < n; i++) {
        prod *= arr[i] * arr[i];
    }

    return prod;
}