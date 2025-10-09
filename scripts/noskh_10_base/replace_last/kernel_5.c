void replace_last(int *arr, int n) {
    if (n <= 0) {
        return;
    }
    
    int last_value = arr[n - 1];
    int full_blocks = n >= 8 ? n & -8 : 0;
    int remainder = n & 7;

    for (int i = 0; i < full_blocks; i += 8) {
        arr[i] = last_value;
        arr[i+1] = last_value;
        arr[i+2] = last_value;
        arr[i+3] = last_value;
        arr[i+4] = last_value;
        arr[i+5] = last_value;
        arr[i+6] = last_value;
        arr[i+7] = last_value;
    }

    for (int i = full_blocks; i < n; i++) {
        arr[i] = last_value;
    }
}