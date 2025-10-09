void diveq(int *array1, const int *array2, int n) {
    if (n <= 0) return;
    int i;
    for (i = 0; i < n - 1; i += 2) {
        array1[i] /= array2[i];
        array1[i + 1] /= array2[i + 1];
    }
    if (n % 2 != 0) {
        array1[i] /= array2[i];
    }
}