int max(int *arr, int len) {
    if (len <= 0) return -1;

    int max_index = 0;
    int max_value = -2147483648; // Equivalent to INT_MIN
    int i;

    for (i = 0; i <= len - 4; i += 4) {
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

    switch (len % 4) {
        case 3:
            if (arr[i] > max_value) {
                max_value = arr[i];
                max_index = i;
            }
            i++;
        case 2:
            if (arr[i] > max_value) {
                max_value = arr[i];
                max_index = i;
            }
            i++;
        case 1:
            if (arr[i] > max_value) {
                max_value = arr[i];
                max_index = i;
            }
    }

    return max_index;
}