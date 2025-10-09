float len_sq(const float *arr, int n) {
    if (n <= 0) {
        return 0.0;
    }
    
    float sum = 0.0;
    int i;
    
    for (i = 0; i <= n - 4; i += 4) {
        sum += arr[i] * arr[i];
        sum += arr[i+1] * arr[i+1];
        sum += arr[i+2] * arr[i+2];
        sum += arr[i+3] * arr[i+3];
    }
    
    for (; i < n; i++) {
        sum += arr[i] * arr[i];
    }
    
    return sum;
}