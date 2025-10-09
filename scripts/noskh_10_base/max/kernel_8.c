int max(int *arr, int len) {
    if (len <= 0) return -1;
    
    int max_val = -1;
    int index = -1;
    
    for (int i = 0; i < len; i++) {
        if (arr[i] > max_val) {
            max_val = arr[i];
            index = i;
        }
    }
    
    return index;
}