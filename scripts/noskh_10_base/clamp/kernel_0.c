void clamp(int *arr, int len) {
    if (len <= 0) return;

    int i;
    for (i = 0; i < len; i++) {
        if (arr[i] < 0) {
            arr[i] = 0;
        }
    }
}