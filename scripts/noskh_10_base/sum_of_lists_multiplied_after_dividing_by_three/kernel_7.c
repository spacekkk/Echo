unsigned long sum_and_multiply(int *arr1, int *arr2, int n) {
    int i;
    unsigned long sum = 0;

    for (i = 0; i < n; i++) {
        arr1[i] /= 3;
    }

    for (i = 0; i < n; i++) {
        arr1[i] *= arr2[i];
    }

    for (i = 0; i < n; i++) {
        sum += arr1[i];
    }

    return sum;
}