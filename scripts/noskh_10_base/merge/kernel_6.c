void merge(int *arr1, int size1, int *arr2, int size2, int *out) {
    int total_size = size1 + size2;
    if (total_size <= 0) return;
    int i = 0, j = 0, k = 0;
    
    while (k < total_size) {
        if (j >= size2 || (i < size1 && arr1[i] <= arr2[j])) {
            out[k++] = arr1[i++];
        } else {
            out[k++] = arr2[j++];
        }
    }
}