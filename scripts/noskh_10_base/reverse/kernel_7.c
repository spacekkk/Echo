void reverse(int *arr, int size) {
    if (size < 2) return;
    int half_size = size >> 1;
    if (half_size == 1) {
        return;
    }
    int temp;
    for (int i = 0; i < half_size; i += 2) {
        temp = arr[i];
        arr[i] = arr[size - i - 1];
        arr[size - i - 1] = temp;

        temp = arr[i + 1];
        arr[i + 1] = arr[size - i - 2];
        arr[size - i - 2] = temp;
    }

    if (size & 1) {
        // Swap the middle element if the array has odd size
        temp = arr[half_size];
        arr[half_size] = arr[size - half_size - 1];
        arr[size - half_size - 1] = temp;
    }
}