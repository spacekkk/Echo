void replace_last(int *arr, int size) {
    if (size <= 0) {
        return;
    }

    int last_value = arr[size - 1];

    if (size >= 8) {
        for (int i = 0; i < (size & ~7); i += 8) {
            arr[i] = last_value;
            arr[i + 1] = last_value;
            arr[i + 2] = last_value;
            arr[i + 3] = last_value;
            arr[i + 4] = last_value;
            arr[i + 5] = last_value;
            arr[i + 6] = last_value;
            arr[i + 7] = last_value;
        }
    }

    for (int i = (size & ~7); i < size; ++i) {
        arr[i] = last_value;
    }
}