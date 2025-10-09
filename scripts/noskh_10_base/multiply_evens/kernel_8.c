void multiply_evens(int *arr1, int *arr2, int *result, int n) {
    if (n <= 0) return;

    int limit = n & ~1;
    for (int i = 0; i < limit; i += 2) {
        int diff1 = arr1[i] - arr2[i];
        if (diff1 % 2 == 0)
            *result = diff1 * arr2[0];
        int diff2 = arr1[i+1] - arr2[i+1];
        if (diff2 % 2 == 0)
            *result = diff2 * arr2[0];
    }

    if (n % 2 != 0) {
        int diff = arr1[n-1] - arr2[n-1];
        if (diff % 2 == 0)
            *result = diff * arr2[0];
    }
}