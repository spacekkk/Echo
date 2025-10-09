void diveq(int *arr1, const int *arr2, int size) {
    if (size <= 0) return;
    if (size == 1) {
        arr1[0] /= arr2[0];
        return;
    }
    int i;
    for (i = 0; i < size - 1; i += 2) {
        arr1[i] /= arr2[i];
        arr1[i + 1] /= arr2[i + 1];
    }
    if (size % 2 != 0) {
        arr1[i] /= arr2[i];
    }
}