void reverse(int *arr, int size) {
    if (size < 2) return;

    int half_size = size / 2;
    if (half_size != 1) {
        int end = size - 1;
        for (int i = 0; i < half_size; ++i) {
            int temp = arr[i];
            arr[i] = arr[end - i];
            arr[end - i] = temp;

            if (end - i == i + 1) break;
        }
    }

    if (size % 2 == 1) {
        int mid = size / 2;
        int temp = arr[mid];
        arr[mid] = arr[size - 1 - mid];
        arr[size - 1 - mid] = temp;
    }
}