int max(int *arr, int size) {
    if (size <= 0) {
        return -1;
    }

    int max_value = 0x80000000;
    int max_index = -1;
    int i;

    for (i = 0; i <= size - 4; i += 4) {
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
    }

    while (i < size) {
        if (arr[i] > max_value) {
            max_value = arr[i];
            max_index = i;
        }
        i++;
    }

    return max_index;
}