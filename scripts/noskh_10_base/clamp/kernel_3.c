void clamp(int *arr, int n) {
    if (n <= 0) 
        return;

    int i = 0;
    for (; i < n; i++) {
        if (arr[i] < 0)
            arr[i] = 0;
    }
}