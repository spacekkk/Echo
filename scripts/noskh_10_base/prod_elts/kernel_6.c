int prod_elts(int* arr, int n) {
    if (n <= 0) return 1;

    long long prod1 = 1, prod2 = 1;
    int i;
    
    for (i = 0; i + 8 <= n; i += 8) {
        prod1 *= (long long)arr[i] * arr[i + 1] * arr[i + 2] * arr[i + 3];
        prod2 *= (long long)arr[i + 4] * arr[i + 5] * arr[i + 6] * arr[i + 7];
    }

    for (; i < n; i++)
        prod1 *= arr[i];
    
    return prod1 * prod2;
}