int array_prod(int *arr, int n) {
    if (n <= 0) return 1;
    
    int product = 1;
    int i = 0;
    
    for (i = 0; i <= n - 8; i += 8) {
        product *= arr[i];
        product *= arr[i + 1];
        product *= arr[i + 2];
        product *= arr[i + 3];
        product *= arr[i + 4];
        product *= arr[i + 5];
        product *= arr[i + 6];
        product *= arr[i + 7];
    }
    
    for (; i < n; i++) {
        product *= arr[i];
    }
    
    return product;
}