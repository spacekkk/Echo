void replace_last(int *arr, int size) {
    if (size <= 0) return;
    int last_value = arr[size - 1];
    int i = 0;
    for (; i + 8 <= size; i += 8) {
        arr[i] = last_value;
        arr[i + 1] = last_value;
        arr[i + 2] = last_value;
        arr[i + 3] = last_value;
        arr[i + 4] = last_value;
        arr[i + 5] = last_value;
        arr[i + 6] = last_value;
        arr[i + 7] = last_value;
    }
    for (; i < size; i++) {
        arr[i] = last_value;
    }
}