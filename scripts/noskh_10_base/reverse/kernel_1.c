void reverse(int *arr, int len) {
    if (len < 2) return;
    int mid = len / 2;
    if (mid == 1) return;
    int i;
    for (i = 0; i < mid; i += 2) {
        int temp = arr[i];
        arr[i] = arr[len - 1 - i];
        arr[len - 1 - i] = temp;
        
        temp = arr[i + 1];
        arr[i + 1] = arr[len - 2 - i];
        arr[len - 2 - i] = temp;
    }
    if (len % 2 == 1) {
        int temp = arr[i];
        arr[i] = arr[len - 1 - i];
        arr[len - 1 - i] = temp;
    }
}