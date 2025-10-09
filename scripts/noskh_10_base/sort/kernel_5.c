void sort(int* arr, int n) {
    if (n < 2) return;
    int odd = n - 1 & 1;
    int i = 1;
    if (n == 2) goto exit;
    while (1) {
        int j = i;
        int temp = arr[i];
        int k = i - 2;
        int swap;
        while (k >= 0 && (swap = arr[k]) > temp) {
            arr[k + 1] = swap;
            k -= 2;
        }
        arr[k + 1] = temp;
        if (++i != n) continue;
        if (!odd) break;
        if ((i -= n) == 1) break;
        i = 1;
        while (arr[3] < arr[1]) {
            j = arr[3];
            arr[3] = arr[1];
            arr[1] = j;
        }
    }
exit:
    return;
}