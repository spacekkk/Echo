void merge(int *arr1, int *arr2, int *result, int len1, int len2) {
    int total_length = len1 + len2;
    if (total_length <= 0) return;

    int i = 0, j = 0, k = 0;
    while (k < total_length) {
        if (j >= len1) {
            while (k < total_length) {
                result[k] = arr2[i];
                i++;
                k++;
            }
            return;
        }
        if (i >= len2) {
            while (k < total_length) {
                result[k] = arr1[j];
                j++;
                k++;
            }
            return;
        }

        if (arr1[j] <= arr2[i]) {
            result[k] = arr1[j];
            j++;
        } else {
            result[k] = arr2[i];
            i++;
        }
        k++;
    }
}