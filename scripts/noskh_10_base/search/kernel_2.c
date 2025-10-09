int search(int *arr, int value, int n) {
    if (n <= 0)
        return -1;
    if (n == 1)
        return (arr[0] == value) ? 0 : -1;

    for (int i = 0; i < n - 1; i += 2) {
        if (arr[i] == value)
            return i;
        if (arr[i + 1] == value)
            return i + 1;
    }
    return -1;
}