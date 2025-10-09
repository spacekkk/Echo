float mean(float *arr, int n) {
    if (n <= 0) {
        return 0.0f;
    }

    float sum = 0.0f;
    int i = 0;
    
    for (; i <= n - 8; i += 8) {
        sum += arr[i] + arr[i+1] + arr[i+2] + arr[i+3] +
               arr[i+4] + arr[i+5] + arr[i+6] + arr[i+7];
    }

    for (; i < n; i++) {
        sum += arr[i];
    }

    return sum / (float)n;
}