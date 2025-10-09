int prod_elts(int *arr, int n) {
    if (n <= 0) return 1;

    int product = 1;
    int limit = (n >= 8) ? (n / 8) * 8 : 0;

    for (int i = 0; i < limit; i += 8) {
        product *= arr[i];
        product *= arr[i + 1];
        product *= arr[i + 2];
        product *= arr[i + 3];
        product *= arr[i + 4];
        product *= arr[i + 5];
        product *= arr[i + 6];
        product *= arr[i + 7];
    }

    for (int i = limit; i < n; i++) {
        product *= arr[i];
    }

    return product;
}