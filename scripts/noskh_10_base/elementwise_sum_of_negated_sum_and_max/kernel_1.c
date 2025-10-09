void elementwise_sum_of_negated_sum_and_max(int *output, int *array1, int *array2, int *temp, int n) {
    int i;
    for (i = 0; i + 8 <= n; i += 8) {
        temp[i] = 1 - array1[i];
        temp[i+1] = temp[i] - array1[i+1];
        temp[i+2] = temp[i+1] - array1[i+2];
        temp[i+3] = temp[i+2] - array1[i+3];
        temp[i+4] = temp[i+3] - array1[i+4];
        temp[i+5] = temp[i+4] - array1[i+5];
        temp[i+6] = temp[i+5] - array1[i+6];
        temp[i+7] = temp[i+6] - array1[i+7];
    }
    for (; i < n; i++) {
        temp[i] = 1 - array1[i];
    }

    for (i = 0; i < n; i++) {
        int max_val = (array1[i] > array2[i]) ? array1[i] : array2[i];
        output[i] = temp[i] + max_val;
    }
}