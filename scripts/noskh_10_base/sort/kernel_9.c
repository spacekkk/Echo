void sort(int *arr, int size) {
    if (size < 2) return;

    int i, j, temp;
    for (i = 1; i < size; i += 2) {
        if (arr[i - 1] > arr[i]) {
            temp = arr[i];
            arr[i] = arr[i - 1];
            arr[i - 1] = temp;
        }
    }

    for (i = 2; i < size; i += 2) {
        for (j = i; j > 0 && arr[j - 1] > arr[j]; j--) {
            temp = arr[j];
            arr[j] = arr[j - 1];
            arr[j - 1] = temp;
        }
    }
}