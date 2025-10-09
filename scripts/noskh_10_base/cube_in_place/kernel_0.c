void cube_in_place(int *arr, int length) {
    if (length <= 0) return;

    int i = 0;

    for (; i + 7 < length; i += 8) {
        arr[i] *= arr[i] * arr[i];
        arr[i + 1] *= arr[i + 1] * arr[i + 1];
        arr[i + 2] *= arr[i + 2] * arr[i + 2];
        arr[i + 3] *= arr[i + 3] * arr[i + 3];
        arr[i + 4] *= arr[i + 4] * arr[i + 4];
        arr[i + 5] *= arr[i + 5] * arr[i + 5];
        arr[i + 6] *= arr[i + 6] * arr[i + 6];
        arr[i + 7] *= arr[i + 7] * arr[i + 7];
    }

    for (; i < length; i++) {
        arr[i] *= arr[i] * arr[i];
    }
}