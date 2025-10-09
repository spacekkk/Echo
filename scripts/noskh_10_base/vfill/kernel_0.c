void vfill(int *arr, int value, int n) {
    if (n <= 0) return;
    
    int i = 0;
    int aligned_end = n & ~7;
    
    while (i < aligned_end) {
        arr[i] = value; arr[i + 1] = value; arr[i + 2] = value; arr[i + 3] = value;
        arr[i + 4] = value; arr[i + 5] = value; arr[i + 6] = value; arr[i + 7] = value;
        i += 8;
    }
    
    while (i < n) {
        arr[i] = value;
        i++;
    }
}