unsigned int prod_sq_elts(int* arr, int n) {
    if (n <= 0) {
        return 1;
    }

    unsigned int product = 1;

    for (int i = 0; i < n; i++) {
        product *= arr[i] * arr[i];
    }

    return product;
}