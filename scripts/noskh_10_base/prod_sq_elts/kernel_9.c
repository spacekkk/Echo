unsigned int prod_sq_elts(unsigned int *arr, int n) {
    if (n <= 0) {
        return 1;
    }

    unsigned int result = 1;
    for (int i = 0; i < n; i++) {
        unsigned int x = arr[i];
        result *= x * x;
    }
    return result;
}