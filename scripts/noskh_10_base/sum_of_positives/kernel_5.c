void sum_of_positives(int *array1, int *array2, int *result, int length) {
    if (length <= 0) return;

    if (length == 1) {
        if (array1[0] > 0) {
            int sum = array1[0];
            if (array2[0] < array1[0]) {
                sum += array1[0];
            }
            result[0] = sum;
        }
        return;
    }

    int i = 0;
    int resultIndex = 0;

    for (; i + 1 < length; i += 2) {
        if (array1[i] > 0) {
            int sum = array1[i];
            if (array2[i] < array1[i]) {
                sum += array1[i];
            }
            result[resultIndex++] = sum;
        }

        if (array1[i + 1] > 0) {
            int sum = array1[i + 1];
            if (array2[i + 1] < array1[i + 1]) {
                sum += array1[i + 1];
            }
            result[resultIndex++] = sum;
        }
    }

    if (i < length && array1[i] > 0) {
        int sum = array1[i];
        if (array2[i] < array1[i]) {
            sum += array1[i];
        }
        result[resultIndex] = sum;
    }
}