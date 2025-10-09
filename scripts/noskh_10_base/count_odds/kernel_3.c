int count_odds(int *arr, int n) {
    int count = 0;

    if (n <= 0) {
        return 0;
    }

    int i = 0;
    for (; i <= n - 8; i += 8) {
        for (int j = 0; j < 8; ++j) {
            if (arr[i + j] % 2 != 0) {
                count++;
            }
        }
    }
    
    for (; i < n; ++i) {
        if (arr[i] % 2 != 0) {
            count++;
        }
    }
    
    return count;
}