int max(int *arr, int n) {
    if (n <= 0) {
        return -1;
    }

    int max_val = arr[0];
    int index = 0;
    for (int i = 1; i < n; ++i) {
        if (arr[i] > max_val) {
            max_val = arr[i];
            index = i;
        }
    }
    return index;
}