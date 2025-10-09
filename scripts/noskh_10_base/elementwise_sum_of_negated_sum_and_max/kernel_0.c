void elementwise_sum_of_negated_sum_and_max(int *result, const int *array1, const int *array2, const int *array3, int length) {
    int tempArray[length];
    int i;
    
    for (i = 0; i < length; ++i) {
        tempArray[i] = -(1 + array1[i]);
    }

    for (i = 0; i < length; ++i) {
        int max_val = array2[i] > array3[i] ? array2[i] : array3[i];
        result[i] = max_val + tempArray[i];
    }
}