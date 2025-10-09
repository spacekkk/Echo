int sum_elts(int *arr, int n) {
    if (n <= 0) return 0;
    
    int sum = 0;

    int i;
    // Sum in chunks of 32 elements if n is large enough
    if (n >= 8) {
        for (i = 0; i <= n - 8; i += 8) {
            sum += arr[i] + arr[i+1] + arr[i+2] + arr[i+3] + 
                   arr[i+4] + arr[i+5] + arr[i+6] + arr[i+7];
        }
        n = i;
    }

    // Sum the remaining elements
    for (; i < n; ++i) {
        sum += arr[i];
    }

    return sum;
}