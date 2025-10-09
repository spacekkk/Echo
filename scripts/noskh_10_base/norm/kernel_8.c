void norm(float *arr, int n) {
    if (n <= 0) return;
    
    float sum = 0.0f;
    for (int i = 0; i < n; ++i) {
        sum += arr[i];
    }
    
    if (sum == 0.0f) return;
    
    for (int i = 0; i < n; ++i) {
        arr[i] /= sum;
    }
}