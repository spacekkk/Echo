int sum_of_squares(int *arr, int n) {
    int sum = 0;
    if (n <= 0) return sum;
    
    int i;
    for (i = 0; i <= n - 8; i += 8) {
        for (int j = 0; j < 8; j++) {
            sum += arr[i + j] * arr[i + j];
        }
    }
    
    for (; i < n; i++) {
        sum += arr[i] * arr[i];
    }
    
    return sum;
}