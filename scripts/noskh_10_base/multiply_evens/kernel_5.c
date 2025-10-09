void multiply_evens(int *result, int *arr1, int *arr2, int n) {
    int i, j;
    if (n <= 0)
        return;
    
    if (n == 1) {
        if (((arr1[0] - arr2[0]) & 1) == 0)
            *result = arr2[0] * arr2[0];
        return;
    }

    j = n & -2;
    for (i = 0; i < j; i += 2) {
        if (((arr1[i] - arr2[i]) & 1) == 0) {
            *result = arr2[0] * arr2[0];
            if (((arr1[i+1] - arr2[i+1]) & 1) == 0)
                *result = arr2[0] * arr2[0];
            return;
        }
    }

    if (((arr1[j] - arr2[j]) & 1) == 0)
        *result = arr2[0] * arr2[0];
}