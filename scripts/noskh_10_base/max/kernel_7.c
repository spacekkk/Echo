int max(int *arr, int size) {
    if (size <= 0) return -1;

    int max_index = -1;
    int max_value = 0x80000000;
    int i = 0;

    while ((size - i) >= 4) {
        if (arr[i] > max_value) {
            max_value = arr[i];
            max_index = i;
        }
        if (arr[i + 1] > max_value) {
            max_value = arr[i + 1];
            max_index = i + 1;
        }
        if (arr[i + 2] > max_value) {
            max_value = arr[i + 2];
            max_index = i + 2;
        }
        if (arr[i + 3] > max_value) {
            max_value = arr[i + 3];
            max_index = i + 3;
        }
        i += 4;
    }

    for (; i < size; ++i) {
        if (arr[i] > max_value) {
            max_value = arr[i];
            max_index = i;
        }
    }

    return max_index;
}