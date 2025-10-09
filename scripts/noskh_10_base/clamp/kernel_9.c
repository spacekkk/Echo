void clamp(int *arr, int size) {
    if (size <= 0)
        return;
    
    for (int i = 0; i < size; i++) {
        if (arr[i] < 0)
            arr[i] = 0;
    }
}