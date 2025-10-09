void merge(int *merged, int *arr1, int *arr2, int n1, int n2) {
    int i = 0, j = 0, k = 0;
    int total = n1 + n2;
    while (k < total) {
        if (i >= n1) {
            merged[k++] = arr2[j++];
        } else if (j >= n2) {
            merged[k++] = arr1[i++];
        } else if (arr1[i] <= arr2[j]) {
            merged[k++] = arr1[i++];
        } else {
            merged[k++] = arr2[j++];
        }
    }
}