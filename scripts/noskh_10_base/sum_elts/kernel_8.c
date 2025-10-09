int sum_elts(int *arr, int n) {
    int sum = 0;
    
    if (n <= 0) {
        return 0;
    }
    
    int i = 0;
    int limit = n & ~7;
    
    while (i < limit) {
        sum += arr[i] + arr[i + 1] + arr[i + 2] + arr[i + 3] +
               arr[i + 4] + arr[i + 5] + arr[i + 6] + arr[i + 7];
        i += 8;
    }
    
    for (; i < n; i++) {
        sum += arr[i];
    }
    
    return sum;
}