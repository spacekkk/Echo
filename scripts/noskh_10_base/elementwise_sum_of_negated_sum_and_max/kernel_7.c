void elementwise_sum_of_negated_sum_and_max(int* arr1, int* arr2, int* result, int len) {
    if (len <= 0) return;
    
    int temp[len];
    int val = 1;
    
    for (int i = 0; i < len; i++) {
        val = val - arr1[i];
        temp[i] = val;
    }

    for (int i = 0; i < len; ++i) {
        int max_val = (arr1[i] > arr2[i]) ? arr1[i] : arr2[i];
        result[i] = temp[i] + max_val;
    }
}