void reverse(int *arr, int size) {
    if (size < 2) return;
    
    int mid = size / 2;
    int limit = mid * 2;
    
    for (int i = 0; i < limit; i += 2) {
        int temp1 = arr[i];
        arr[i] = arr[size - i - 1];
        arr[size - i - 1] = temp1;
        
        if (i + 1 < size) {
            int temp2 = arr[i + 1];
            arr[i + 1] = arr[size - i - 2];
            arr[size - i - 2] = temp2;
        }
    }
    
    if (size % 2 != 0) {
        int temp = arr[mid];
        arr[mid] = arr[size - mid - 1];
        arr[size - mid - 1] = temp;
    }
}