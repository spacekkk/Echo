void negate(int *arr, int len) {
    if (len <= 0) return;
    int count = len >= 8 ? len / 8 : 0;
    int remaining = len - count * 8;

    for (int i = 0; i < count; ++i) {
        arr[i * 8 + 0] = -arr[i * 8 + 0];
        arr[i * 8 + 1] = -arr[i * 8 + 1];
        arr[i * 8 + 2] = -arr[i * 8 + 2];
        arr[i * 8 + 3] = -arr[i * 8 + 3];
        arr[i * 8 + 4] = -arr[i * 8 + 4];
        arr[i * 8 + 5] = -arr[i * 8 + 5];
        arr[i * 8 + 6] = -arr[i * 8 + 6];
        arr[i * 8 + 7] = -arr[i * 8 + 7];
    }

    for (int i = count * 8; i < len; ++i) {
        arr[i] = -arr[i];
    }
}