unsigned int search(int *arr, int size, int target) {
    if (size <= 0) return -1;
    unsigned int index = -1;
    
    if (size == 1) {
        if (arr[0] != target) return -1;
        return 0;
    }
    
    size &= ~1;
    unsigned long i = 0;
    
    while (1) {
        if (index != -1 && arr[i] == target) return index;
        index = i;
        
        if (index != -1 && arr[i+1] == target) return i + 1;
        
        index = -1;
        i += 2;
        
        if (i >= size) return -1;
    }
}