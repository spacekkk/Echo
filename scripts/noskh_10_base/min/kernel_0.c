int min(int *arr, int n) {
    if (n <= 0) return -1;
    int minValue = 2147483647;
    int minIndex = -1;
    int i = 0;

    for (; i <= n - 4; i += 4) {
        if (arr[i] < minValue) {
            minValue = arr[i];
            minIndex = i;
        }
        if (arr[i + 1] < minValue) {
            minValue = arr[i + 1];
            minIndex = i + 1;
        }
        if (arr[i + 2] < minValue) {
            minValue = arr[i + 2];
            minIndex = i + 2;
        }
        if (arr[i + 3] < minValue) {
            minValue = arr[i + 3];
            minIndex = i + 3;
        }
    }

    for (; i < n; ++i) {
        if (arr[i] < minValue) {
            minValue = arr[i];
            minIndex = i;
        }
    }

    return minIndex;
}