void vrecip(float *arr, int n) {
    if (n <= 0) return;
    
    int i = 0;
    int count = n / 4;
    
    for (; i < count * 4; i += 4) {
        arr[i] = 1.0f / arr[i];
        arr[i + 1] = 1.0f / arr[i + 1];
        arr[i + 2] = 1.0f / arr[i + 2];
        arr[i + 3] = 1.0f / arr[i + 3];
    }

    for (; i < n; i++) {
        arr[i] = 1.0f / arr[i];
    }
}