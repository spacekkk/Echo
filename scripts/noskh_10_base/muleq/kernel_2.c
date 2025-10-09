void muleq(int *arr1, int *arr2, int n) {
    if (n <= 0) return;

    int i = 0;
    if (n >= 8) {
        for (; i <= n - 8; i += 8) {
            arr1[i] *= arr2[i];
            arr1[i + 1] *= arr2[i + 1];
            arr1[i + 2] *= arr2[i + 2];
            arr1[i + 3] *= arr2[i + 3];
            arr1[i + 4] *= arr2[i + 4];
            arr1[i + 5] *= arr2[i + 5];
            arr1[i + 6] *= arr2[i + 6];
            arr1[i + 7] *= arr2[i + 7];
        }
    }
    for (; i < n; ++i) {
        arr1[i] *= arr2[i];
    }
}