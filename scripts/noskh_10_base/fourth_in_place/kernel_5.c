void fourth_in_place(int *arr, int size) {
    if (size <= 0) return;

    for (long i = 0; i < size; ++i) {
        arr[i] *= arr[i];
        arr[i] *= arr[i];
    }
}