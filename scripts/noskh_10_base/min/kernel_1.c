int min(int *array, int size) {
    if (size <= 0) {
        return -1;
    }

    int min_val = array[0];
    int min_index = 0;

    int aligned_size = (size & ~3);
    for (int i = 0; i < aligned_size; i += 4) {
        if (array[i] < min_val) {
            min_val = array[i];
            min_index = i;
        }
        if (array[i + 1] < min_val) {
            min_val = array[i + 1];
            min_index = i + 1;
        }
        if (array[i + 2] < min_val) {
            min_val = array[i + 2];
            min_index = i + 2;
        }
        if (array[i + 3] < min_val) {
            min_val = array[i + 3];
            min_index = i + 3;
        }
    }

    for (int i = aligned_size; i < size; i++) {
        if (array[i] < min_val) {
            min_val = array[i];
            min_index = i;
        }
    }

    return min_index;
}