void subtract_of_min_reverse(int *arr1, int *arr2, int *result, int size) {
    if (size <= 0)
        return;

    int i = size & ~7;
    while (i > 0) {
        int block_size = i < 8 ? i : 8;
        int start_idx = i - block_size;
        int min_elements1[8], min_elements2[8];

        for (int j = 0; j < block_size; ++j) {
            min_elements1[j] = arr1[start_idx + j];
            min_elements2[j] = arr2[start_idx + j];
        }

        for (int j = 0; j < block_size / 2; ++j) {
            int temp1 = arr1[start_idx + j];
            int temp2 = arr1[start_idx + block_size - 1 - j];
            if (temp2 < temp1) temp1 = temp2;
            min_elements1[j] = temp1;

            temp1 = arr2[start_idx + j];
            temp2 = arr2[start_idx + block_size - 1 - j];
            if (temp2 < temp1) temp1 = temp2;
            min_elements2[j] = temp1;
        }

        for (int j = 0; j < block_size; ++j) {
            result[start_idx + j] = arr1[start_idx + j] - min_elements2[j];
            result[start_idx + block_size - 1 - j] = arr2[start_idx + block_size - 1 - j] - min_elements1[j];
        }

        i -= 8;
    }

    for (int j = i; j < size; ++j) {
        int min1 = arr1[size - 1 - j];
        int min2 = arr2[j];
        if (arr2[size - 1 - j] < min2) min2 = arr2[size - 1 - j];
        if (arr1[j] < min1) min1 = arr1[j];
        result[size - 1 - j] = arr1[size - 1 - j] - min2;
        result[j] = arr2[j] - min1;
    }
}