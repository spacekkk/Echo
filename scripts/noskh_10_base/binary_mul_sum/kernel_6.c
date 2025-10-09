int binary_mul_sum(int *arr1, int *arr2, int len) {
    if (len <= 0) return 0;

    int sum = 0;
    for (int i = 0; i < len; i++) {
        arr2[i] += arr1[i];
        sum += arr1[i] * arr2[i];
    }
    return sum;
}