void merge(int *arr1, int *arr2, int *result, int len1, int len2) {
    int i = 0, j = 0, k = 0;
    int total_len = len1 + len2;
    
    while (k < total_len) {
        if (i < len1 && (j >= len2 || arr1[i] <= arr2[j])) {
            result[k] = arr1[i];
            i++;
        } else {
            result[k] = arr2[j];
            j++;
        }
        k++;
    }
}