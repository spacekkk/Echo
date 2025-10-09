int last_elem(int *arr, int len) {
    if (len <= 0) {
        return 0;
    }
    len -= 1;
    return arr[len];
}