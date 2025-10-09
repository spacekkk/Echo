int prod_sq_elts(int *array, int n) {
    if (n <= 0) {
        return 1;
    }
    
    long long prod = 1;
    int i;

    for (i = 0; i <= n - 8; i += 8) {
        prod *= (long long)array[i] * array[i] * 
                array[i + 1] * array[i + 1] *
                array[i + 2] * array[i + 2] * 
                array[i + 3] * array[i + 3] * 
                array[i + 4] * array[i + 4] * 
                array[i + 5] * array[i + 5] *
                array[i + 6] * array[i + 6] * 
                array[i + 7] * array[i + 7];
    }

    for (; i < n; i++) {
        prod *= (long long)array[i] * array[i];
    }
    
    return (int)prod;
}