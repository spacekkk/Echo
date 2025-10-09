void merge(int *array1, int size1, int *array2, int size2, int *result) {
    int totalSize = size1 + size2;
    if (totalSize <= 0) return;
    int i = 0, j = 0, k = 0;
    while (k < totalSize) {
        if (i < size1 && (j >= size2 || array1[i] <= array2[j])) {
            result[k++] = array1[i++];
        } else {
            result[k++] = array2[j++];
        }
    }
}