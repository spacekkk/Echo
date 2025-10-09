void reverse(int *arr, int n) {
    if (n < 2) {
        return;
    }
    
    int mid = n / 2;
    for (int i = 0; i < mid; i++) {
        int temp1 = arr[i];
        arr[i] = arr[n - i - 1];
        arr[n - i - 1] = temp1;
    }

    if (n % 2 == 1) {
        int temp = arr[mid];
        arr[mid] = arr[n - mid - 1];
        arr[n - mid - 1] = temp;
    }
}