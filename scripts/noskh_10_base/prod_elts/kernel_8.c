int prod_elts(int *arr, int len) {
    if (len <= 0) {
        return 1;
    }
    int result = 1;
    int i;
    for (i = 0; i < len; i++) {
        result *= arr[i];
    }
    return result;
}