int array_compare(const int *arr1, const int *arr2, int n) {
    if (n <= 0) {
        return 1;
    }

    int aligned_length = n & ~7;
    int i;

    for (i = 0; i < aligned_length; i += 8) {
        if ((arr1[i] != arr2[i]) || (arr1[i + 1] != arr2[i + 1]) ||
            (arr1[i + 2] != arr2[i + 2]) || (arr1[i + 3] != arr2[i + 3]) ||
            (arr1[i + 4] != arr2[i + 4]) || (arr1[i + 5] != arr2[i + 5]) ||
            (arr1[i + 6] != arr2[i + 6]) || (arr1[i + 7] != arr2[i + 7])) {
            return 0;
        }
    }

    for (; i < n; i++) {
        if (arr1[i] != arr2[i]) {
            return 0;
        }
    }

    return 1;
}