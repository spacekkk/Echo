void min_so_far_subtracted(int *arr, int *temp, int *output, int length) {
    int block_size = (length >= 8) ? (length & ~7) : 0;
    int trailing_elements = length - block_size;
    int i = 0, j = 0;

    for (; i < block_size; i += 8) {
        for (j = 0; j < 8; j++) {
            temp[i + j] = ((temp[i + j] < arr[i + j]) ? temp[i + j] : arr[i + j]);
        }
    }

    for (; i < length; i++) {
        temp[i] = ((temp[i] < arr[i]) ? temp[i] : arr[i]);
    }

    for (i = 0; i < block_size; i += 8) {
        for (j = 0; j < 8; j++) {
            output[i + j] = temp[i + j] - arr[i + j];
        }
    }

    for (; i < length; i++) {
        output[i] = temp[i] - arr[i];
    }
}