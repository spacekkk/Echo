int search(int *arr, int target, int size) {
    if (size <= 0) return -1;
    if (size == 1) return (arr[0] == target) ? 0 : -1;
    
    for (int i = 0; i < size; i += 2) {
        if (arr[i] == target) return i;
        if (i + 1 < size && arr[i + 1] == target) return i + 1;
    }
    
    return -1;
}