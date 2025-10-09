void vneg(int *arr, int n) {
    if(n <= 0) return;

    int m = n >= 8 ? (n & ~7) : 0;

    for(int i = 0; i < m; i += 8) {
        for(int j = 0; j < 8 && i + j < n; ++j) {
            arr[i + j] = -arr[i + j];
        }
    }

    for(int i = m; i < n; ++i) {
        arr[i] = -arr[i];
    }
}