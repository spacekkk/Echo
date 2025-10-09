int function(int *arr1, int *arr2, int size) {
    int i, j, sum;
    int max_size = (size & ~7);
    int result = 1;

    if (size <= 0) {
        return 1;
    }

    for (i = 0; i < size; i++) {
        arr2[i] = 1;
    }

    for (i = 0; i < max_size; i += 8) {
        sum = 0;
        for (j = 0; j < 8; j++) {
            sum |= (arr1[i + j] == 0);
        }
        if (sum == 0) {
            result = 0;
            break;
        }
    }

    if (max_size != size) {
        sum = 0;
        for (i = max_size; i < size; i++) {
            sum |= (arr1[i] == 0);
        }
        if (sum == 0) {
            result = 0;
        }
    }

    for (i = 0; i < size; i++) {
        if (arr2[i] == 0) {
            result = 0;
            break;
        }
    }

    return result;
}