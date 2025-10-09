void negate(int *arr, int len) {
    if (len <= 0) {
        return;
    }

    int i;
    for (i = 0; i < len; i++) {
        arr[i] = -arr[i];
    }
}