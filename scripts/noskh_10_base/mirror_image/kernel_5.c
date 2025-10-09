int mirror_image(int *arr1, int *arr2, int len) {
    if (len <= 0) {
        return 1;
    }

    int i = 0;
    int j = len - 1;

    while (i < j) {
        if (arr1[i] != arr2[j]) {
            return 0;
        }
        i++;
        j--;
    }

    if (i == j && arr1[i] != arr2[j]) {
        return 0;
    }

    return 1;
}