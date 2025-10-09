int sum_of_squares(int *arr, int n) {
    if (n <= 0) return 0;

    long long sum = 0;
    int i;

    for (i = 0; i <= n - 8; i += 8) {
        sum += (long long)arr[i] * arr[i] + 
               (long long)arr[i+1] * arr[i+1] + 
               (long long)arr[i+2] * arr[i+2] + 
               (long long)arr[i+3] * arr[i+3] + 
               (long long)arr[i+4] * arr[i+4] + 
               (long long)arr[i+5] * arr[i+5] + 
               (long long)arr[i+6] * arr[i+6] + 
               (long long)arr[i+7] * arr[i+7];
    }

    for (; i < n; ++i) {
        sum += (long long)arr[i] * arr[i];
    }

    return (int)sum;
}