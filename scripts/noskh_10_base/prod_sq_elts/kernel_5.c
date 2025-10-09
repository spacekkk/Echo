unsigned int prod_sq_elts(int *a, int n) {
    if (n <= 0) {
        return 1;
    }
    unsigned int result = 1;
    unsigned int temp;
    for (int i = 0; i < n; i++) {
        temp = a[i];
        result *= temp * temp;
    }
    return result;
}