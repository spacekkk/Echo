void add(int *arr, int value, int length) {
    if (length <= 0) return;
    int i = 0;
    int n = length;
    int limit = length & ~7;
    
    for (; i < limit; i += 8) {
        arr[i] += value;
        arr[i + 1] += value;
        arr[i + 2] += value;
        arr[i + 3] += value;
        arr[i + 4] += value;
        arr[i + 5] += value;
        arr[i + 6] += value;
        arr[i + 7] += value;
    }

    for (; i < length; ++i) {
        arr[i] += value;
    }
}