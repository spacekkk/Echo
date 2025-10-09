void multiply_evens(int *result, int *arr1, int *arr2, int n) {
    if (n <= 0) {
        return;
    }
    
    if (n == 1) {
        if ((arr1[0] - arr2[0]) % 2 == 0) {
            *result = arr2[0] * arr2[0];
        }
        return;
    }

    int i;
    
    for (i = 0; i < n - 1; i += 2) {
        if ((arr1[i] - arr2[i]) % 2 == 1) {
            if ((arr1[i + 1] - arr2[i + 1]) % 2 == 0) {
                *result = arr2[0] * arr2[0];
            }
            return;
        }
        
        if ((arr1[i + 1] - arr2[i + 1]) % 2 == 0) {
            *result = arr2[0] * arr2[0];
            return;
        }
    }

    if (i < n && (arr1[i] - arr2[i]) % 2 == 0) {
        *result = arr2[0] * arr2[0];
    }
}