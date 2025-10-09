unsigned int prod_elts(int *arr, int n) {
    unsigned int prod = 1;
    if (n <= 0) return prod;
    int limit = n & ~7;
    for (int i = 0; i < limit; i += 8) {
        prod *= (unsigned int)arr[i];
        prod *= (unsigned int)arr[i + 1];
        prod *= (unsigned int)arr[i + 2];
        prod *= (unsigned int)arr[i + 3];
        prod *= (unsigned int)arr[i + 4];
        prod *= (unsigned int)arr[i + 5];
        prod *= (unsigned int)arr[i + 6];
        prod *= (unsigned int)arr[i + 7];
    }
    for (int i = limit; i < n; i++) {
        prod *= (unsigned int)arr[i];
    }
    return prod;
}