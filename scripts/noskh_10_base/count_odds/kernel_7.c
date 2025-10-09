int count_odds(const int *arr, int size) {
    if (size <= 0) {
        return 0;
    }
    
    int count = 0;
    int i;
    for (i = 0; i < size; i++) {
        if (arr[i] % 2 != 0) {
            count++;
        }
    }
    
    return count;
}