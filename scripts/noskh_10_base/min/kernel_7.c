int min(int *arr, int len) {
    if (len <= 0) {
        return -1;
    }
    
    int min_value = 2147483647;
    int min_index = -1;
    int remainder = len % 4;
    long aligned_len = len & -4;
    long i;

    for (i = 0; i < aligned_len; i += 4) {
        if (arr[i] < min_value) {
            min_value = arr[i];
            min_index = i;
        }
        if (arr[i + 1] < min_value) {
            min_value = arr[i + 1];
            min_index = i + 1;
        }
        if (arr[i + 2] < min_value) {
            min_value = arr[i + 2];
            min_index = i + 2;
        }
        if (arr[i + 3] < min_value) {
            min_value = arr[i + 3];
            min_index = i + 3;
        }
    }

    for (i = aligned_len; i < aligned_len + remainder; i++) {
        if (arr[i] < min_value) {
            min_value = arr[i];
            min_index = i;
        }
    }

    return min_index;
}