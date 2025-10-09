void fourth_in_place(int *arr, int n) {
    if (n <= 0) return;
    int i = 0;
    long long temp;
    
    for (; i <= n - 8; i += 8) {
        for (int j = 0; j < 8; ++j) {
            temp = (long long)arr[i + j] * arr[i + j];
            arr[i + j] = (int)(temp * temp);
        }
    }
    
    for (; i < n; ++i) {
        temp = (long long)arr[i] * arr[i];
        arr[i] = (int)(temp * temp);
    }
}