void reverse(int* arr, int n) {
    if (n < 2) return;
    
    int m = n / 2;
    for (int i = 0; i < m; i++) {
        int temp = arr[i];
        arr[i] = arr[n - 1 - i];
        arr[n - 1 - i] = temp;
    }
}