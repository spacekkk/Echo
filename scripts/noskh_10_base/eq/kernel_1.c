int eq(int *arr1, int *arr2, int n) {
    if (n <= 0) {
        return 1;
    }

    for (int i = 0; i < n; i++) {
        if (arr1[i] != arr2[i]) {
            return 0;
        }
    }

    return 1;
}