void multiply_min_diff(int *array1, int *array2, int *result, int size) {
    int min_diff = INT_MAX;
    if (size <= 0) return;

    // Find minimum difference
    for (int i = 0; i < size; i++) {
        int diff = array1[i] - array2[i];
        if (diff < min_diff) {
            min_diff = diff;
        }
    }

    // Subtract minimum difference from array1
    for (int i = 0; i < size; i++) {
        result[i] = array1[i] - min_diff;
    }
}