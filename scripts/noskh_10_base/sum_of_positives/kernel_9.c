void sum_of_positives(int *array1, int *array2, int *result, int size) {
    if (size <= 0) {
        return;
    }
    if (size == 1) {
        if (array1[0] > 0) {
            result[0] = array1[0] + (array2[0] > array1[0] ? 0 : array1[0]);
        }
        return;
    }

    int i = 0, j = 0;
    for (; i < size - 1; i += 2) {
        if (array1[i] > 0) {
            result[j++] = array1[i] + (array2[i] > array1[i] ? 0 : array1[i]);
        }
        if (array1[i + 1] > 0) {
            result[j++] = array1[i + 1] + (array2[i + 1] > array1[i + 1] ? 0 : array1[i + 1]);
        }
    }
    if (i < size && array1[i] > 0) {
        result[j] = array1[i] + (array2[i] > array1[i] ? 0 : array1[i]);
    }
}