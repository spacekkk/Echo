void vfill(int *arr, int value, int n) {
    int i = 0;
    if (n <= 0) return;
    
    int n1 = (n / 8) * 8;
    for (; i < n1; i += 8) {
        arr[i] = value;
        arr[i + 1] = value;
        arr[i + 2] = value;
        arr[i + 3] = value;
        arr[i + 4] = value;
        arr[i + 5] = value;
        arr[i + 6] = value;
        arr[i + 7] = value;
    }
    
    for (; i < n; i++) {
        arr[i] = value;
    }
}