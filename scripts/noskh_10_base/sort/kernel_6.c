void sort(int *arr, int n) {
    int i, j, temp;
    if (n < 2)
        return;
    for (i = 1; i < n; i += 2) {
        for (j = i; j > 0 && arr[j - 1] > arr[j]; j--) {
            temp = arr[j];
            arr[j] = arr[j - 1];
            arr[j - 1] = temp;
        }
    }
    for (i = 2; i < n; i += 2) {
        for (j = i; j > 1 && arr[j - 1] > arr[j]; j--) {
            temp = arr[j];
            arr[j] = arr[j - 1];
            arr[j - 1] = temp;
        }
    }
}