void sort(int *arr, int size) {
    if (size < 2) return;
    int i, j, temp;
    for (i = 1; i < size; i += 2) {
        for (j = i; j > 0 && arr[j] < arr[j - 2]; j -= 2) {
            temp = arr[j];
            arr[j] = arr[j - 2];
            arr[j - 2] = temp;
        }
    }
    for (i = 2; i < size; i += 2) {
        for (j = i; j > 0 && arr[j] < arr[j - 1]; j--) {
            temp = arr[j];
            arr[j] = arr[j - 1];
            arr[j - 1] = temp;
        }
    }
}