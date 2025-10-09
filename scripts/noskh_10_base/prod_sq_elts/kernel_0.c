int prod_sq_elts(int *arr, int n) {
    if (n <= 0) return 1;
    int result = 1;
    int i;

    for (i = 0; i < (n & ~7); i += 8) {
        result *= arr[i] * arr[i];
        result *= arr[i + 1] * arr[i + 1];
        result *= arr[i + 2] * arr[i + 2];
        result *= arr[i + 3] * arr[i + 3];
        result *= arr[i + 4] * arr[i + 4];
        result *= arr[i + 5] * arr[i + 5];
        result *= arr[i + 6] * arr[i + 6];
        result *= arr[i + 7] * arr[i + 7];
    }

    for (; i < n; i++) {
        result *= arr[i] * arr[i];
    }

    return result;
}