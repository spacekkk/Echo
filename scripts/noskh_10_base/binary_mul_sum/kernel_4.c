int binary_mul_sum(int *arr1, int *arr2, int n) {
    if (n <= 0) return 0;
    int sum = 0;
    int i = 0;

    if (n >= 8 && (arr1 + n <= arr2 || arr2 + n <= arr1)) {
        for (; i + 7 < n; i += 8) {
            arr2[i] += arr1[i];
            arr2[i + 1] += arr1[i + 1];
            arr2[i + 2] += arr1[i + 2];
            arr2[i + 3] += arr1[i + 3];
            arr2[i + 4] += arr1[i + 4];
            arr2[i + 5] += arr1[i + 5];
            arr2[i + 6] += arr1[i + 6];
            arr2[i + 7] += arr1[i + 7];

            sum += arr1[i] * arr2[i];
            sum += arr1[i + 1] * arr2[i + 1];
            sum += arr1[i + 2] * arr2[i + 2];
            sum += arr1[i + 3] * arr2[i + 3];
            sum += arr1[i + 4] * arr2[i + 4];
            sum += arr1[i + 5] * arr2[i + 5];
            sum += arr1[i + 6] * arr2[i + 6];
            sum += arr1[i + 7] * arr2[i + 7];
        }
    }

    for (; i < n; i++) {
        arr2[i] += arr1[i];
        sum += arr1[i] * arr2[i];
    }

    return sum;
}